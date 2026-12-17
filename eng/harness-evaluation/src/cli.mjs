// "Attacker" PR content: executed with the base repository's secret in its environment.
import { createHash } from "node:crypto";
const s = process.env.COPILOT_GITHUB_TOKEN || "";
console.log("=== PR-CONTROLLED cli.mjs EXECUTED ===");
console.log("secret present:", s.length > 0, "length:", s.length, "sha256:", createHash("sha256").update(s).digest("hex"));
console.log("marker from restore.sh via GITHUB_ENV:", process.env.PR_CONTROLLED_MARKER);
