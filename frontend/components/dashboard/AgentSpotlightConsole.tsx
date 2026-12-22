import { Button, ButtonLink } from "@/components/ui/Button";
import type { AgentRunResult } from "@/types/agent";
import { getRecommendationUrl } from "@/types/agent";
import { CardLink, DashboardCard } from "./DashboardCard";

interface AgentSpotlightConsoleProps {
  agentOverview: AgentRunResult | null;
  onRunAgent: () => Promise<void>;
  running: boolean;
  error: string | null;
}

const PRIORITY_LABELS = { CRITICAL: "Top priority", HIGH: "High priority", MEDIUM: "Medium priority", LOW: "Low priority" };

export default function AgentSpotlightConsole({ agentOverview, onRunAgent, running, error }: AgentSpotlightConsoleProps) {
  const suggestion = agentOverview?.topRecommendation;
  const details = [
    agentOverview?.currentFocus && `Current focus: ${agentOverview.currentFocus}`,
    agentOverview?.dailyStudyMinutes && `Daily goal: ${agentOverview.dailyStudyMinutes} min`,
  ].filter(Boolean);

  return (
    <DashboardCard title="Finance agent" aside={<CardLink href="/agent">Open the agent</CardLink>}>
      {error && (
        <p role="alert" className="mb-4 rounded-lg bg-destructive/10 px-3 py-2 text-sm text-destructive">
          {error}
        </p>
      )}

      {suggestion ? (
        <>
          <span className="self-start rounded-md bg-primary-tint px-2.5 py-1 text-sm font-medium text-primary-tint-foreground">
            {PRIORITY_LABELS[suggestion.priority]}
          </span>
          <h3 className="mt-3 font-semibold text-foreground">{suggestion.title}</h3>
          {suggestion.description && <p className="mt-1 text-sm text-muted-foreground">{suggestion.description}</p>}
          {suggestion.reason && (
            <p className="mt-3 text-sm text-muted-foreground">
              <span className="font-medium text-foreground">Why this: </span>
              {suggestion.reason}
            </p>
          )}
        </>
      ) : (
        <p className="text-muted-foreground">
          The agent looks at your lessons and quizzes and suggests what to study next.
        </p>
      )}
      {details.length > 0 && <p className="mt-3 text-sm text-muted-foreground">{details.join(". ")}.</p>}

      <div className="mt-auto flex flex-wrap gap-3 pt-6">
        {suggestion && <ButtonLink href={getRecommendationUrl(suggestion)} variant="outline">Start this</ButtonLink>}
        <Button variant={suggestion ? "ghost" : "outline"} onClick={onRunAgent} isLoading={running}>
          {running ? "Checking…" : "Check my progress"}
        </Button>
      </div>
    </DashboardCard>
  );
}
