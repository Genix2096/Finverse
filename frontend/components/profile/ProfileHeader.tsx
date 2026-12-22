"use client";

import { useState } from "react";
import { Flame, Lock, Pencil, TrendingUp, Zap } from "lucide-react";
import { Button, ButtonLink } from "@/components/ui/Button";
import { formatDate, formatNumber } from "@/lib/utils";
import type { EarnedBadge, Profile } from "@/types/profile";
import { AvatarPicker } from "./AvatarPicker";
import { UserAvatar } from "./UserAvatar";

interface ProfileHeaderProps {
  profile: Profile;
  pinnedBadges: EarnedBadge[];
  onSaved: (profile: Profile) => void;
}

export function ProfileHeader({ profile, pinnedBadges, onSaved }: ProfileHeaderProps) {
  const [picking, setPicking] = useState(false);
  const { xp, streak } = profile;

  return (
    <section aria-label="Overview" className="rounded-2xl border border-border bg-card p-5 sm:p-6">
      <div className="flex flex-col items-center gap-5 text-center sm:flex-row sm:text-left">
        <UserAvatar look={profile} size={120} />
        <div className="min-w-0 max-w-full flex-1">
          <h1 className="text-2xl font-semibold text-foreground [overflow-wrap:anywhere] sm:text-3xl">
            {profile.firstName} {profile.lastName}
          </h1>
          <p className="mt-1 text-sm text-muted-foreground">
            <span className="font-medium text-foreground">{profile.username}</span> · Joined {formatDate(profile.memberSince)}
          </p>
          {pinnedBadges.length > 0 && (
            <ul aria-label="Pinned badges" className="mt-3 flex flex-wrap justify-center gap-2 sm:justify-start">
              {pinnedBadges.map((badge) => (
                <li key={badge.id} className="flex items-center gap-1.5 rounded-lg bg-reward-tint px-2.5 py-1 text-sm font-medium text-reward-tint-foreground">
                  <span aria-hidden="true">{badge.icon}</span>
                  {badge.name}
                </li>
              ))}
            </ul>
          )}
          <div className="mt-4 flex flex-wrap justify-center gap-2 sm:justify-start">
            <Button variant="outline" size="sm" leftIcon={<Pencil size={14} />} onClick={() => setPicking(true)}>Change avatar</Button>
            <ButtonLink variant="outline" size="sm" href="#details-heading">Edit details</ButtonLink>
          </div>
        </div>
      </div>

      <dl className="mt-6 grid grid-cols-1 gap-3 sm:grid-cols-3">
        <div className="rounded-xl border border-border p-4">
          <dt className="flex items-center gap-2 text-sm text-muted-foreground"><TrendingUp size={16} aria-hidden="true" className="text-primary" />Level</dt>
          <dd>
            <span className="mt-1 block text-foreground">
              <span className="font-mono text-2xl font-medium">{xp.level}</span> <span className="text-sm">{xp.levelTitle}</span>
            </span>
            <span className="mt-2 block h-1.5 overflow-hidden rounded-full bg-secondary" aria-hidden="true">
              <span className="block h-full rounded-full bg-primary" style={{ width: `${xp.progressPercent}%` }} />
            </span>
          </dd>
        </div>
        <Stat icon={<Zap size={16} aria-hidden="true" className="text-reward" />} label="Total XP" value={formatNumber(xp.totalXp)}
          note={`${formatNumber(Math.max(0, xp.xpNeededForNextLevel - xp.xpProgressInLevel))} XP to level ${xp.level + 1}`} />
        <Stat icon={<Flame size={16} aria-hidden="true" className="text-reward" />} label="Current streak" value={formatNumber(streak.currentStreak)}
          unit={streak.currentStreak === 1 ? "day" : "days"} note={`Longest: ${formatNumber(streak.longestStreak)}`} />
      </dl>

      <p className="mt-4 flex items-start gap-2 text-sm text-muted-foreground">
        <Lock size={14} aria-hidden="true" className="mt-1 shrink-0" />
        Only you can see this page. In the community, others see your avatar, username and level.
      </p>

      <AvatarPicker profile={profile} open={picking} onClose={() => setPicking(false)} onSaved={onSaved} />
    </section>
  );
}

function Stat({ icon, label, value, unit, note }: { icon: React.ReactNode; label: string; value: string; unit?: string; note: string }) {
  return (
    <div className="rounded-xl border border-border p-4">
      <dt className="flex items-center gap-2 text-sm text-muted-foreground">{icon}{label}</dt>
      <dd>
        <span className="mt-1 block text-foreground"><span className="font-mono text-2xl font-medium">{value}</span>{unit && <span className="text-sm"> {unit}</span>}</span>
        <span className="mt-1 block text-xs text-muted-foreground">{note}</span>
      </dd>
    </div>
  );
}
