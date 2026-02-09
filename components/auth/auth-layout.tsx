"use client";

import Link from "next/link";
import { Search, Heart, ChevronDown } from "lucide-react";
import { Button } from "@/components/ui/button";

interface AuthLayoutProps {
  children: React.ReactNode;
}

export function AuthLayout({ children }: AuthLayoutProps) {
  return (
    <div className="min-h-screen bg-[#A35D3F]">
      {/* Navbar */}
      <nav className="flex h-20 w-full items-center px-4 lg:px-6">
        {/* Logo */}
        <Link href="/" className="flex items-center text-xl font-bold tracking-tight">
          <span className="text-white">&lt;</span>
          <span className="text-white">NEX</span>
          <span className="text-white font-normal">fiit</span>
        </Link>

        {/* Nav Links - Takes most of the width */}
        <div className="hidden flex-1 items-center justify-center gap-10 lg:flex">
          <Link href="/" className="text-sm text-white hover:text-white/80">
            Home
          </Link>
          <button className="flex items-center gap-1 text-sm text-white hover:text-white/80">
            Personal Trainers
            <ChevronDown className="h-4 w-4" />
          </button>
          <button className="flex items-center gap-1 text-sm text-white hover:text-white/80">
            Clubs
            <ChevronDown className="h-4 w-4" />
          </button>
          <button className="flex items-center gap-1 text-sm text-white hover:text-white/80">
            Sports
            <ChevronDown className="h-4 w-4" />
          </button>
          <Link href="/about" className="text-sm text-white hover:text-white/80">
            About Us
          </Link>
        </div>

        {/* Actions */}
        <div className="ml-auto flex items-center gap-4 lg:ml-0">
          <button className="hidden text-white hover:text-white/80 lg:block">
            <Search className="h-5 w-5" />
          </button>
          <button className="hidden text-white hover:text-white/80 lg:block">
            <Heart className="h-5 w-5" />
          </button>
          <Button
            asChild
            className="rounded-full bg-[#E07B4C] px-5 text-sm text-white hover:bg-[#C4704B]"
          >
            <Link href="/auth/sign-up">Get Started</Link>
          </Button>
          <Link
            href="/"
            className="hidden text-sm text-white hover:text-white/80 lg:block"
          >
            Help Center!
          </Link>
        </div>
      </nav>

      {/* Main Content */}
      <div className="mx-auto flex max-w-6xl items-center justify-center gap-8 px-6 py-8 lg:justify-between lg:gap-16 lg:py-12">
        {/* Left side - Form */}
        <div className="w-full max-w-md flex-shrink-0">
          {children}
        </div>

        {/* Right side - Hero */}
        <div className="hidden max-w-md flex-shrink lg:block">
          <div className="text-white">
            {/* Brand */}
            <div className="mb-6 text-2xl font-semibold tracking-wide">
              <span className="text-white/60">MAX</span>
              <span className="text-white">FIT</span>
            </div>

            {/* Headline */}
            <h1 className="mb-5 text-4xl font-bold leading-tight">
              Find your Perfect Trainer or Club Near You
            </h1>

            {/* Subtext */}
            <p className="mb-8 text-base leading-relaxed text-white/80">
              Discover professional trainers and sports clubs around you—whether
              you&apos;re into football, yoga, tennis, or anything in between.
              Start your athletic journey by finding the right match in your area.
            </p>

            {/* Trust badges */}
            <div className="flex items-center gap-4">
              <div className="flex -space-x-2">
                <div className="flex h-9 w-9 items-center justify-center rounded-full border-2 border-[#A35D3F] bg-blue-500 text-sm font-bold text-white">
                  J
                </div>
                <div className="flex h-9 w-9 items-center justify-center rounded-full border-2 border-[#A35D3F] bg-green-500 text-sm font-bold text-white">
                  S
                </div>
                <div className="flex h-9 w-9 items-center justify-center rounded-full border-2 border-[#A35D3F] bg-purple-500 text-sm font-bold text-white">
                  M
                </div>
                <div className="flex h-9 w-9 items-center justify-center rounded-full border-2 border-[#A35D3F] bg-orange-500 text-sm font-bold text-white">
                  A
                </div>
              </div>
              <div>
                <p className="font-semibold">20K+ Customers</p>
                <p className="text-sm text-white/70">trust MAXFIT</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
