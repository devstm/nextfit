const STEPS = [
  {
    step: 1,
    title: "Type What You Need",
    description:
      'Use natural language like "Lose weight after pregnancy" or "Rehab coach in London under $80/hr".',
  },
  {
    step: 2,
    title: "Review Your Matches",
    description:
      "Our scoring engine ranks trainers on goals, location, experience, and budget — so the best fits appear first.",
  },
  {
    step: 3,
    title: "Start Training",
    description:
      "Connect with your matched trainer, book your first session, and begin your fitness journey.",
  },
];

export function HowItWorksSection() {
  return (
    <section className="px-4 py-16 sm:py-24">
      <div className="mx-auto max-w-4xl">
        <div className="mb-12 text-center">
          <h2 className="text-3xl font-bold tracking-tight sm:text-4xl">
            Get Started in Minutes
          </h2>
        </div>
        <div className="grid gap-8 sm:grid-cols-3">
          {STEPS.map((item) => (
            <div key={item.step} className="flex flex-col items-center text-center">
              <div className="mb-4 flex h-14 w-14 items-center justify-center rounded-full bg-primary text-xl font-bold text-primary-foreground">
                {item.step}
              </div>
              <h3 className="mb-2 text-lg font-semibold">{item.title}</h3>
              <p className="text-sm text-muted-foreground">
                {item.description}
              </p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
