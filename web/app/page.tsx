const highlights = [
  {
    title: "Live rooms",
    body: "Bring designers, engineers, and agents into one shared launch bay with synced decisions and instant history.",
  },
  {
    title: "Deploy loops",
    body: "Turn ideas into testable flows with guided prompts, visual checkpoints, and reusable release tracks.",
  },
  {
    title: "Signal feed",
    body: "Watch product health, task drift, and customer pull in one cinematic control layer.",
  },
];

const metrics = [
  { value: "24/7", label: "Co-build coverage" },
  { value: "3x", label: "Faster concept cycles" },
  { value: "92%", label: "Shared context retention" },
];

const codeLines = [
  "launchRoom({",
  "  operators: ['design', 'ios', 'web'],",
  "  agents: ['scribe', 'qa', 'ops'],",
  "  objective: 'Ship the next orbit together'",
  "});",
  "",
  "syncSignals(teamState).renderTimeline();",
];

export default function Home() {
  return (
    <main className="page-shell">
      <div className="ambient ambient-left" />
      <div className="ambient ambient-right" />

      <header className="topbar">
        <div className="brand">
          <span className="brand-mark">OF</span>
          <span>OrbitFlow</span>
        </div>

        <nav className="nav">
          <a href="#platform">Platform</a>
          <a href="#signals">Signals</a>
          <a href="#stories">Stories</a>
          <a href="#launch">Launch</a>
        </nav>

        <a className="ghost-link" href="#launch">
          Book a demo
        </a>
      </header>

      <section className="hero">
        <div className="hero-copy">
          <span className="eyebrow">Product studios for humans and agents</span>
          <h1>Build the next release in one glowing control room.</h1>
          <p>
            OrbitFlow pairs strategy, code, and automation in a shared interface designed to keep
            momentum high and handoffs low.
          </p>

          <form className="hero-form">
            <input aria-label="Email address" placeholder="Enter your work email" type="email" />
            <button type="submit">Start free orbit</button>
          </form>

          <div className="hero-actions">
            <a className="secondary-button" href="#platform">
              Explore the platform
            </a>
            <p className="support-copy">No sales maze. Preview the workflow in under two minutes.</p>
          </div>
        </div>

        <div className="hero-visual" aria-hidden="true">
          <div className="orb orb-scout">
            <span>S</span>
          </div>
          <div className="orb orb-pulse">
            <span>P</span>
          </div>
          <div className="orb orb-spark">
            <span>*</span>
          </div>

          <div className="code-stage">
            <div className="window-bar">
              <span />
              <span />
              <span />
            </div>

            <div className="code-grid">
              <div className="code-panel">
                <div className="tab-row">
                  <span className="active-tab">launch-room.ts</span>
                  <span>signals.css</span>
                  <span>orbit-view.swift</span>
                </div>

                <pre>
                  {codeLines.map((line) => (
                    <code key={line}>{line}</code>
                  ))}
                </pre>
              </div>

              <aside className="signal-panel">
                <p className="signal-label">Mission signal</p>
                <h2>Shipping together beats shipping louder.</h2>
                <ul>
                  <li>Instant brief generation</li>
                  <li>Cross-device launch status</li>
                  <li>Native iOS and web handoff</li>
                </ul>
              </aside>
            </div>
          </div>
        </div>
      </section>

      <section className="metrics" id="signals">
        {metrics.map((metric) => (
          <article className="metric-card" key={metric.label}>
            <strong>{metric.value}</strong>
            <span>{metric.label}</span>
          </article>
        ))}
      </section>

      <section className="feature-band" id="platform">
        <div className="section-heading">
          <span className="eyebrow">Inside the platform</span>
          <h2>Everything important stays visible while the work keeps moving.</h2>
        </div>

        <div className="feature-grid">
          {highlights.map((item) => (
            <article className="feature-card" key={item.title}>
              <div className="feature-icon">{item.title.charAt(0)}</div>
              <h3>{item.title}</h3>
              <p>{item.body}</p>
            </article>
          ))}
        </div>
      </section>

      <section className="story-panel" id="stories">
        <div>
          <span className="eyebrow">Designed for focus</span>
          <h2>Dark, calm, and signal-rich by default.</h2>
        </div>

        <p>
          The interface takes its cues from mission control: deep contrast, floating status
          objects, and one clear path from idea to release. The result feels cinematic without
          losing utility.
        </p>
      </section>
    </main>
  );
}
