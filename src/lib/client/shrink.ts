/** Shrink a photo in the browser before upload: long side ≤ max px, JPEG. Returns base64 (no prefix) + preview URL. */
export async function shrinkImage(f: Blob, max = 2000, quality = 0.82) {
  const bmp = await createImageBitmap(f, { imageOrientation: "from-image" } as ImageBitmapOptions);
  const scale = Math.min(1, max / Math.max(bmp.width, bmp.height));
  const c = document.createElement("canvas");
  c.width = Math.round(bmp.width * scale); c.height = Math.round(bmp.height * scale);
  const ctx = c.getContext("2d")!;
  ctx.fillStyle = "#fff"; ctx.fillRect(0, 0, c.width, c.height);
  ctx.drawImage(bmp, 0, 0, c.width, c.height);
  const url = c.toDataURL("image/jpeg", quality);
  return { data: url.split(",")[1] ?? "", preview: url, type: "image/jpeg" as const };
}
