import Link from "next/link";
import { ArrowRight, Heart, Building2 } from "lucide-react";
import Image from "next/image";

interface Club {
  id: string;
  name: string;
  imageUrl?: string | null;
  distance: string;
  priceFrom: number;
  sport?: string;
}

interface ClubsNearbySectionProps {
  clubs?: Club[];
}

function ClubPreviewCard({
  name,
  imageUrl,
  distance,
  priceFrom,
  sport,
}: {
  name: string;
  imageUrl?: string | null;
  distance: string;
  priceFrom: number;
  sport?: string;
}) {
  return (
    <div className="w-[200px] flex-shrink-0">
      {/* Image Container */}
      <div className="relative mb-3 h-[240px] w-full overflow-hidden rounded-2xl bg-gray-100">
        {imageUrl ? (
          <Image
            src={imageUrl}
            alt={name}
            fill
            className="object-cover"
          />
        ) : (
          <div className="flex h-full w-full items-center justify-center bg-gradient-to-br from-gray-200 to-gray-300">
            <Building2 className="h-16 w-16 text-gray-400" />
          </div>
        )}

        {/* Heart Button */}
        <button className="absolute right-3 top-3 flex h-8 w-8 items-center justify-center rounded-full bg-white/90 text-gray-600 shadow-sm transition-colors hover:bg-white hover:text-red-500">
          <Heart className="h-4 w-4" />
        </button>

        {/* Sport Badge */}
        {sport && (
          <div className="absolute bottom-3 left-3 flex h-8 w-8 items-center justify-center rounded-full bg-[#1B4D4A]/90 text-white">
            <Building2 className="h-4 w-4" />
          </div>
        )}
      </div>

      {/* Info */}
      <h3 className="mb-1 font-semibold text-gray-900">{name}</h3>
      <div className="flex items-center justify-between text-sm text-gray-500">
        <span className="flex items-center gap-1">
          <Building2 className="h-3.5 w-3.5" />
          {distance}
        </span>
        <span>From ${priceFrom}/hr</span>
      </div>
    </div>
  );
}

export function ClubsNearbySection({ clubs }: ClubsNearbySectionProps) {
  // Placeholder data if no clubs provided
  const displayClubs: Club[] = clubs?.length
    ? clubs
    : Array.from({ length: 6 }).map((_, i) => ({
        id: String(i),
        name: "Club Name",
        imageUrl: null,
        distance: "1km",
        priceFrom: 30,
        sport: "fitness",
      }));

  return (
    <section className="bg-white py-12">
      <div className="mx-auto max-w-7xl px-4 sm:px-6">
        {/* Header */}
        <div className="mb-6 flex items-center justify-between">
          <h2 className="text-xl font-bold text-gray-900">
            Clubs nearest by 50km
          </h2>
          <Link
            href="/clubs"
            className="flex items-center gap-1 rounded-full border border-gray-200 bg-white px-4 py-2 text-sm font-medium text-gray-700 hover:bg-gray-50"
          >
            See All
            <ArrowRight className="h-4 w-4" />
          </Link>
        </div>

        {/* Horizontal Scroll Container */}
        <div className="flex gap-4 overflow-x-auto pb-4 scrollbar-hide">
          {displayClubs.map((club) => (
            <ClubPreviewCard
              key={club.id}
              name={club.name}
              imageUrl={club.imageUrl}
              distance={club.distance}
              priceFrom={club.priceFrom}
              sport={club.sport}
            />
          ))}
        </div>
      </div>
    </section>
  );
}
