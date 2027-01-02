// Decorative animation over the original photograph; not a physical solver.
(() => {
  "use strict";
  const image = document.querySelector(".book-art img");
  const canvas = document.querySelector(".sand-motion");
  const toggle = document.querySelector(".motion-toggle");
  if (!image || !canvas || !toggle) return;

  const ctx = canvas.getContext("2d");
  if (!ctx) return;
  // Keep tiny hops visible over the faded mobile photo without overpowering it.
  const syncOpacity = () => { canvas.style.opacity = String(Math.max(.45, Number(getComputedStyle(image).opacity))); };
  syncOpacity();
  window.addEventListener("resize", syncOpacity);
  const reduced = window.matchMedia("(prefers-reduced-motion: reduce)");
  let grains = [];
  let ready = false;
  let paused = reduced.matches;
  let frame = 0;
  let last = 0;
  let elapsed = 0;
  const rand = (a, b) => a + Math.random() * (b - a);

  function seed() {
    if (ready || !image.naturalWidth || !image.naturalHeight) return;
    canvas.width = image.naturalWidth;
    canvas.height = image.naturalHeight;
    const w = canvas.width, h = canvas.height;
    const sample = document.createElement("canvas");
    sample.width = w;
    sample.height = h;
    const sampler = sample.getContext("2d", { willReadFrequently: true });
    if (!sampler) return;
    sampler.drawImage(image, 0, 0);
    let pixels;
    try {
      pixels = sampler.getImageData(0, 0, w, h).data;
    } catch {
      return; // Static photo remains visible if sampling is unavailable.
    }
    const brightness = (x, y) => pixels[(y * w + x) * 4];
    // Choose actual grains along the bright sand curves, not empty black space.
    for (let tries = 0; tries < 48000 && grains.length < 570; tries++) {
      const x = Math.floor(rand(9, w - 9)), y = Math.floor(rand(9, h - 9));
      const b = brightness(x, y);
      if (b < 125 || Math.min(brightness(x + 2, y), brightness(x - 2, y),
        brightness(x, y + 2), brightness(x, y - 2)) > 145) continue;
      grains.push({
        x, y, angle: rand(0, Math.PI * 2), height: rand(3, 8.5),
        shift: rand(.7, 2.8), radius: rand(.65, 1.3), period: rand(.65, 2.0),
        offset: Math.random(), alpha: rand(.75, 1)
      });
    }
    if (!grains.length) return;
    ready = true;
    sync();
  }

  function draw(now) {
    frame = 0;
    if (!ready || paused || document.hidden) return;
    if (last && now - last < 1000 / 30) {
      frame = requestAnimationFrame(draw);
      return;
    }
    if (last) elapsed += Math.min((now - last) / 1000, .1);
    last = now;
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    for (const g of grains) {
      const cycle = (elapsed / g.period + g.offset) % 1;
      // A brief hop followed by a quiet interval, with staggered phases.
      if (cycle > .48) continue;
      const t = cycle / .48;
      const hop = 4 * t * (1 - t);
      const side = Math.sin(Math.PI * 2 * t) * g.shift;
      const x = g.x + Math.cos(g.angle) * side;
      const y = g.y + Math.sin(g.angle) * side - g.height * hop;
      // Dim the original grain very slightly as its animated counterpart jumps.
      ctx.fillStyle = "rgba(0,0,0," + (.18 * hop) + ")";
      ctx.beginPath();
      ctx.arc(g.x, g.y, g.radius + .15, 0, 2 * Math.PI);
      ctx.fill();
      ctx.fillStyle = "rgba(250,250,250," + (g.alpha * Math.sqrt(hop)) + ")";
      ctx.beginPath();
      ctx.arc(x, y, g.radius, 0, 2 * Math.PI);
      ctx.fill();
    }
    frame = requestAnimationFrame(draw);
  }

  function sync() {
    if (frame) cancelAnimationFrame(frame);
    frame = 0;
    last = 0;
    const enabled = ready && !paused;
    canvas.hidden = !enabled;
    toggle.hidden = !ready;
    toggle.textContent = paused ? "Käynnistä animaatio" : "Pysäytä animaatio";
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    if (enabled && !document.hidden) frame = requestAnimationFrame(draw);
  }

  toggle.addEventListener("click", () => { paused = !paused; sync(); });
  reduced.addEventListener("change", () => { paused = reduced.matches; sync(); });
  document.addEventListener("visibilitychange", sync);
  if (image.complete) seed();
  else image.addEventListener("load", seed, { once: true });
})();
