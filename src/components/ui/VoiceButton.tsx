"use client";

import { useEffect, useRef, useState } from "react";
import { Loader2, Mic, Square } from "lucide-react";
import { toWav16k } from "@/lib/client/wav";
import { transcribe } from "@/app/teacher/voice-actions";
import { useToast } from "@/components/ui/Toast";

const MAX_SEC = 75;

/** 🎤 Tap to speak, tap again to stop; the words are written into the box. Works on iPhone and Android. */
export default function VoiceButton({ onText, lang }: { onText: (text: string) => void; lang: "bn" | "en" }) {
  const toast = useToast();
  const [state, setState] = useState<"idle" | "rec" | "work">("idle");
  const [sec, setSec] = useState(0);
  const rec = useRef<MediaRecorder | null>(null);
  const chunks = useRef<Blob[]>([]);
  const timer = useRef<ReturnType<typeof setInterval> | null>(null);
  const L = (bn: string, en: string) => (lang === "bn" ? bn : en);

  useEffect(() => () => { if (timer.current) clearInterval(timer.current); rec.current?.stream.getTracks().forEach((t) => t.stop()); }, []);

  async function start() {
    if (!navigator.mediaDevices?.getUserMedia || typeof MediaRecorder === "undefined") {
      toast(L("এই ব্রাউজারে মাইক চলে না", "Microphone not supported here"), { tone: "warn" });
      return;
    }
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      const mr = new MediaRecorder(stream);
      chunks.current = [];
      mr.ondataavailable = (e) => { if (e.data.size) chunks.current.push(e.data); };
      mr.onstop = async () => {
        stream.getTracks().forEach((t) => t.stop());
        if (timer.current) clearInterval(timer.current);
        setState("work");
        try {
          const wav = await toWav16k(new Blob(chunks.current, { type: mr.mimeType }));
          const r = await transcribe(wav);
          if (r.ok && r.text) onText(r.text);
          else toast(r.ok ? L("কিছু শোনা যায়নি", "Nothing heard") : r.error === "QUOTA" ? L("AI-এর ফ্রি সীমা শেষ", "AI free limit reached") : L("হয়নি, আবার বলুন", "Failed, try again"), { tone: "warn" });
        } catch {
          toast(L("হয়নি, আবার বলুন", "Failed, try again"), { tone: "warn" });
        } finally { setState("idle"); }
      };
      mr.start();
      rec.current = mr;
      setSec(0);
      setState("rec");
      timer.current = setInterval(() => setSec((s) => {
        if (s + 1 >= MAX_SEC) rec.current?.stop();
        return s + 1;
      }), 1000);
    } catch {
      toast(L("মাইকের অনুমতি দিন", "Allow the microphone"), { tone: "warn" });
    }
  }

  const label = state === "rec" ? L("থামাও", "Stop") : L("বলুন", "Speak");
  return (
    <button type="button" disabled={state === "work"} aria-label={label} title={label}
      onClick={() => (state === "rec" ? rec.current?.stop() : start())}
      className={`inline-flex h-9 items-center gap-1.5 rounded-full px-3 text-sm font-medium transition-colors ${
        state === "rec" ? "bg-danger text-white" : "bg-surface-2 text-text hover:bg-accent-soft"}`}>
      {state === "work" ? <Loader2 size={16} className="spin" /> : state === "rec" ? <Square size={14} fill="currentColor" /> : <Mic size={16} />}
      {state === "rec" ? <span className="num">{`0:${String(sec).padStart(2, "0")}`}</span> : state === "work" ? L("লিখছে…", "Writing…") : label}
    </button>
  );
}
