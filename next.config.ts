import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  experimental: {
    // Keep visited pages in the browser for a short while, so going back and
    // forth between sidebar items is instant. Any save (server action with
    // revalidatePath) clears this cache, so data never looks stale after a change.
    staleTimes: { dynamic: 30, static: 300 },
  },
};

export default nextConfig;
