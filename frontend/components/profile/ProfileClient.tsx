"use client";

import { useEffect, useState } from "react";
import { Button } from "@/components/ui/Button";
import { ProfileSkeleton } from "@/components/ui/PageSkeletons";
import { SkeletonSwap } from "@/components/ui/SkeletonSwap";
import { useAuth } from "@/context/AuthContext";
import { getProfile, getProfileProgress } from "@/lib/profile-api";
import type { EarnedBadge, Profile, ProfileProgress } from "@/types/profile";
import { ActivityCalendar } from "./ActivityCalendar";
import { BadgeShelf } from "./BadgeShelf";
import { Certificates } from "./Certificates";
import { DetailsForm } from "./DetailsForm";
import { ProfileHeader } from "./ProfileHeader";
import { QuizStatsCard } from "./QuizStatsCard";
import { UsernameForm } from "./UsernameForm";

export function ProfileClient() {
  const { refresh } = useAuth();
  const [profile, setProfile] = useState<Profile | null>(null);
  const [progress, setProgress] = useState<ProfileProgress | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    Promise.all([getProfile(), getProfileProgress()])
      .then(([loadedProfile, loadedProgress]) => {
        setProfile(loadedProfile);
        setProgress(loadedProgress);
      })
      .catch(() => {
        // The page below says that it didn't load
      })
      .finally(() => setLoading(false));
  }, []);

  function onSaved(saved: Profile) {
    setProfile(saved);
    void refresh(); // the header and the sidebar show the name and avatar too
  }

  return (
    <SkeletonSwap loading={loading} skeleton={<ProfileSkeleton />}>
      {() =>
        profile && progress ? (
          <Content
            profile={profile}
            progress={progress}
            onSaved={onSaved}
            onBadgesChange={(badges) => setProgress({ ...progress, badges })}
          />
        ) : (
          <div className="mx-auto mt-16 max-w-md rounded-2xl border border-border bg-card p-8 text-center">
            <h1 className="text-xl font-semibold text-foreground">Your profile didn&apos;t load</h1>
            <p className="mt-2 text-muted-foreground">Please try again in a moment.</p>
            <Button onClick={() => window.location.reload()} className="mt-6">Try again</Button>
          </div>
        )
      }
    </SkeletonSwap>
  );
}

interface ContentProps {
  profile: Profile;
  progress: ProfileProgress;
  onSaved: (profile: Profile) => void;
  onBadgesChange: (badges: EarnedBadge[]) => void;
}

function Content({ profile, progress, onSaved, onBadgesChange }: ContentProps) {
  return (
    <div className="space-y-6">
      <ProfileHeader
        profile={profile}
        pinnedBadges={progress.badges.filter((b) => b.pinnedPosition !== null)}
        onSaved={onSaved}
      />
      <ActivityCalendar activity={progress.activity} />
      <div className="grid grid-cols-1 items-start gap-6 xl:grid-cols-[minmax(0,1fr)_340px]">
        <div className="min-w-0 space-y-6">
          <BadgeShelf badges={progress.badges} onChange={onBadgesChange} />
          <Certificates certificates={progress.certificates} fullName={`${profile.firstName} ${profile.lastName}`} />
          <QuizStatsCard stats={progress.quizStats} />
        </div>
        <div className="min-w-0 space-y-6">
          <DetailsForm profile={profile} onSaved={onSaved} />
          <UsernameForm profile={profile} onSaved={onSaved} />
        </div>
      </div>
    </div>
  );
}
