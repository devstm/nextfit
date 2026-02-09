import { Button } from "@/components/ui/button";
import Link from "next/link";

export function CtaSection() {
  return (
    <section className="px-4 py-16 sm:py-24">
      <div className="mx-auto max-w-3xl rounded-2xl bg-primary px-6 py-16 text-center text-primary-foreground sm:px-12">
        <h2 className="text-3xl font-bold tracking-tight sm:text-4xl">
          Ready to Find Your Perfect Trainer?
        </h2>
        <p className="mt-4 text-primary-foreground/80">
          Join thousands of fitness seekers who found their ideal match
          through Deep Search.
        </p>
        <div className="mt-8 flex flex-col justify-center gap-3 sm:flex-row">
          <Button
            asChild
            size="lg"
            variant="secondary"
          >
            <Link href="/auth/sign-up">Sign Up Free</Link>
          </Button>
          <Button
            asChild
            size="lg"
            variant="outline"
            className="border-primary-foreground/20 text-primary-foreground hover:bg-primary-foreground/10"
          >
            <Link href="/trainers">Explore Trainers</Link>
          </Button>
        </div>
      </div>
    </section>
  );
}
