import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "OrbitFlow",
  description: "A collaborative product studio for human teams and AI operators.",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
