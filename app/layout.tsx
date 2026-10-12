import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Outwhere",
  description: "Discover events with Outwhere.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
