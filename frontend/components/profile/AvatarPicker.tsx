"use client";

import { useState } from "react";
import { Check, Lock } from "lucide-react";
import { Button } from "@/components/ui/Button";
import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle } from "@/components/ui/Dialog";
import { ApiError } from "@/lib/api";
import { updateAvatar } from "@/lib/profile-api";
import type { AvatarBackground, AvatarFrame, AvatarLook, Profile } from "@/types/profile";
import { OptionGrid } from "./OptionGrid";
import { AVATAR_BACKGROUNDS, AVATAR_NAMES, UserAvatar } from "./UserAvatar";

interface AvatarPickerProps {
  profile: Profile;
  open: boolean;
  onClose: () => void;
  onSaved: (profile: Profile) => void;
}

export function AvatarPicker({ open, ...props }: AvatarPickerProps) {
  return (
    <Dialog open={open} onOpenChange={props.onClose}>
      {/* Mounted when it opens, so it always starts from the saved avatar */}
      <PickerForm {...props} />
    </Dialog>
  );
}

/** The tick on the chosen option, so it doesn't rely on colour alone */
function ChosenMark() {
  return (
    <span className="absolute right-1 top-1 flex h-5 w-5 items-center justify-center rounded-full bg-primary text-primary-foreground">
      <Check size={13} strokeWidth={3} />
    </span>
  );
}

function PickerForm({ profile, onClose, onSaved }: Omit<AvatarPickerProps, "open">) {
  const [look, setLook] = useState<AvatarLook>({
    avatarId: profile.avatarId,
    avatarBg: profile.avatarBg,
    selectedFrame: profile.selectedFrame,
  });
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const change = (part: Partial<AvatarLook>) => setLook((now) => ({ ...now, ...part }));

  async function save() {
    setSaving(true);
    setError(null);
    try {
      onSaved(await updateAvatar(look));
      onClose();
    } catch (err) {
      setError(err instanceof ApiError ? err.message : "Your avatar wasn't saved. Please try again.");
      setSaving(false);
    }
  }

  return (
    <DialogContent aria-labelledby="avatar-title" className="pb-0">
      <DialogHeader>
        <DialogTitle id="avatar-title">Change your avatar</DialogTitle>
        <DialogDescription>Others see it next to your username in the community.</DialogDescription>
      </DialogHeader>

      <div className="space-y-6">
        <section>
          <h3 id="avatar-picture" className="mb-2 text-sm font-semibold text-foreground">Picture</h3>
          <OptionGrid
            labelledBy="avatar-picture"
            value={look.avatarId}
            onChange={(avatarId) => change({ avatarId })}
            className="grid grid-cols-[repeat(auto-fill,minmax(4.25rem,1fr))] gap-2 sm:grid-cols-5"
            optionClassName="flex justify-center p-2"
            options={AVATAR_NAMES.map((label, i) => ({
              value: i + 1,
              label,
              content: (
                <>
                  <UserAvatar look={{ avatarId: i + 1, avatarBg: look.avatarBg }} size={56} />
                  {look.avatarId === i + 1 && <ChosenMark />}
                </>
              ),
            }))}
          />
        </section>

        <section>
          <h3 id="avatar-background" className="mb-2 text-sm font-semibold text-foreground">Background</h3>
          <OptionGrid
            labelledBy="avatar-background"
            value={look.avatarBg}
            onChange={(avatarBg) => change({ avatarBg })}
            className="grid grid-cols-4 gap-2 sm:grid-cols-8"
            optionClassName="flex justify-center p-1.5"
            options={(Object.keys(AVATAR_BACKGROUNDS) as AvatarBackground[]).map((key) => ({
              value: key,
              label: AVATAR_BACKGROUNDS[key].name,
              content: (
                <>
                  <span className={`block h-9 w-9 rounded-full border border-border-strong ${AVATAR_BACKGROUNDS[key].className}`} />
                  {look.avatarBg === key && <ChosenMark />}
                </>
              ),
            }))}
          />
        </section>

        <section>
          <h3 id="avatar-frame" className="text-sm font-semibold text-foreground">Frame</h3>
          <p className="mb-2 text-sm text-muted-foreground">Earn frames by learning. Once unlocked, a frame is yours to keep.</p>
          <OptionGrid<AvatarFrame | null>
            labelledBy="avatar-frame"
            value={look.selectedFrame}
            onChange={(selectedFrame) => change({ selectedFrame })}
            className="grid grid-cols-2 gap-2 sm:grid-cols-3"
            optionClassName="flex flex-col items-center gap-1.5 px-2 py-3 text-center"
            options={[
              { value: null, label: "No frame", content: <FrameTile look={{ ...look, selectedFrame: null }} chosen={!look.selectedFrame} name="No frame" /> },
              ...profile.frames.map((frame) => ({
                value: frame.key,
                label: frame.unlocked ? frame.name : `${frame.name}, locked. ${frame.requirement} to unlock it`,
                locked: !frame.unlocked,
                content: (
                  <FrameTile
                    look={{ ...look, selectedFrame: frame.key }}
                    chosen={look.selectedFrame === frame.key}
                    name={frame.name}
                    requirement={frame.unlocked ? undefined : frame.requirement}
                  />
                ),
              })),
            ]}
          />
        </section>
      </div>

      {/* Stays in view, so the result is always visible while choosing */}
      <div className="sticky bottom-0 -mx-6 mt-6 rounded-b-2xl border-t border-border bg-card px-6 py-4">
        {error && <p role="alert" className="mb-3 text-sm text-destructive">{error}</p>}
        <div className="flex flex-wrap items-center gap-3">
          <UserAvatar look={look} size={56} />
          <p className="hidden min-w-0 flex-1 truncate text-sm font-medium text-foreground sm:block">{profile.username}</p>
          <div className="ml-auto flex gap-2">
            <Button variant="secondary" onClick={onClose} disabled={saving}>Cancel</Button>
            <Button onClick={save} isLoading={saving}>Save</Button>
          </div>
        </div>
      </div>
    </DialogContent>
  );
}

function FrameTile({ look, chosen, name, requirement }: { look: AvatarLook; chosen: boolean; name: string; requirement?: string }) {
  return (
    <>
      <UserAvatar look={look} size={68} className={requirement && "opacity-50 grayscale"} />
      <span className="flex items-center gap-1 text-sm font-medium text-foreground">
        {requirement && <Lock size={12} />}
        {name}
      </span>
      {requirement && <span className="text-xs text-muted-foreground">{requirement}</span>}
      {chosen && <ChosenMark />}
    </>
  );
}
