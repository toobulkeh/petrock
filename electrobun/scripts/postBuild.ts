#!/usr/bin/env bun
// postBuild.ts - Injects LSUIElement into Info.plist to hide dock icon

import { join } from "path";
import { existsSync, readFileSync, writeFileSync } from "fs";

const buildDir = process.env["ELECTROBUN_BUILD_DIR"];
const appName = process.env["ELECTROBUN_APP_NAME"];

if (!buildDir || !appName) {
	console.error("Missing ELECTROBUN_BUILD_DIR or ELECTROBUN_APP_NAME");
	process.exit(1);
}

const plistPath = join(buildDir, `${appName}.app`, "Contents", "Info.plist");

if (!existsSync(plistPath)) {
	console.error("Info.plist not found at:", plistPath);
	process.exit(1);
}

let plist = readFileSync(plistPath, "utf-8");

// Inject LSUIElement to hide dock icon and app menu bar (makes it a "background app")
if (!plist.includes("LSUIElement")) {
	plist = plist.replace(
		"</dict>",
		`    <key>LSUIElement</key>\n    <true/>\n</dict>`,
	);
	writeFileSync(plistPath, plist);
	console.log("Injected LSUIElement into Info.plist");
} else {
	console.log("LSUIElement already present in Info.plist");
}
