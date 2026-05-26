export default function LivePage({ params }: { params: { session_id: string } }) {
  return (
    <main className="flex min-h-screen items-center justify-center bg-[#0A0A0F]">
      <div className="text-white text-center">
        <h1 className="text-2xl font-bold text-[#00E5A0]">SafeTour Live</h1>
        <p className="text-gray-400 mt-2">Session: {params.session_id}</p>
        <p className="text-gray-500 mt-4 text-sm">Live map coming in Phase 6</p>
      </div>
    </main>
  );
}
