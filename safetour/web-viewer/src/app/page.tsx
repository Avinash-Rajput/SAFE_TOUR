import Link from "next/link";

export default function Home() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center bg-[#0A0A0F] text-white p-6">
      <div className="text-center max-w-md">
        <h1 className="text-4xl font-extrabold text-[#00E5A0] tracking-tight">SafeTour</h1>
        <p className="mt-4 text-gray-400 text-lg">
          Live location sharing, emergency SOS triggers, and urban safety scoring systems.
        </p>
        <div className="mt-8">
          <p className="text-gray-500 text-sm">
            Enter a session link from your phone to view a live trip.
          </p>
        </div>
      </div>
    </main>
  );
}
