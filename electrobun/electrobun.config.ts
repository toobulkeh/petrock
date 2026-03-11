import type { ElectrobunConfig } from "electrobun";

export default {
	app: {
		name: "PetRock",
		identifier: "dev.petrock.app",
		version: "1.0.0",
	},
	scripts: {
		postBuild: "scripts/postBuild.ts",
	},
	runtime: {
		// Don't quit when the rock window closes (app lives in tray)
		exitOnLastWindowClosed: false,
	},
	build: {
		views: {
			rock: {
				entrypoint: "src/views/rock/index.ts",
			},
		},
		copy: {
			"src/views/rock/index.html": "views/rock/index.html",
			"src/views/rock/index.css": "views/rock/index.css",
		},
		mac:   { bundleCEF: false },
		linux: { bundleCEF: false },
		win:   { bundleCEF: false },
	},
} satisfies ElectrobunConfig;
