export const providers = [
  { id: "google", name: "Google Cloud", package: "terradart_google" },
  { id: "aws", name: "AWS", package: "terradart_aws" },
  { id: "azure", name: "Azure", package: "terradart_azure" },
  { id: "cloudflare", name: "Cloudflare", package: "terradart_cloudflare" },
  { id: "appwrite", name: "Appwrite", package: "terradart_appwrite" },
  { id: "supabase", name: "Supabase", package: "terradart_supabase" },
] as const;

// The landing page shows a provider's example and links its pub.dev page.
// Supabase has neither yet.
export const landingProviders = providers.filter((p) => p.id !== "supabase");

export type LandingProviderId = (typeof landingProviders)[number]["id"];
