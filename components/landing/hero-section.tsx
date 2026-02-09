"use client";

import { Search, MapPin, ChevronDown } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { useState } from "react";

export function HeroSection() {
  const [quickSearch, setQuickSearch] = useState("");
  const [deepSearch, setDeepSearch] = useState("");
  const [address, setAddress] = useState("");

  return (
    <section className="bg-gradient-to-b from-white to-gray-50 pb-8 pt-6">
      <div className="mx-auto max-w-7xl px-4 sm:px-6">
        {/* Quick Search Box */}
        <div className="mx-auto mb-10 max-w-2xl">
          <div className="rounded-xl bg-white p-4 shadow-lg">
            <p className="mb-2 text-sm font-medium text-gray-700">Quick search for</p>
            <div className="flex gap-2">
              <div className="relative flex-1">
                <Search className="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-gray-400" />
                <Input
                  type="text"
                  placeholder="Type here"
                  value={quickSearch}
                  onChange={(e) => setQuickSearch(e.target.value)}
                  className="h-11 rounded-lg border-gray-200 bg-gray-50 pl-10"
                />
              </div>
              <Button className="h-11 rounded-lg bg-[#E07B4C] px-6 hover:bg-[#c96a3f]">
                <Search className="h-4 w-4" />
              </Button>
            </div>
          </div>
        </div>

        {/* Headline */}
        <div className="mb-10 text-center">
          <h1 className="mb-4 text-3xl font-bold text-gray-900 sm:text-4xl lg:text-5xl">
            Start your fitness journey today ...
            <br />
            Your perfect fitness coach is just a click away!
          </h1>
          <p className="mx-auto max-w-2xl text-gray-600">
            One platform. Unlimited training, mindful moments, and nutritional insights.
          </p>
        </div>

        {/* Advanced Search Bar */}
        <div className="mx-auto max-w-5xl">
          <div className="rounded-2xl border border-gray-200 bg-white p-4 shadow-sm">
            <div className="grid gap-4 md:grid-cols-[1fr_1fr_auto_auto_auto]">
              {/* Deep Search Input */}
              <div>
                <p className="mb-1.5 text-xs font-medium text-gray-500">You&apos;re deeply searching about ..</p>
                <div className="relative">
                  <Search className="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-gray-400" />
                  <Input
                    type="text"
                    placeholder="Type here"
                    value={deepSearch}
                    onChange={(e) => setDeepSearch(e.target.value)}
                    className="h-10 rounded-lg border-0 bg-transparent pl-10 text-sm focus-visible:ring-0"
                  />
                </div>
              </div>

              {/* Address Input */}
              <div className="border-l border-gray-200 pl-4">
                <p className="mb-1.5 text-xs font-medium text-gray-500">Address</p>
                <div className="relative">
                  <MapPin className="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-gray-400" />
                  <Input
                    type="text"
                    placeholder="Type here"
                    value={address}
                    onChange={(e) => setAddress(e.target.value)}
                    className="h-10 rounded-lg border-0 bg-transparent pl-10 text-sm focus-visible:ring-0"
                  />
                </div>
              </div>

              {/* Club or Trainer Dropdown */}
              <div className="border-l border-gray-200 pl-4">
                <p className="mb-1.5 text-xs font-medium text-gray-500">Club or Trainer</p>
                <button className="flex h-10 w-full min-w-[120px] items-center justify-between rounded-lg px-3 text-sm text-gray-600 hover:bg-gray-50">
                  Any
                  <ChevronDown className="h-4 w-4 text-gray-400" />
                </button>
              </div>

              {/* Sport Dropdown */}
              <div className="border-l border-gray-200 pl-4">
                <p className="mb-1.5 text-xs font-medium text-gray-500">Sport</p>
                <button className="flex h-10 w-full min-w-[100px] items-center justify-between rounded-lg px-3 text-sm text-gray-600 hover:bg-gray-50">
                  Any
                  <ChevronDown className="h-4 w-4 text-gray-400" />
                </button>
              </div>

              {/* Search Button */}
              <div className="flex items-end">
                <Button className="h-10 w-10 rounded-lg bg-[#E07B4C] p-0 hover:bg-[#c96a3f]">
                  <Search className="h-4 w-4" />
                </Button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
