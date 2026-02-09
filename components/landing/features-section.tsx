import { Search, Target, Calendar } from "lucide-react";
import {
  Card,
  CardHeader,
  CardContent,
} from "@/components/ui/card";

const FEATURES = [
  {
    icon: Search,
    title: "Deep Search",
    description:
      "Describe your goals in natural language. Our AI understands weight loss, rehab, prenatal fitness, and 40+ specializations.",
  },
  {
    icon: Target,
    title: "Smart Matching",
    description:
      "Get scored matches ranked on a 100-point scale based on goals, location, experience level, and budget.",
  },
  {
    icon: Calendar,
    title: "Book & Train",
    description:
      "Connect with your matched trainer, book sessions, and start your fitness journey — all in one place.",
  },
];

export function FeaturesSection() {
  return (
    <section className="w-full bg-muted/50 px-4 py-16 sm:py-24">
      <div className="mx-auto max-w-6xl">
        <div className="mb-12 text-center">
          <h2 className="text-3xl font-bold tracking-tight sm:text-4xl">
            How Nexfiit Works
          </h2>
          <p className="mt-3 text-muted-foreground">
            Three simple steps to your ideal fitness match
          </p>
        </div>
        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {FEATURES.map((feature) => (
            <Card key={feature.title} className="border-0 bg-background">
              <CardHeader className="pb-3">
                <div className="mb-2 flex h-12 w-12 items-center justify-center rounded-lg bg-primary/10">
                  <feature.icon className="h-6 w-6 text-primary" />
                </div>
                <h3 className="text-lg font-semibold">{feature.title}</h3>
              </CardHeader>
              <CardContent>
                <p className="text-sm text-muted-foreground">
                  {feature.description}
                </p>
              </CardContent>
            </Card>
          ))}
        </div>
      </div>
    </section>
  );
}
