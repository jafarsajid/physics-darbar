import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  // Node library used only on the server for phone notifications
  serverExternalPackages: ["web-push"],
  experimental: {
    // Keep visited pages in the browser for a short while, so going back and
    // forth between sidebar items is instant. Any save (server action with
    // revalidatePath) clears this cache, so data never looks stale after a change.
    staleTimes: { dynamic: 30, static: 300 },
    // AI tab can attach an image/PDF (kept under Vercel's 4.5 MB request limit)
    serverActions: { bodySizeLimit: "4mb" },
  },
};

export default nextConfig;
