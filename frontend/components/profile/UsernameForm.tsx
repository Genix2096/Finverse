"use client";

import { useEffect, useState, type FormEvent } from "react";
import { Check, Loader2, X } from "lucide-react";
import { Button } from "@/components/ui/Button";
import { Input } from "@/components/ui/Input";
import { ApiError } from "@/lib/api";
import { changeUsername, checkUsername } from "@/lib/profile-api";
import { USERNAME_MAX, usernameProblem } from "@/lib/profile-rules";
import { formatDate } from "@/lib/utils";
import type { Profile } from "@/types/profile";
import { ProfileSection } from "./ProfileSection";

/** Wait for a pause in the typing before asking the backend */
export const CHECK_AFTER_MS = 400;

/** The backend's answer, and which name it is about: an answer to an earlier name is ignored */
interface Answer {
  username: string;
  ok: boolean;
  message: string;
}

export function UsernameForm({ profile, onSaved }: { profile: Profile; onSaved: (profile: Profile) => void }) {
  const [username, setUsername] = useState(profile.username);
  const [answer, setAnswer] = useState<Answer | null>(null);
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(false);

  const waitUntil = profile.usernameChangeAllowedAt;
  const changed = username !== profile.username;
  const problem = changed ? usernameProblem(username) : null;
  const needsCheck = changed && !problem;
  const current = needsCheck && answer?.username === username ? answer : null;
  const checking = needsCheck && !current;

  useEffect(() => {
    if (!needsCheck) return;
    let stale = false;
    const timer = setTimeout(async () => {
      let result: Answer;
      try {
        const { status, message } = await checkUsername(username);
        result = { username, ok: status === "AVAILABLE", message };
      } catch {
        // Saving still checks it, so don't stand in the way
        result = { username, ok: true, message: "We couldn't check this name. You can still try to save it." };
      }
      if (!stale) setAnswer(result);
    }, CHECK_AFTER_MS);
    return () => {
      stale = true;
      clearTimeout(timer);
    };
  }, [username, needsCheck]);

  async function save(e: FormEvent) {
    e.preventDefault();
    if (!current?.ok || saving) return;
    setSaving(true);
    try {
      onSaved(await changeUsername(username));
      setSaved(true);
    } catch (err) {
      // Someone else may have taken it since the check
      const message = err instanceof ApiError ? err.message : "Your username wasn't saved. Please try again.";
      setAnswer({ username, ok: false, message });
    } finally {
      setSaving(false);
    }
  }

  const error = problem ?? (current && !current.ok ? current.message : undefined);
  const hint = checking ? "Checking…" : current?.message ?? (saved ? "Your new username is saved." : undefined);

  return (
    <ProfileSection id="username-heading" title="Username" description="The only name others see, next to your avatar in the community.">
      <form onSubmit={save} noValidate className="space-y-4">
        <Input
          id="username"
          label="Username"
          value={username}
          onChange={(e) => {
            setUsername(e.target.value.toLowerCase());
            setSaved(false);
          }}
          maxLength={USERNAME_MAX}
          disabled={waitUntil !== null}
          autoComplete="off"
          autoCapitalize="none"
          spellCheck={false}
          error={error}
          helperText={hint}
          rightIcon={
            checking ? <Loader2 size={16} className="animate-spin" />
              : error ? <X size={16} className="text-destructive" />
              : current && <Check size={16} className="text-positive" />
          }
        />
        <p role="status" className="sr-only">{error ?? hint}</p>
        {waitUntil ? (
          <p className="text-sm text-muted-foreground">
            You can change it again on <strong className="font-medium text-foreground">{formatDate(waitUntil)}</strong>.
          </p>
        ) : (
          <>
            <p className="text-sm text-muted-foreground">
              3 to 20 lowercase letters, numbers or underscores. After a change, you have to wait 30 days before the next one.
            </p>
            <Button type="submit" disabled={!current?.ok} isLoading={saving}>Change username</Button>
          </>
        )}
      </form>
    </ProfileSection>
  );
}
