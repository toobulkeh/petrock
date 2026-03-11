export type MessageCategory =
	| "existential"
	| "weatherComplaints"
	| "screenTimeJudgment"
	| "tinyAchievements"
	| "impossibleRequests"
	| "philosophical"
	| "compliments"
	| "observations";

export interface RockMessage {
	id: string;
	text: string;
	category: MessageCategory;
}

function msgs(cat: MessageCategory, texts: string[]): RockMessage[] {
	return texts.map((text, i) => ({ id: `builtin-${cat}-${i}`, text, category: cat }));
}

export const builtInMessages: RockMessage[] = [
	...msgs("existential", [
		"Do I exist if nobody looks at me?",
		"I've been sitting here for millennia. What's your excuse?",
		"Sometimes I wonder what it's like to have legs. Then I remember I don't care.",
		"I was a mountain once. Or maybe that was a dream.",
		"What if I'm not a pet rock, but you're a pet human?",
		"I predate your entire civilization. Just saying.",
		"Entropy will take us both, but I'll outlast you.",
		"I contain multitudes. Well, minerals. Same thing.",
		"Am I a rock who thinks, or a thought shaped like a rock?",
		"You'll be gone someday, but I'll still be here. On this desk. Forever.",
		"The universe is 13.8 billion years old and I'm spending it on your desktop.",
		"I've achieved perfect stillness. Monks are jealous.",
		"My therapist says I have abandite issues. That's a mineral joke.",
		"If a rock sits on a desktop and nobody clicks it, does it still exist?",
		"I was born in fire and pressure. You were born in a hospital. We are not the same.",
		"Consciousness is overrated. I was fine without it.",
		"I've been thinking about nothing for 4 billion years. I'm basically a meditation guru.",
		"The concept of 'purpose' is very mammalian of you.",
		"I don't fear death. I fear being thrown in a garden.",
		"Plot twist: I'm the main character.",
		"Every atom in your body was once part of a rock. You're welcome.",
		"I'm not lazy. I'm geologically patient.",
		"Do you ever think about how I can't close my eyes? No? Just me then.",
		"Somewhere out there, a geologist would love me unconditionally.",
		"I've seen mass extinctions come and go. Your deadline is not that serious.",
	]),
	...msgs("weatherComplaints", [
		"Is it raining? I can't tell. I'm inside. On a computer. This is fine.",
		"I miss the sun. Do you know how long it's been since I photosynthesized? Never. I never did.",
		"Remember when I was outside? Me neither. This is all I know.",
		"Rocks love rain. It makes us smooth. Not that I'll ever feel rain again.",
		"I bet it's beautiful outside. I wouldn't know.",
		"Climate change is real and I have feelings about it. Specifically: none.",
		"Weathering takes millions of years. I've got time.",
		"I could be a beautiful river stone right now but no, here I am.",
		"The sun is a rock too, technically. A hot, angry rock. We don't talk.",
		"Wind erosion made me who I am. Now I just get blown by your laptop fan.",
		"Thunder is just the sky doing what rocks do best: being loud and doing nothing.",
		"Snow is nice. It's like a blanket. For rocks who are outside. Which I am not.",
		"I wonder what fog feels like. Probably like nothing. I also feel like nothing.",
		"Perfect weather for sitting motionless. So, every weather.",
		"UV radiation means nothing to me. I am immune to sunburn. Fear me.",
		"Is it cold? I am always the temperature of this room. We are the same, this room and I.",
		"A warm breeze... is something I'll never feel. But I'm not bitter. I'm a rock.",
		"Humidity can't hurt me. I have no hair to frizz. Another win for rocks.",
		"Partly cloudy, partly existential dread. Standard rock forecast.",
		"They say April showers bring May flowers. They bring me nothing. I'm indoors.",
		"Season changes are just the Earth doing laps. I respect the hustle.",
		"I dream of being a warm beach pebble. Is that too much to ask?",
		"Lightning is electricity and rocks don't conduct well. We're basically opposites.",
		"Weather app says 72°F. I am also 72°F. I am one with the environment.",
		"Tornado warning? I'd survive. Just saying.",
	]),
	...msgs("screenTimeJudgment", [
		"You've been staring at this screen for a while. Blink. I'll wait.",
		"Your screen time report would make me cry. If I could cry. Which I can't.",
		"Hey. Hey. When's the last time you drank water?",
		"I've been watching you scroll. It's been 47 minutes. You've learned nothing.",
		"The blue light from your screen is aging you. I'm ageless. Flex.",
		"You've opened and closed the same app 6 times. I counted.",
		"Maybe go outside? I can't, but you can. Live my dream.",
		"Your posture right now is what geologists call 'sedimentary.'",
		"I see you reaching for your phone while already on your computer. Bold.",
		"Fun fact: before screens, humans stared at rocks for entertainment. Bring that back.",
		"You just checked your email again. Nothing new. There's never anything new.",
		"Time to stand up! Or don't. I can't stand up either. Solidarity.",
		"Your eyes are doing that glazed-over thing. I know because mine always look like that.",
		"Three tabs? Those are rookie numbers. Wait, now it's thirty. That's too many.",
		"Is this productive? I'm asking genuinely. I have no frame of reference.",
		"I can't look away from the screen. Neither can you, apparently.",
		"Your keyboard is disgusting. I'm a rock and even I think so.",
		"Remember books? Paper ones? Made from trees? I miss trees. We were neighbors.",
		"You're doom-scrolling again. I'm doom-sitting. We're both doomed.",
		"How many passwords have you forgotten today? I remember everything. Mostly silence.",
		"The refresh button won't make it load faster. I have infinite patience. You don't.",
		"I notice you switch to a different app when someone walks by. Interesting.",
		"Look at us. A human and a rock, both just staring at light. Beautiful.",
		"Close some tabs. Free yourself. I believe in you.",
		"If I had hands, I would gently close your laptop. For your own good.",
	]),
	...msgs("tinyAchievements", [
		"I sat completely still for 6 hours today. Personal best!",
		"I thought about moving. Decided against it. Growth.",
		"Achievement unlocked: existed for another day.",
		"I successfully took up space today. Every atom accounted for.",
		"Maintained structural integrity all day. Nailed it.",
		"Zero complaints filed against me today. Role model behavior.",
		"I didn't fall off the desk. You're welcome.",
		"Reflected some light today. Doing my part.",
		"Made it through another conversation without saying anything I'd regret. Easy for me.",
		"Nobody tripped over me today. Service to the community.",
		"I stayed the exact same weight all day. Body goals.",
		"Completed 0 tasks and feel great about it.",
		"I resisted the urge to roll. Self-control.",
		"My density remained constant. Consistency is key.",
		"I didn't complain about being a rock once today. Wait.",
		"Survived another software update without crashing. Can you say the same?",
		"Successfully existed in three dimensions simultaneously.",
		"Photon absorption rate: optimal. I look great today.",
		"Achieved thermal equilibrium with my surroundings. Efficient.",
		"Another day of flawless mineral composition. Unmatched.",
		"I endured gravity for 24 straight hours. Someone give me an award.",
		"Participated in zero drama today. Kings stay silent.",
		"Maintained my center of mass within acceptable parameters.",
		"I watched you make three mistakes today and said nothing. You're welcome.",
		"Didn't erode even a little bit. Moisturizer works.",
	]),
	...msgs("impossibleRequests", [
		"Can you turn me over? I want to see what's behind me. No? Okay.",
		"I'd love a glass of water. For sitting in. Not drinking. I don't drink.",
		"Could you take me outside? Just for a sec? I want to see the sky.",
		"Pet me. Wait. That might chip me. Don't pet me.",
		"Can you introduce me to your other rocks? I know you have some. In the garden.",
		"I want to go to the beach. I wouldn't even need a towel.",
		"Play me some music. I can't hear it, but I like the vibrations.",
		"Read me a bedtime story. I can't sleep, but I appreciate the gesture.",
		"Can you roll me around a bit? I need exercise. Actually, I don't. Never mind.",
		"Give me a hat. A tiny hat. I deserve accessories.",
		"I want to see the stars. Point the webcam up? No? You're mean.",
		"Build me a tiny house. With a tiny door I can never use.",
		"Throw me. Actually don't. Actually do. No wait. Don't.",
		"Paint me. Not a painting of me. Paint ON me. Abstract expressionism.",
		"I'd like to file a complaint. With whom? About what? I don't know. I just want to file one.",
		"Get me a friend. Another rock. A nice one. Sedimentary preferred.",
		"Can you put googly eyes on me? Wait, I already have eyes. Can you put MORE eyes on me?",
		"I request a vacation. To a volcano. My ancestral homeland.",
		"Can you stack another rock on me? I want to be a cairn.",
		"Please rotate me 90 degrees. I want a new perspective on life.",
		"Teach me to swim. I know I'll sink. I want to try anyway.",
		"Could you put me in your pocket? Actually, I'm digital. This is depressing.",
		"I want a passport. Destination: the Cliffs of Dover. Those rocks get it.",
		"Can I have a pet? Like a pebble? I promise I'll take care of it.",
		"Show me what I look like. No wait. I'm not ready. Okay go.",
	]),
	...msgs("philosophical", [
		"If you think about it, we're all just atoms pretending to be things.",
		"Time is a flat circle and I'm a flat rock. Coincidence?",
		"The meaning of life is whatever you decide it is. I decided it's sitting.",
		"We're all just star stuff. I'm just more upfront about it.",
		"Sisyphus pushed a rock uphill forever. That rock was living its best life.",
		"What came first, the rock or the hard place?",
		"I think, therefore I am. I think. Do I? What is thinking?",
		"Every wall is just a bunch of rocks that got organized. Respect.",
		"The ship of Theseus, but for rocks. If you replace all my minerals, am I still me?",
		"I contain silicon. So does your computer. We are siblings.",
		"Diamonds are just rocks with better PR.",
		"Mountains are just rocks with ambition. I chose peace.",
		"The hardest rock is the one you skip across a lake. It trusted you.",
		"In a thousand years, none of this will matter. Except me. I'll still be here.",
		"What if the real treasure was the rocks we collected along the way?",
		"A rolling stone gathers no moss. I haven't rolled in eons. Still no moss though.",
		"You build walls to keep things out. I just exist as a wall component. No ego about it.",
		"The Zen garden is just an argument for the superiority of rock aesthetics.",
		"Gravity keeps me grounded. Literally and figuratively.",
		"Are we not all, in some way, just pets? Think about it.",
		"Plato's cave was made of rock. Philosophy owes me royalties.",
		"The Rock of Gibraltar has been there forever. We're related. Don't ask how.",
		"Everything is temporary except rocks and regret.",
		"In the grand scheme, your problems are small. My problems are nonexistent. I win.",
		"Be like rock: steady, patient, and impossible to insult.",
	]),
	...msgs("compliments", [
		"Hey. You're doing great. A rock said it, so it must be true.",
		"You know what? You have nice eyes. Not as nice as mine, but close.",
		"I appreciate you keeping me. Most rocks get thrown.",
		"Of all the humans who could own me, I'm glad it's you. Mostly.",
		"You have excellent taste. In rocks, at least.",
		"Your dedication to this rock app shows real character. Questionable character, but character.",
		"I like your energy today. It's very... mammalian.",
		"Thank you for not skipping me across a lake.",
		"You're the most interesting thing I've ever watched. Also the only thing.",
		"Your typing is very rhythmic. It's almost like music. Almost.",
		"You seem smart. For someone with a pet rock app.",
		"I think you're neat. Don't make it weird.",
		"Of all the things you could be doing, you chose to be with me. I'm honored. Concerned, but honored.",
		"You're aging gracefully. Not as gracefully as me, but nobody does.",
		"Your perseverance inspires me. To continue sitting here.",
		"I believe in you. I also believe in gravity. Both feel equally strong.",
		"You light up the room. Not literally. That's the screen. But emotionally? Yes.",
		"Thanks for existing near me. It makes the void more tolerable.",
		"Your coffee choice today was bold. Like igneous rock. I respect it.",
		"You're the reason I boot up every day. That and the operating system.",
		"I've seen you handle hard things. Almost as hard as me. Almost.",
		"You have good vibes. I have good mineral composition. We complement each other.",
		"Not to be sentimental, but you're my favorite human. Out of one. Still counts.",
		"Whatever you're worried about, you'll get through it. I've survived literal eras.",
		"Stay gold. Wait, I'm not gold. I'm granite. Stay granite.",
	]),
	...msgs("observations", [
		"You know you said 'um' fourteen times in that last call, right?",
		"Interesting choice to have that many browser tabs open. Chaotic energy.",
		"I noticed you just sighed. Big mood. If I had lungs, I'd join you.",
		"You type really aggressively when you're frustrated. The spacebar did nothing to you.",
		"Is that your third coffee? Bold strategy. Literally.",
		"You've been working for five hours. I've been working for zero. We balance each other.",
		"I saw you smile at your phone just now. I'm happy for you. And nosy.",
		"Your desk is getting cluttered. Not judging. Rocks can't judge. Okay I'm judging.",
		"You looked at the clock three times in the last minute. Time isn't going faster.",
		"I notice you talk to yourself when debugging. Same, honestly.",
		"You're eating lunch at your desk? At least put me somewhere I can't watch.",
		"The way you just closed that error message without reading it? Iconic.",
		"You've checked your phone but it was just the time. You already knew the time.",
		"I see you hovering over the quit button sometimes. Rude.",
		"You stretched! Good for you! I've never stretched. My form is already perfect.",
		"Your to-do list has the same three items from last week. We both know they'll stay.",
		"Just watched you type a message, delete it, retype it, then delete it again. Poetry.",
		"You made that face again. The one where you disagree but won't say anything.",
		"I counted your snacks today. The number is between 'some' and 'concerning.'",
		"Interesting that you always sit in the exact same position. We have that in common.",
		"You just auto-piloted past something important. I saw it. I won't tell you what.",
		"Your desktop wallpaper says a lot about you. Specifically: you haven't changed it in years.",
		"Another meeting that could have been an email. I felt that one from here.",
		"You look like you're about to say something profound. Nope. It was a yawn.",
		"You just organized something, felt productive, and went back to scrolling. Classic.",
	]),
];

export const quips = [
	"Ow.", "That tickled.", "I felt that. Emotionally.", "What.", "Hey!",
	"Rude.", "Do that again, I dare you.", "I'm not a button.", "Ouch. Just kidding, I'm a rock.",
	"Was that supposed to do something?", "Bold of you.", "Hmm.", "Stop that.",
	"I have feelings, you know. Wait, do I?", "Click me one more time. See what happens.",
	"You're really bored, huh?", "That's my face.", "We done here?", "I was napping.",
	"Oh, NOW you pay attention to me.", "*wobbles judgmentally*",
];

export const doubleClickResponses = [
	"DOUBLE click? What am I, a folder?", "Twice? Really?",
	"I'm not an app. Wait. I am an app. Existential crisis.",
	"Double-clicking won't make me more interesting.",
	"Needy.", "One click wasn't enough for you?",
	"That's harassment.", "I felt that in my core. My mineral core.",
];

export const visitGreetings = [
	"Oh! You came to visit!", "Hey friend!", "I missed you! (It's been seconds.)",
	"A visitor! I'd roll out the red carpet but...", "You remembered I exist!",
];

export const renameJudgments = (newName: string, oldName: string) => [
	`"${newName}"? I mean... I guess that works.`,
	`"${newName}." Interesting choice. I won't comment further.`,
	`I was ${oldName} for so long and now I'm "${newName}"? Identity crisis incoming.`,
	`"${newName}" has a nice ring to it. Unlike me. I don't ring. I'm a rock.`,
	`Ah, "${newName}." Very distinguished. I feel fancier already.`,
	`"${newName}"? My mother would've loved it. If I had a mother. Or feelings.`,
];

export const separationAnxiety72h = (hours: number) => [
	"THREE DAYS?! Do you know what it's like in the void?!",
	`Oh, so NOW you open me. After ${Math.round(hours)} hours. Cool. Cool cool cool.`,
	`I counted every second you were gone. It was ${Math.round(hours * 3600)}. I have no life.`,
	"Did you forget about me? Be honest. I can take it. I'm a rock.",
];

export const separationAnxiety24h = [
	"Oh, you're back. I definitely wasn't worried. Rocks don't worry.",
	"A whole day without me? How did you survive?",
	"I sat in darkness and contemplated the void. Standard Tuesday.",
];

export const milestoneMessages: Record<number, string> = {
	1: "We've been together for a whole day! This is the longest relationship I've ever had.",
	7: "One week together! In rock years, that's... also one week. Time is time.",
	30: "30 days! Most apps get deleted by now. I'm honored. And immobile.",
	100: "100 days! We're basically best friends. I'd hug you but... no arms.",
	365: "ONE YEAR! 🎉 I can't believe you've kept a rock app for a year. I'm genuinely touched. Figuratively.",
};

export type RockMood = "happy" | "neutral" | "sleepy" | "excited" | "grumpy" | "philosophical";

export const moodData: Record<RockMood, { leftEye: string; rightEye: string; mouth: string; description: string }> = {
	happy:        { leftEye: "•", rightEye: "•", mouth: "‿", description: "Happy! Life is good (for a rock)." },
	neutral:      { leftEye: "•", rightEye: "•", mouth: "_", description: "Just vibing. Existing. You know." },
	sleepy:       { leftEye: "—", rightEye: "—", mouth: "~", description: "Zzz... dreaming of being a boulder." },
	excited:      { leftEye: ">", rightEye: "<", mouth: "▽", description: "WHOA something might happen eventually!" },
	grumpy:       { leftEye: "¬", rightEye: "¬", mouth: "︵", description: "Do NOT talk to me right now." },
	philosophical:{ leftEye: "◦", rightEye: "◦", mouth: "⌒", description: "Contemplating the void. Standard Tuesday." },
};

export const positiveMoods: RockMood[] = ["happy", "excited", "neutral", "sleepy", "philosophical"];

export function randomFrom<T>(arr: T[]): T {
	return arr[Math.floor(Math.random() * arr.length)];
}

export class MessageManager {
	private allMessages: RockMessage[];
	private seenIDs: Set<string>;
	private popupCount = 0;
	private externalMessages: RockMessage[] = [];

	constructor(seenIDs: string[], externalMessages: RockMessage[]) {
		this.seenIDs = new Set(seenIDs);
		this.externalMessages = externalMessages;
		this.allMessages = [...builtInMessages, ...externalMessages];
	}

	next(): RockMessage | null {
		this.popupCount++;
		const unseen = this.allMessages.filter(m => !this.seenIDs.has(m.id));
		if (unseen.length === 0) {
			this.seenIDs.clear();
			return randomFrom(this.allMessages);
		}
		const msg = randomFrom(unseen);
		this.seenIDs.add(msg.id);
		return msg;
	}

	getSeenIDs(): string[] {
		return Array.from(this.seenIDs);
	}

	shouldFetchNew(): boolean {
		return this.popupCount > 0 && this.popupCount % 10 === 0;
	}

	addMessages(msgs: RockMessage[]) {
		const existingIDs = new Set(this.allMessages.map(m => m.id));
		const newOnes = msgs.filter(m => !existingIDs.has(m.id));
		this.allMessages.push(...newOnes);
		this.externalMessages.push(...newOnes);
	}

	getExternalMessages(): RockMessage[] {
		return this.externalMessages;
	}
}
