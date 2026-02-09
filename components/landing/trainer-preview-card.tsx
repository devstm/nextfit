import { Heart, User } from "lucide-react";
import Image from "next/image";

interface TrainerPreviewCardProps {
  name: string;
  imageUrl?: string;
  distance: string;
  priceFrom: number;
  currency?: string;
  specialization?: string;
}

export function TrainerPreviewCard({
  name,
  imageUrl,
  distance,
  priceFrom,
  currency = "USD",
  specialization,
}: TrainerPreviewCardProps) {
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
            <User className="h-16 w-16 text-gray-400" />
          </div>
        )}

        {/* Heart Button */}
        <button className="absolute right-3 top-3 flex h-8 w-8 items-center justify-center rounded-full bg-white/90 text-gray-600 shadow-sm transition-colors hover:bg-white hover:text-red-500">
          <Heart className="h-4 w-4" />
        </button>

        {/* Specialization Badge */}
        {specialization && (
          <div className="absolute bottom-3 left-3 flex h-8 w-8 items-center justify-center rounded-full bg-[#E07B4C]/90 text-white">
            <svg
              className="h-4 w-4"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
            >
              <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z" />
            </svg>
          </div>
        )}
      </div>

      {/* Info */}
      <h3 className="mb-1 font-semibold text-gray-900">{name}</h3>
      <div className="flex items-center justify-between text-sm text-gray-500">
        <span className="flex items-center gap-1">
          <User className="h-3.5 w-3.5" />
          {distance}
        </span>
        <span>From ${priceFrom}/hr</span>
      </div>
    </div>
  );
}
