import Link from "next/link";
import { ArrowRight } from "lucide-react";
import { TrainerPreviewCard } from "./trainer-preview-card";

interface Trainer {
  id: string;
  display_name: string;
  avatar_url?: string | null;
  hourly_rate?: number | null;
  currency?: string | null;
  specializations?: string[] | null;
  city?: string | null;
}

interface TrainersNearbySectionProps {
  trainers: Trainer[];
}

export function TrainersNearbySection({ trainers }: TrainersNearbySectionProps) {
  return (
    <section className="bg-gray-50 py-12">
      <div className="mx-auto max-w-7xl px-4 sm:px-6">
        {/* Header */}
        <div className="mb-6 flex items-center justify-between">
          <h2 className="text-xl font-bold text-gray-900">
            Personal Trainers nearest by 50km
          </h2>
          <Link
            href="/trainers"
            className="flex items-center gap-1 rounded-full border border-gray-200 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50"
          >
            See All
            <ArrowRight className="h-4 w-4" />
          </Link>
        </div>

        {/* Horizontal Scroll Container */}
        <div className="flex gap-4 overflow-x-auto pb-4 scrollbar-hide">
          {trainers.length > 0 ? (
            trainers.map((trainer) => (
              <TrainerPreviewCard
                key={trainer.id}
                name={trainer.display_name}
                imageUrl={trainer.avatar_url ?? undefined}
                distance="1km"
                priceFrom={trainer.hourly_rate ?? 30}
                currency={trainer.currency ?? "USD"}
                specialization={trainer.specializations?.[0]}
              />
            ))
          ) : (
            // Placeholder cards when no trainers
            Array.from({ length: 6 }).map((_, i) => (
              <TrainerPreviewCard
                key={i}
                name="Trainer Name"
                distance="1km"
                priceFrom={30}
              />
            ))
          )}
        </div>
      </div>
    </section>
  );
}
