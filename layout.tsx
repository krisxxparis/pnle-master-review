import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "PNLE Master Review",
  description: "PNLE practice, mock examinations, rationales, and progress tracking."
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="en"><body>{children}</body></html>;
}
