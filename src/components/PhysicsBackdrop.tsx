import { renderMath } from "@/components/MathText";

// Floating equations and symbols behind the login card. Pure CSS animation, server-rendered.
const ITEMS = [
  "$F = ma$", "$E = mc^2$", "$v = u + at$", "$\\nabla \\cdot \\vec E = \\frac{\\rho}{\\varepsilon_0}$",
  "$\\lambda = \\frac{h}{p}$", "$T = 2\\pi\\sqrt{\\frac{l}{g}}$", "$\\int_a^b f(x)\\,dx$", "$\\vec F = q\\vec v \\times \\vec B$",
  "$PV = nRT$", "$\\omega$", "$\\hbar$", "$\\Sigma$", "$\\frac{dy}{dx}$", "$\\sin^2\\theta + \\cos^2\\theta = 1$",
  "$R = \\frac{u^2 \\sin 2\\theta}{g}$", "$\\eta = 1 - \\frac{T_2}{T_1}$", "$e^{i\\pi} + 1 = 0$", "$\\Delta x\\,\\Delta p \\ge \\frac{\\hbar}{2}$",
  "$\\vec A \\cdot \\vec B$", "$\\varepsilon = -\\frac{d\\Phi}{dt}$", "$\\infty$", "$\\pi$",
];

// Deterministic pseudo-random layout so server and client markup match
function rand(i: number, salt: number) {
  const x = Math.sin(i * 12.9898 + salt * 78.233) * 43758.5453;
  return x - Math.floor(x);
}

export default function PhysicsBackdrop() {
  return (
    <div aria-hidden className="pointer-events-none absolute inset-0 overflow-hidden">
      <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top,rgba(200,181,96,0.12),transparent_60%)]" />
      {ITEMS.map((src, i) => {
        const left = Math.round(rand(i, 1) * 92);
        const top = Math.round(rand(i, 2) * 92);
        const size = 0.85 + rand(i, 3) * 1.1;
        const dur = 14 + rand(i, 4) * 16;
        const delay = -rand(i, 5) * 20;
        return (
          <span key={i} className="pd-float absolute text-accent"
            style={{ left: `${left}%`, top: `${top}%`, fontSize: `${size}rem`, animationDuration: `${dur}s`, animationDelay: `${delay}s` }}
            dangerouslySetInnerHTML={{ __html: renderMath(src) }} />
        );
      })}
    </div>
  );
}
