import { BrowserWindow, BrowserView, Tray, type RPCSchema } from "electrobun/bun";
import { existsSync, mkdirSync } from "fs";
import { join } from "path";
import {
	MessageManager,
	moodData,
	positiveMoods,
	quips,
	doubleClickResponses,
	visitGreetings,
	renameJudgments,
	separationAnxiety24h,
	separationAnxiety72h,
	milestoneMessages,
	randomFrom,
	type RockMood,
	type RockMessage,
} from "./messages";

// ---- Paths ----

const PREFS_DIR = join(Bun.env["HOME"] || "/tmp", ".petrock");
const PREFS_FILE = join(PREFS_DIR, "prefs.json");
const MESSAGES_FILE = join(PREFS_DIR, "messages.json");

if (!existsSync(PREFS_DIR)) mkdirSync(PREFS_DIR, { recursive: true });

// ---- Prefs ----

interface Prefs {
	rockName: string;
	claudeAPIKey: string;
	seenMessageIDs: string[];
	firstLaunchDate: string;
	lastLaunchDate: string;
	lastCelebratedMilestone: number;
}

function defaultPrefs(): Prefs {
	return {
		rockName: "Rocky",
		claudeAPIKey: "",
		seenMessageIDs: [],
		firstLaunchDate: new Date().toISOString(),
		lastLaunchDate: new Date().toISOString(),
		lastCelebratedMilestone: 0,
	};
}

function loadPrefs(): Prefs {
	try {
		if (existsSync(PREFS_FILE)) {
			const text = require("fs").readFileSync(PREFS_FILE, "utf-8");
			return { ...defaultPrefs(), ...JSON.parse(text) };
		}
	} catch {}
	return defaultPrefs();
}

async function savePrefs() {
	await Bun.write(PREFS_FILE, JSON.stringify(prefs, null, 2));
}

function loadExternalMessages(): RockMessage[] {
	try {
		if (existsSync(MESSAGES_FILE)) {
			const text = require("fs").readFileSync(MESSAGES_FILE, "utf-8");
			return JSON.parse(text) as RockMessage[];
		}
	} catch {}
	return [];
}

async function saveExternalMessages(msgs: RockMessage[]) {
	await Bun.write(MESSAGES_FILE, JSON.stringify(msgs, null, 2));
}

const isFirstEverLaunch = !existsSync(PREFS_FILE);
let prefs = loadPrefs();
if (isFirstEverLaunch) prefs.firstLaunchDate = new Date().toISOString();

const messageManager = new MessageManager(prefs.seenMessageIDs, loadExternalMessages());

// ---- RPC Type ----

type RockRPC = {
	bun: RPCSchema<{
		requests: {
			rockClicked:       { params: {}; response: void };
			rockDoubleClicked: { params: {}; response: void };
			submitRename:      { params: { name: string }; response: void };
			submitAPIKey:      { params: { key: string }; response: void };
		};
		messages: {};
	}>;
	webview: RPCSchema<{
		requests: {};
		messages: {
			setMood:    { mood: RockMood; leftEye: string; rightEye: string; mouth: string };
			wobble:     {};
			showBubble: { text: string };
			hideBubble: {};
			showDialog: { type: "rename" | "apikey"; currentValue: string };
			hideDialog: {};
		};
	}>;
};

// ---- Helpers ----

function wobble() { rockRPC.send.wobble({}); }

function setMood(mood: RockMood) {
	currentMood = mood;
	const d = moodData[mood];
	rockRPC.send.setMood({ mood, leftEye: d.leftEye, rightEye: d.rightEye, mouth: d.mouth });
}

function showBubble(text: string) {
	rockRPC.send.showBubble({ text });
}

function randomizeMood() { setMood(randomFrom(positiveMoods)); }

// ---- RPC ----

const rockRPC = BrowserView.defineRPC<RockRPC>({
	maxRequestTime: 10000,
	handlers: {
		requests: {
			rockClicked: () => {
				wobble();
				showBubble(randomFrom(quips));
			},
			rockDoubleClicked: () => {
				wobble();
				showBubble(randomFrom(doubleClickResponses));
			},
			submitRename: async ({ name }) => {
				const trimmed = name.trim();
				if (!trimmed) return;
				const oldName = prefs.rockName;
				prefs.rockName = trimmed;
				await savePrefs();
				rebuildTray();
				showBubble(randomFrom(renameJudgments(trimmed, oldName)));
			},
			submitAPIKey: async ({ key }) => {
				prefs.claudeAPIKey = key.trim();
				await savePrefs();
				showBubble(key.trim()
					? "API key saved! I'll start learning new things soon."
					: "API key cleared. Back to my built-in wisdom.");
			},
		},
		messages: {},
	},
});

// ---- Window ----

const WIN_W = 300;
const WIN_H = 250;

const rockWindow = new BrowserWindow({
	title: "Pet Rock",
	url: "views://rock/index.html",
	rpc: rockRPC,
	transparent: true,
	titleBarStyle: "hidden",
	frame: { x: 200, y: 400, width: WIN_W, height: WIN_H },
});

rockWindow.setAlwaysOnTop(true);

let currentMood: RockMood = "neutral";

// ---- Tray ----

let tray: Tray;

function rebuildTray() {
	const n = prefs.rockName;
	tray.setMenu([
		{ type: "normal", label: `Visit ${n}`,     action: "visit"  },
		{ type: "normal", label: `Rename ${n}...`, action: "rename" },
		{ type: "normal", label: `${n}'s Mood`,    action: "mood"   },
		{ type: "divider" },
		{ type: "normal", label: "API Key...",     action: "apikey" },
		{ type: "divider" },
		{ type: "normal", label: `About ${n}`,     action: "about"  },
		{ type: "normal", label: "Quit",           action: "quit"   },
	]);
}

tray = new Tray({ title: "🪨" });
rebuildTray();

tray.on("tray-clicked", async (event: any) => {
	const action = event.data?.action;
	switch (action) {
		case "visit":
			wobble();
			showBubble(randomFrom(visitGreetings));
			break;
		case "rename":
			rockRPC.send.showDialog({ type: "rename", currentValue: prefs.rockName });
			break;
		case "mood":
			showBubble(moodData[currentMood].description);
			break;
		case "apikey":
			rockRPC.send.showDialog({ type: "apikey", currentValue: prefs.claudeAPIKey });
			break;
		case "about": {
			const days = daysSinceFirstLaunch();
			showBubble(
				`${prefs.rockName} has been your companion for ${days} day${days === 1 ? "" : "s"}. ` +
				`A warm desktop. Occasional attention. Existential validation.`
			);
			break;
		}
		case "quit":
			showBubble("I'll remember this silence.");
			setTimeout(() => process.exit(0), 2000);
			break;
	}
});

// ---- Popup Timer ----

function scheduleNextPopup() {
	const min = 30 * 60 * 1000;
	const max = 60 * 60 * 1000;
	const interval = min + Math.random() * (max - min);
	setTimeout(() => triggerPopup(), interval);
}

async function triggerPopup() {
	const msg = messageManager.next();
	if (!msg) { scheduleNextPopup(); return; }

	prefs.seenMessageIDs = messageManager.getSeenIDs();
	await savePrefs();

	randomizeMood();
	wobble();
	showBubble(msg.text);

	if (messageManager.shouldFetchNew()) fetchNewMessages();
	scheduleNextPopup();
}

// ---- Claude API ----

async function fetchNewMessages() {
	if (!prefs.claudeAPIKey) return;
	try {
		const categories = [
			"existential", "weatherComplaints", "screenTimeJudgment", "tinyAchievements",
			"impossibleRequests", "philosophical", "compliments", "observations",
		].join(", ");

		const response = await fetch("https://api.anthropic.com/v1/messages", {
			method: "POST",
			headers: {
				"content-type": "application/json",
				"x-api-key": prefs.claudeAPIKey,
				"anthropic-version": "2023-06-01",
			},
			body: JSON.stringify({
				model: "claude-sonnet-4-6",
				max_tokens: 2048,
				messages: [{ role: "user", content:
					`Generate 20 short, funny messages from a virtual pet rock that lives on someone's desktop. ` +
					`Each message should be 1-2 sentences max. Mix categories: ${categories}. ` +
					`Be witty, slightly existential, self-aware that you're a digital rock. ` +
					`Return ONLY a JSON array of objects with "text" and "category" fields. No other text.`
				}],
			}),
		});

		const data = await response.json() as any;
		const text: string = data?.content?.[0]?.text ?? "";
		const start = text.indexOf("["), end = text.lastIndexOf("]");
		if (start === -1 || end === -1) return;

		const raw = JSON.parse(text.slice(start, end + 1)) as Array<{ text: string; category: string }>;
		const newMsgs: RockMessage[] = raw
			.filter(r => r.text && r.category)
			.map(r => ({ id: `ai-${crypto.randomUUID()}`, text: r.text, category: r.category as any }));

		if (!newMsgs.length) return;
		messageManager.addMessages(newMsgs);
		await saveExternalMessages(messageManager.getExternalMessages());
		console.log(`Fetched ${newMsgs.length} new messages from Claude`);
	} catch (err) {
		console.error("Failed to fetch messages:", err);
	}
}

// ---- Startup ----

function daysSinceFirstLaunch(): number {
	const first = new Date(prefs.firstLaunchDate);
	return Math.max(Math.floor((Date.now() - first.getTime()) / 86400000), 0);
}

function checkSeparationAnxiety() {
	const hoursSince = (Date.now() - new Date(prefs.lastLaunchDate).getTime()) / 3600000;
	if (hoursSince > 72) {
		setTimeout(() => showBubble(randomFrom(separationAnxiety72h(hoursSince))), 2500);
	} else if (hoursSince > 24) {
		setTimeout(() => showBubble(randomFrom(separationAnxiety24h)), 2500);
	}
}

function checkAnniversary() {
	const days = daysSinceFirstLaunch();
	if (![1, 7, 30, 100, 365].includes(days)) return;
	if (days === prefs.lastCelebratedMilestone) return;
	prefs.lastCelebratedMilestone = days;
	savePrefs();
	setTimeout(() => { setMood("excited"); wobble(); showBubble(milestoneMessages[days]!); }, 5000);
}

// Init — wait 1.5s for webview to be ready before sending any messages
setTimeout(() => {
	randomizeMood();
	checkSeparationAnxiety();
	checkAnniversary();

	prefs.lastLaunchDate = new Date().toISOString();
	savePrefs();

	// First popup after a few seconds so you know it's working, then regular schedule
	setTimeout(() => triggerPopup(), 5000);
	scheduleNextPopup();
}, 1500);

console.log(`🪨 Pet Rock started — ${prefs.rockName} is ready.`);
