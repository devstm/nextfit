"use client";

import Link from "next/link";
import { Home, LayoutGrid, Headphones, Heart, MessageCircle } from "lucide-react";
import { Button } from "@/components/ui/button";
import { usePathname } from "next/navigation";

export function Navbar() {
  const pathname = usePathname();
  const isHome = pathname === "/";

  return (
    <nav className="sticky top-0 z-50 w-full bg-white shadow-sm">
      <div className="mx-auto flex h-20 max-w-7xl items-center justify-between px-4 sm:px-6">
        {/* Logo */}
        <Link href="/" className="flex items-center text-xl font-bold tracking-tight">
          <span className="text-[#E07B4C]">&lt;</span>
          <span className="text-gray-900">NEX</span>
          <span className="text-gray-900 font-normal">fiit</span>
        </Link>

        {/* Nav Links */}
        <div className="hidden items-center gap-8 md:flex">
          <Link
            href="/"
            className={`flex items-center gap-2 text-sm font-medium ${
              isHome ? "text-[#E07B4C]" : "text-gray-600 hover:text-gray-900"
            }`}
          >
            <Home className="h-4 w-4" />
            Home
          </Link>
          <Link
            href="/services"
            className="flex items-center gap-2 text-sm font-medium text-gray-600 hover:text-gray-900"
          >
            <LayoutGrid className="h-4 w-4" />
            Our Services
          </Link>
          <Link
            href="/help"
            className="flex items-center gap-2 text-sm font-medium text-gray-600 hover:text-gray-900"
          >
            <Headphones className="h-4 w-4" />
            Help Center
          </Link>
        </div>

        {/* Actions */}
        <div className="flex items-center gap-3">
          <button className="hidden rounded-full border border-gray-200 p-2.5 text-gray-600 hover:bg-gray-50 md:block">
            <Heart className="h-5 w-5" />
          </button>
          <button className="hidden rounded-full border border-gray-200 p-2.5 text-gray-600 hover:bg-gray-50 md:block">
            <MessageCircle className="h-5 w-5" />
          </button>
          <Button
            asChild
            className="rounded-full bg-[#1B4D4A] px-6 text-sm text-white hover:bg-[#163d3b]"
          >
            <Link href="/auth/sign-up">Get Started</Link>
          </Button>
        </div>
      </div>
    </nav>
  );
}
