import {
  Card,
  CardContent,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";

interface TrainerShowcaseData {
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

function formatSpecialization(spec: string): string {
  return spec.replace(/_/g, " ").replace(/\b\w/g, (c) => c.toUpperCase());
}

export function TrainerShowcaseCard({
  trainer,
}: {
  trainer: TrainerShowcaseData;
}) {
  return (
    <Card className="flex h-full flex-col">
      <CardHeader className="pb-3">
        <div className="flex items-start justify-between gap-2">
          <div className="flex items-center gap-3">
            <div className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-primary/10 text-sm font-semibold text-primary">
              {trainer.display_name.charAt(0).toUpperCase()}
            </div>
            <div>
              <CardTitle className="text-base leading-tight">
                {trainer.display_name}
              </CardTitle>
              {trainer.city && (
                <p className="mt-0.5 text-xs text-muted-foreground">
                  {trainer.city}
                  {trainer.country ? `, ${trainer.country}` : ""}
                </p>
              )}
            </div>
          </div>
          {trainer.is_verified && (
            <Badge variant="default" className="shrink-0 text-xs">
              Verified
            </Badge>
          )}
        </div>
      </CardHeader>

      <CardContent className="flex-1 space-y-3">
        {trainer.bio && (
          <p className="line-clamp-2 text-sm text-muted-foreground">
            {trainer.bio}
          </p>
        )}

        {trainer.specializations.length > 0 && (
          <div className="flex flex-wrap gap-1.5">
            {trainer.specializations.slice(0, 3).map((spec) => (
              <Badge key={spec} variant="secondary" className="text-xs">
                {formatSpecialization(spec)}
              </Badge>
            ))}
            {trainer.specializations.length > 3 && (
              <Badge variant="outline" className="text-xs">
                +{trainer.specializations.length - 3}
              </Badge>
            )}
          </div>
        )}

        <div className="flex items-center gap-4 text-sm text-muted-foreground">
          {trainer.experience_years > 0 && (
            <span>{trainer.experience_years} yr exp</span>
          )}
          {trainer.hourly_rate != null && (
            <span className="font-medium text-foreground">
              {trainer.hourly_rate} {trainer.currency}/hr
            </span>
          )}
        </div>
      </CardContent>
    </Card>
  );
}
