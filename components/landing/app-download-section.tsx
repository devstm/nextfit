import Image from "next/image";
import Link from "next/link";

export function AppDownloadSection() {
  return (
    <section className="bg-[#A35D3F]">
      <div className="mx-auto grid max-w-7xl items-center gap-8 px-4 py-16 sm:px-6 lg:grid-cols-2 lg:gap-16 lg:py-0">
        {/* Phone Mockup */}
        <div className="relative flex justify-center lg:justify-start">
          <div className="relative h-[400px] w-[200px] lg:h-[500px] lg:w-[250px]">
            {/* Phone Frame */}
            <div className="absolute inset-0 rounded-[3rem] bg-gray-900 p-2 shadow-2xl">
              <div className="flex h-full w-full items-center justify-center rounded-[2.5rem] bg-gradient-to-b from-gray-800 to-gray-900">
                {/* App Screen Content */}
                <div className="text-center">
                  <span className="text-2xl font-semibold tracking-wide text-white/60">MAX</span>
                  <span className="text-2xl font-semibold tracking-wide text-white">FIT</span>
                </div>
              </div>
            </div>
          </div>
        </div>

        {/* Content */}
        <div className="text-center text-white lg:text-left">
          <p className="mb-2 text-sm font-medium uppercase tracking-wider text-white/70">
            [ABOUT US]
          </p>
          <h2 className="mb-6 text-3xl font-bold lg:text-4xl">
            Get the <span className="text-white/70">Max</span>
            <span className="italic">Fit</span> App
            <br />
            – Anytime, Anywhere!
          </h2>
          <p className="mb-4 text-white/80">
            Stay connected on the go. With the MaxFit mobile app, you can
            effortlessly search for sports clubs or personal trainers near you,
            compare profiles, read reviews, and make instant bookings.
          </p>
          <p className="mb-8 text-white/80">
            Track your activity, manage upcoming sessions, and enjoy a seamless
            experience—anytime, anywhere, right from your phone.
          </p>

          {/* App Store Buttons */}
          <div className="flex flex-wrap justify-center gap-4 lg:justify-start">
            <Link
              href="#"
              className="flex items-center gap-2 rounded-lg border border-white/30 bg-black px-4 py-2.5 transition-colors hover:bg-gray-900"
            >
              <svg className="h-7 w-7" viewBox="0 0 24 24" fill="white">
                <path d="M18.71 19.5c-.83 1.24-1.71 2.45-3.05 2.47-1.34.03-1.77-.79-3.29-.79-1.53 0-2 .77-3.27.82-1.31.05-2.3-1.32-3.14-2.53C4.25 17 2.94 12.45 4.7 9.39c.87-1.52 2.43-2.48 4.12-2.51 1.28-.02 2.5.87 3.29.87.78 0 2.26-1.07 3.81-.91.65.03 2.47.26 3.64 1.98-.09.06-2.17 1.28-2.15 3.81.03 3.02 2.65 4.03 2.68 4.04-.03.07-.42 1.44-1.38 2.83M13 3.5c.73-.83 1.94-1.46 2.94-1.5.13 1.17-.34 2.35-1.04 3.19-.69.85-1.83 1.51-2.95 1.42-.15-1.15.41-2.35 1.05-3.11z" />
              </svg>
              <div className="text-left">
                <p className="text-[10px] text-white/70">Download on the</p>
                <p className="text-sm font-semibold text-white">App Store</p>
              </div>
            </Link>
            <Link
              href="#"
              className="flex items-center gap-2 rounded-lg border border-white/30 bg-black px-4 py-2.5 transition-colors hover:bg-gray-900"
            >
              <svg className="h-6 w-6" viewBox="0 0 24 24" fill="white">
                <path d="M3,20.5V3.5C3,2.91 3.34,2.39 3.84,2.15L13.69,12L3.84,21.85C3.34,21.6 3,21.09 3,20.5M16.81,15.12L6.05,21.34L14.54,12.85L16.81,15.12M20.16,10.81C20.5,11.08 20.75,11.5 20.75,12C20.75,12.5 20.53,12.9 20.18,13.18L17.89,14.5L15.39,12L17.89,9.5L20.16,10.81M6.05,2.66L16.81,8.88L14.54,11.15L6.05,2.66Z" />
              </svg>
              <div className="text-left">
                <p className="text-[10px] text-white/70">GET IT ON</p>
                <p className="text-sm font-semibold text-white">Google Play</p>
              </div>
            </Link>
          </div>
        </div>
      </div>
    </section>
  );
}
