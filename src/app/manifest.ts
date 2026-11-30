import type { MetadataRoute } from "next";

// Lets students "install" the site (home-screen icon, opens without the browser bar).
// On iPhone this is required for phone notifications.
export default function manifest(): MetadataRoute.Manifest {
  return {
    name: "Physics Darbar",
    short_name: "Physics Darbar",
    description: "Physics practice, exams and progress for HSC, admission and CSCA",
    start_url: "/",
    scope: "/",
    display: "standalone",
    background_color: "#121810",
    theme_color: "#121810",
    icons: [
      { src: "/icons/icon-192.png", sizes: "192x192", type: "image/png" },
      { src: "/icons/icon-512.png", sizes: "512x512", type: "image/png" },
      { src: "/icons/maskable-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
  };
}
