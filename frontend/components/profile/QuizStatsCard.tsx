import Link from "next/link";
import { formatNumber } from "@/lib/utils";
import type { QuizStats, TopicScore } from "@/types/profile";
import { NothingYet, ProfileSection } from "./ProfileSection";

const attempts = (n: number) => `${formatNumber(n)} ${n === 1 ? "attempt" : "attempts"}`;
const percent = (score: number) => `${Math.round(score)}%`;

export function QuizStatsCard({ stats }: { stats: QuizStats }) {
  return (
    <ProfileSection id="quiz-heading" title="Quiz results">
      {stats.attempts === 0 ? (
        <NothingYet>
          Your average score and your best topic appear here after your first quiz.{" "}
          <Link href="/quizzes" className="font-medium text-primary underline">Take a quiz</Link>
        </NothingYet>
      ) : (
        <>
          <dl className="grid grid-cols-1 gap-3 sm:grid-cols-3">
            <Stat label="Average score" value={percent(stats.averageScore)} note={attempts(stats.attempts)} />
            {stats.strongest && <TopicStat label="Strongest topic" topic={stats.strongest} />}
            {stats.weakest && <TopicStat label="Weakest topic" topic={stats.weakest} />}
          </dl>
          {!stats.strongest && (
            <p className="mt-3 text-sm text-muted-foreground">
              Take quizzes in more topics to see your strongest and weakest one.
            </p>
          )}
        </>
      )}
    </ProfileSection>
  );
}

function Stat({ label, value, note }: { label: string; value: string; note: string }) {
  return (
    <div className="rounded-xl border border-border p-4">
      <dt className="text-sm text-muted-foreground">{label}</dt>
      <dd>
        <span className="mt-1 block font-mono text-2xl font-medium text-foreground">{value}</span>
        <span className="mt-1 block text-xs text-muted-foreground">{note}</span>
      </dd>
    </div>
  );
}

function TopicStat({ label, topic }: { label: string; topic: TopicScore }) {
  return (
    <div className="rounded-xl border border-border p-4">
      <dt className="text-sm text-muted-foreground">{label}</dt>
      <dd>
        <span className="mt-1 block text-lg font-semibold text-foreground">{topic.name}</span>
        <span className="mt-1 block text-xs text-muted-foreground">
          <span className="font-mono">{percent(topic.averageScore)}</span> average · {attempts(topic.attempts)}
        </span>
      </dd>
    </div>
  );
}
