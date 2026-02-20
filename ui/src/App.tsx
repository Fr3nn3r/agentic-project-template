import { useEffect, useState } from "react";

function App() {
  const [health, setHealth] = useState<string>("checking...");

  useEffect(() => {
    fetch("/api/health")
      .then((res) => res.json())
      .then((data) => setHealth(data.status))
      .catch(() => setHealth("unavailable"));
  }, []);

  return (
    <div className="min-h-screen bg-background text-foreground">
      <header className="border-b border-border px-6 py-4">
        <div className="flex items-center justify-between">
          <h1 className="text-xl font-semibold">My App</h1>
          <span className="text-sm text-muted-foreground">API: {health}</span>
        </div>
      </header>
      <main className="mx-auto max-w-5xl px-6 py-8">
        <p className="text-muted-foreground">
          Edit <code className="rounded bg-muted px-1.5 py-0.5 text-sm">src/App.tsx</code> to get
          started.
        </p>
      </main>
    </div>
  );
}

export default App;
