import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import { defineConfig } from "astro/config";
import starlight from "@astrojs/starlight";
import mdx from "@astrojs/mdx";
import { unified } from "@astrojs/markdown-remark";
import rehypeMermaid from "rehype-mermaid";
import starlightLlmsTxt from "starlight-llms-txt";
import { SITE, ogImageUrl } from "./src/lib/og-image.mjs";
import ogCards from "./src/lib/og-cards-plugin.mjs";
import { providers } from "./src/lib/providers.ts";

const websiteDir = dirname(fileURLToPath(import.meta.url));
const mermaidInit = readFileSync(
  join(websiteDir, "src/scripts/mermaid-init.mjs"),
  "utf8",
);

// https://astro.build/config
export default defineConfig({
  site: SITE,
  integrations: [
    starlight({
      title: "Terradart",
      description:
        "Documentation for Terradart — cloud infrastructure in typed Dart.",
      defaultLocale: "root",
      locales: {
        root: { label: "English", lang: "en" },
      },
      social: [
        {
          icon: "github",
          label: "GitHub",
          href: "https://github.com/nozomi-koborinai/terradart",
        },
        {
          icon: "x.com",
          label: "X",
          href: "https://x.com/terradart_dev",
        },
        {
          icon: "discord",
          label: "Discord",
          href: "https://discord.gg/Wuk52VBT77",
        },
      ],
      sidebar: [
        {
          label: "Start",
          items: [
            { label: "Overview", slug: "docs" },
            "docs/getting-started",
            "docs/start/flutter-app",
            "docs/start/new-project",
            "docs/start/migrate-terraform",
            "docs/start/ai-agent",
            "docs/why-terradart",
          ],
        },
        {
          label: "Guides",
          items: [
            "docs/arguments",
            "docs/environments",
            "docs/client-outputs",
            "docs/migrate-from-hcl",
          ],
        },
        {
          label: "Providers",
          items: providers.map((p) => ({
            label: p.name,
            slug: `docs/providers/${p.id}`,
          })),
        },
        {
          label: "Reference",
          items: [
            "docs/cli",
            {
              label: "Coverage",
              collapsed: true,
              items: [
                { label: "Overview", slug: "docs/coverage" },
                { label: "Google Cloud", slug: "docs/coverage/google" },
                { label: "Google Cloud (beta-only)", slug: "docs/coverage/google-beta" },
                { label: "AWS", slug: "docs/coverage/aws" },
                { label: "Azure", slug: "docs/coverage/azure" },
                { label: "Cloudflare", slug: "docs/coverage/cloudflare" },
                { label: "Appwrite", slug: "docs/coverage/appwrite" },
                { label: "Supabase", slug: "docs/coverage/supabase" },
              ],
            },
            {
              label: "API reference",
              link: "https://pub.dev/packages?q=terradart",
              attrs: { target: "_blank", rel: "noopener" },
            },
          ],
        },
        {
          label: "Under the hood",
          items: ["docs/how-it-works", "docs/how-its-built"],
        },
        {
          label: "Project",
          items: ["docs/upgrading", "docs/status"],
        },
      ],
      plugins: [
        ogCards(),
        starlightLlmsTxt({
          promote: ["index*", "docs", "docs/getting-started", "docs/start/**", "docs/cli"],
          demote: ["docs/coverage/**"],
          exclude: ["docs/coverage/**"],
        }),
      ],
      components: {
        SiteTitle: "./src/components/StarlightSiteTitle.astro",
      },
      favicon: "/favicon.svg",
      customCss: [
        "@fontsource-variable/inter",
        "@fontsource-variable/jetbrains-mono",
        "./src/styles/tokens.css",
        "./src/styles/starlight.css",
        "./src/styles/pipeline.css",
      ],
      head: [
        { tag: "link", attrs: { rel: "icon", href: "/favicon.ico", sizes: "48x48" } },
        { tag: "link", attrs: { rel: "apple-touch-icon", href: "/apple-touch-icon.png" } },
        { tag: "meta", attrs: { name: "theme-color", content: "#0B0D12" } },
        { tag: "meta", attrs: { property: "og:image:width", content: "1200" } },
        { tag: "meta", attrs: { property: "og:image:height", content: "630" } },
        { tag: "meta", attrs: { name: "twitter:card", content: "summary_large_image" } },
        { tag: "meta", attrs: { name: "twitter:site", content: "@terradart_dev" } },
        {
          tag: "script",
          attrs: { type: "module" },
          content: mermaidInit,
        },
      ],
    }),
    mdx(),
  ],
  vite: {
    // Bundled pages cannot locate branding/ from their own module URL.
    define: { "import.meta.env.OG_IMAGE_URL": JSON.stringify(ogImageUrl) },
  },
  markdown: {
    processor: unified({
      rehypePlugins: [[rehypeMermaid, { strategy: "pre-mermaid" }]],
    }),
  },
  redirects: {
    "/docs/aws/": "/docs/providers/aws/",
    "/docs/migrating/": "/docs/upgrading/",
    "/docs/architecture/": "/docs/how-it-works/",
    "/docs/agents/": "/docs/start/ai-agent/",
    "/docs/agent/": "/docs/start/ai-agent/",
    "/docs/agent/install/": "/docs/start/ai-agent/",
    "/docs/agent/clients/": "/docs/start/ai-agent/",
    "/docs/agent/tools-reference/": "/docs/start/ai-agent/",
    "/docs/agent/recipes/": "/docs/start/ai-agent/",
  },
});
