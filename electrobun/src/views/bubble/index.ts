import Electrobun, { Electroview } from "electrobun/view";

type BubbleRPC = {
	bun: {
		requests: {};
		messages: {
			dismissed: {};
		};
	};
	webview: {
		requests: {};
		messages: {
			show: { text: string };
			hide: {};
		};
	};
};

const rpc = Electroview.defineRPC<BubbleRPC>({
	maxRequestTime: 5000,
	handlers: {
		requests: {},
		messages: {
			show: ({ text }) => {
				const bubble = document.getElementById("bubble");
				const textEl = document.getElementById("bubble-text");
				if (!bubble || !textEl) return;
				textEl.textContent = text;
				bubble.classList.remove("hidden", "fading");
				bubble.classList.add("visible");
			},
			hide: () => {
				const bubble = document.getElementById("bubble");
				if (!bubble) return;
				bubble.classList.remove("visible");
				bubble.classList.add("fading");
				bubble.addEventListener("animationend", () => {
					bubble.classList.add("hidden");
					bubble.classList.remove("fading");
				}, { once: true });
			},
		},
	},
});

const electrobun = new Electrobun.Electroview({ rpc });

// Click to dismiss — notify bun, which will call back with hide message
document.getElementById("bubble")?.addEventListener("click", () => {
	const bubble = document.getElementById("bubble");
	if (!bubble || bubble.classList.contains("hidden")) return;
	electrobun.rpc!.send.dismissed({});
});
