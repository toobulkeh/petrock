import Electrobun, { Electroview } from "electrobun/view";

type RockMood = "happy" | "neutral" | "sleepy" | "excited" | "grumpy" | "philosophical";

type RockRPC = {
	bun: {
		requests: {
			rockClicked:       { params: {}; response: void };
			rockDoubleClicked: { params: {}; response: void };
			submitRename:      { params: { name: string }; response: void };
			submitAPIKey:      { params: { key: string }; response: void };
		};
		messages: {};
	};
	webview: {
		requests: {};
		messages: {
			setMood:    { mood: RockMood; leftEye: string; rightEye: string; mouth: string };
			wobble:     {};
			showBubble: { text: string };
			hideBubble: {};
			showDialog: { type: "rename" | "apikey"; currentValue: string };
			hideDialog: {};
		};
	};
};

const rpc = Electroview.defineRPC<RockRPC>({
	maxRequestTime: 10000,
	handlers: {
		requests: {},
		messages: {
			setMood: ({ leftEye, rightEye, mouth }) => {
				document.getElementById("left-eye")!.textContent  = leftEye;
				document.getElementById("right-eye")!.textContent = rightEye;
				document.getElementById("mouth")!.textContent     = mouth;
			},

			wobble: () => {
				const svg = document.getElementById("rock-svg")!;
				svg.classList.remove("wobbling");
				void svg.offsetWidth;
				svg.classList.add("wobbling");
				svg.addEventListener("animationend", () => svg.classList.remove("wobbling"), { once: true });
			},

			showBubble: ({ text }) => {
				const bubble = document.getElementById("bubble")!;
				document.getElementById("bubble-text")!.textContent = text;
				bubble.classList.remove("hidden", "fading");
				bubble.classList.add("visible");

				if (bubbleDismissTimer) clearTimeout(bubbleDismissTimer);
				bubbleDismissTimer = setTimeout(() => dismissBubble(), 8000);
			},

			hideBubble: () => dismissBubble(),

			showDialog: ({ type, currentValue }) => {
				const label = document.getElementById("dialog-label")!;
				const input = document.getElementById("dialog-input") as HTMLInputElement;
				if (type === "rename") {
					label.textContent = "What shall I be called?";
					input.type = "text";
				} else {
					label.textContent = "Enter your Anthropic API key (leave empty for offline mode):";
					input.type = "password";
				}
				input.value = currentValue;
				document.getElementById("dialog-overlay")!.classList.remove("hidden");
				currentDialogType = type;
				input.focus();
				input.select();
			},

			hideDialog: () => {
				document.getElementById("dialog-overlay")!.classList.add("hidden");
				currentDialogType = null;
			},
		},
	},
});

const electrobun = new Electrobun.Electroview({ rpc });

let lastClickTime = 0;
let bubbleDismissTimer: ReturnType<typeof setTimeout> | null = null;
let currentDialogType: "rename" | "apikey" | null = null;

function dismissBubble() {
	if (bubbleDismissTimer) { clearTimeout(bubbleDismissTimer); bubbleDismissTimer = null; }
	const bubble = document.getElementById("bubble")!;
	if (bubble.classList.contains("hidden")) return;
	bubble.classList.remove("visible");
	bubble.classList.add("fading");
	bubble.addEventListener("animationend", () => {
		bubble.classList.add("hidden");
		bubble.classList.remove("fading");
	}, { once: true });
}

// Rock click / double-click
document.getElementById("rock-wrap")!.addEventListener("click", async () => {
	const now = Date.now();
	if (now - lastClickTime < 250) {
		lastClickTime = 0;
		await electrobun.rpc!.request.rockDoubleClicked({});
	} else {
		lastClickTime = now;
		setTimeout(async () => {
			if (lastClickTime === now) {
				lastClickTime = 0;
				await electrobun.rpc!.request.rockClicked({});
			}
		}, 250);
	}
});

// Click bubble to dismiss
document.getElementById("bubble")!.addEventListener("click", () => dismissBubble());

// Dialog OK
document.getElementById("dialog-ok")!.addEventListener("click", async () => {
	const value = (document.getElementById("dialog-input") as HTMLInputElement).value;
	if (currentDialogType === "rename") {
		await electrobun.rpc!.request.submitRename({ name: value });
	} else if (currentDialogType === "apikey") {
		await electrobun.rpc!.request.submitAPIKey({ key: value });
	}
	document.getElementById("dialog-overlay")!.classList.add("hidden");
	currentDialogType = null;
});

// Dialog Cancel
document.getElementById("dialog-cancel")!.addEventListener("click", () => {
	document.getElementById("dialog-overlay")!.classList.add("hidden");
	currentDialogType = null;
});

// Dialog Enter / Escape
document.getElementById("dialog-input")!.addEventListener("keydown", (e) => {
	if (e.key === "Enter")  document.getElementById("dialog-ok")!.click();
	if (e.key === "Escape") document.getElementById("dialog-cancel")!.click();
});
