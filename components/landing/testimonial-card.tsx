import { Card, CardContent } from "@/components/ui/card";
import { Star } from "lucide-react";

interface TestimonialData {
  id: string;
  author_name: string;
  author_role: string | null;
  author_avatar_url: string | null;
  content: string;
  rating: number;
}

export function TestimonialCard({
  testimonial,
}: {
  testimonial: TestimonialData;
}) {
  return (
    <Card className="flex h-full flex-col">
      <CardContent className="flex flex-1 flex-col gap-4 pt-6">
        <div className="flex gap-0.5">
          {Array.from({ length: 5 }).map((_, i) => (
            <Star
              key={i}
              className={`h-4 w-4 ${
                i < testimonial.rating
                  ? "fill-primary text-primary"
                  : "text-muted-foreground/30"
              }`}
            />
          ))}
        </div>
        <blockquote className="flex-1 text-sm leading-relaxed text-muted-foreground">
          &ldquo;{testimonial.content}&rdquo;
        </blockquote>
        <div className="flex items-center gap-3 pt-2">
          <div className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-primary/10 text-sm font-semibold text-primary">
            {testimonial.author_name.charAt(0)}
          </div>
          <div>
            <p className="text-sm font-medium">{testimonial.author_name}</p>
            {testimonial.author_role && (
              <p className="text-xs text-muted-foreground">
                {testimonial.author_role}
              </p>
            )}
          </div>
        </div>
      </CardContent>
    </Card>
  );
}
