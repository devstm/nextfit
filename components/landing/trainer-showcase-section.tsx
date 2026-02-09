import { TrainerShowcaseCard } from "./trainer-showcase-card";
import { Button } from "@/components/ui/button";
import Link from "next/link";

interface TrainerData {
  id: string;
  display_name: string;
  bio: string | null;
  avatar_url: string | null;
  specializations: string[];
  experience_years: number;
  city: string | null;
  country: string | null;
  hourly_rate: number | null;
  currency: string;
  is_verified: boolean;
}

export function TrainerShowcaseSection({
  trainers,
}: {
  trainers: TrainerData[];
}) {
  if (trainers.length === 0) return null;

  return (
    <section className="w-full bg-muted/50 px-4 py-16 sm:py-24">
      <div className="mx-auto max-w-6xl">
        <div className="mb-12 text-center">
          <h2 className="text-3xl font-bold tracking-tight sm:text-4xl">
            Meet Our Top Trainers
          </h2>
          <p className="mt-3 text-muted-foreground">
            Verified professionals ready to help you achieve your goals
          </p>
        </div>
        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {trainers.map((trainer) => (
            <TrainerShowcaseCard key={trainer.id} trainer={trainer} />
          ))}
        </div>
        <div className="mt-10 text-center">
          <Button asChild variant="outline" size="lg">
            <Link href="/trainers">View All Trainers</Link>
          </Button>
        </div>
      </div>
    </section>
  );
}
