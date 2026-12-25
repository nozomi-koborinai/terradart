// Renders the raster brand assets from their SVG sources in ../branding/:
// the favicon set and favicon.ico from svg/app-icon.svg, png/og-card.png from
// svg/og-card.svg, and the logo and hero PNGs. Run by hand after an SVG
// changes; the PNGs are committed so the site build needs no rasterizer.
import { readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import sharp from "sharp";
import { advance, inter, text } from "../src/lib/og-card.mjs";

const brandingDir = join(dirname(fileURLToPath(import.meta.url)), "..", "..", "branding");
const svg = (name) => readFileSync(join(brandingDir, "svg", name));

const png = (source, size, height = size) =>
  sharp(source, { density: 300 }).resize(size, height).png({ compressionLevel: 9 }).toBuffer();

// The logo and hero SVGs hold live text, which a rasterizer sets in whatever
// font the machine has. Outline it from the Inter the site ships instead.
const outlined = (source) =>
  Buffer.from(
    source.toString().replace(/<text([^>]*)>([^<]*)<\/text>/g, (_, attributes, label) => {
      const attr = (name) => attributes.match(new RegExp(`\\s${name}="([^"]*)"`))?.[1];
      const size = Number(attr("font-size"));
      const tracking = Number(attr("letter-spacing") ?? 0);
      const width = advance(inter, label, size) + tracking * label.length;
      const x = Number(attr("x")) - (attr("text-anchor") === "middle" ? width / 2 : 0);
      const path = text(inter, label, x, Number(attr("y")), size, attr("fill"), tracking);
      return `<g opacity="${attr("opacity") ?? 1}">${path}</g>`;
    }),
  );

const faviconSizes = [16, 32, 48, 180, 512];
const icons = {};
for (const size of faviconSizes) {
  icons[size] = await png(svg("app-icon.svg"), size);
  writeFileSync(join(brandingDir, "favicon", `favicon-${size}.png`), icons[size]);
}

// ICO with PNG-encoded entries (supported by every current browser).
const icoSizes = [16, 32, 48];
const header = Buffer.alloc(6);
header.writeUInt16LE(0, 0);
header.writeUInt16LE(1, 2);
header.writeUInt16LE(icoSizes.length, 4);
let offset = 6 + 16 * icoSizes.length;
const entries = icoSizes.map((size) => {
  const entry = Buffer.alloc(16);
  entry.writeUInt8(size, 0);
  entry.writeUInt8(size, 1);
  entry.writeUInt16LE(1, 4);
  entry.writeUInt16LE(32, 6);
  entry.writeUInt32LE(icons[size].length, 8);
  entry.writeUInt32LE(offset, 12);
  offset += icons[size].length;
  return entry;
});
writeFileSync(
  join(brandingDir, "favicon", "favicon.ico"),
  Buffer.concat([header, ...entries, ...icoSizes.map((s) => icons[s])]),
);

writeFileSync(join(brandingDir, "png", "og-card.png"), await png(svg("og-card.svg"), 1200, 630));

const lockups = [
  ["logo-horizontal-light", "logo-horizontal-512", 512, 153],
  ["logo-horizontal-light", "logo-horizontal-1024", 1024, 306],
  ["logo-horizontal-dark", "logo-horizontal-dark-1024", 1024, 306],
  ["hero", "hero-1600", 1600, 800],
  ["hero", "hero-3200", 3200, 1600],
];
for (const [source, name, width, height] of lockups) {
  writeFileSync(join(brandingDir, "png", `${name}.png`), await png(outlined(svg(`${source}.svg`)), width, height));
}

console.log("render-branding: wrote favicon set, favicon.ico, og-card.png and the logo and hero PNGs");
