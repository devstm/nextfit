import { Suspense } from "react";
import { createClient } from "@/lib/supabase/server";
import { Navbar } from "@/components/landing/navbar";
import { HeroSection } from "@/components/landing/hero-section";
import { TrainersNearbySection } from "@/components/landing/trainers-nearby-section";
import { ClubsNearbySection } from "@/components/landing/clubs-nearby-section";
import { AppDownloadSection } from "@/components/landing/app-download-section";
import { WhyChooseUsSection } from "@/components/landing/why-choose-us-section";
import { Footer } from "@/components/landing/footer";

async function DynamicSections() {
  const supabase = await createClient();

  const { data: trainers } = await supabase
    .from("trainer_profiles")
    .select(
      "id, display_name, avatar_url, specializations, city, hourly_rate, currency"
    )
    .eq("is_available", true)
    .eq("is_verified", true)
    .order("experience_years", { ascending: false })
    .limit(8);

  return (
    <>
      <TrainersNearbySection trainers={trainers ?? []} />
      <ClubsNearbySection />
    </>
  );
}

export default function Home() {
  return (
    <main className="min-h-screen flex flex-col bg-white">
      <Navbar />
      <HeroSection />
      <Suspense>
        <DynamicSections />
      </Suspense>
      <AppDownloadSection />
      <WhyChooseUsSection />
      <Footer />
    </main>
  );
}
