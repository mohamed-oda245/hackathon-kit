// Vercel serverless function: proves a server-side secret is readable at runtime.
// Set HACKATHON_SECRET in the project's environment variables, then GET /api/env-check.
export default function handler(req, res) {
  const secret = process.env.HACKATHON_SECRET;
  res.setHeader("Cache-Control", "no-store");
  res.status(200).json({
    ok: Boolean(secret),
    secretLength: secret ? secret.length : 0,
    secretPrefix: secret ? secret.slice(0, 4) : null,
    checkedAt: new Date().toISOString(),
    runtime: "vercel-node"
  });
}
