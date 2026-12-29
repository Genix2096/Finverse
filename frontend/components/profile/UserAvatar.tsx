import Image from "next/image";
import { User } from "lucide-react";
import { cn } from "@/lib/utils";
import type { AvatarBackground, AvatarLook } from "@/types/profile";
import { AvatarFrameArt } from "./AvatarFrameArt";

/** The colours an avatar can stand on: theme colours only, so they suit both themes */
export const AVATAR_BACKGROUNDS: Record<AvatarBackground, { name: string; className: string }> = {
  GREEN: { name: "Green", className: "bg-primary" },
  MINT: { name: "Mint", className: "bg-primary-tint" },
  TEAL: { name: "Teal", className: "bg-sidebar-accent" },
  FOREST: { name: "Deep teal", className: "bg-sidebar" },
  BLUE: { name: "Blue", className: "bg-info" },
  PEACH: { name: "Peach", className: "bg-reward-tint" },
  MIST: { name: "Mist", className: "bg-secondary" },
  SAGE: { name: "Sage", className: "bg-border-strong" },
};

/** What each picture shows, in order: public/avatars/1.svg to 10.svg */
export const AVATAR_NAMES = [
  "Person with long wavy hair",
  "Person with an afro and glasses",
  "Person with a headscarf",
  "Person with a turban and a beard",
  "Owl",
  "Cat",
  "Piggy bank",
  "Hills and sun",
  "Flower",
  "Rising steps",
];

interface UserAvatarProps {
  /** Without an avatar id it shows a neutral icon: deleted accounts, or a user this browser remembered from before avatars */
  look: Partial<Omit<AvatarLook, "avatarId">> & { avatarId?: number | null } | null | undefined;
  /** Width and height in pixels, including the frame */
  size: number;
  className?: string;
}

/** A user's picture, background and frame. Decorative: always show their name next to it */
export function UserAvatar({ look, size, className }: UserAvatarProps) {
  const { avatarId, avatarBg, selectedFrame } = look ?? {};
  const background = (avatarBg && AVATAR_BACKGROUNDS[avatarBg]) ?? AVATAR_BACKGROUNDS.MIST;

  return (
    <span aria-hidden="true" className={cn("relative block shrink-0", className)} style={{ width: size, height: size }}>
      <span
        className={cn(
          "absolute flex items-center justify-center overflow-hidden rounded-full border border-border",
          background.className,
          selectedFrame ? "inset-[13.4%]" : "inset-0"
        )}
      >
        {avatarId ? (
          <Image src={`/avatars/${avatarId}.svg`} alt="" width={size} height={size} draggable={false} className="h-full w-full" />
        ) : (
          <User size={size * 0.55} className="text-muted-foreground" />
        )}
      </span>
      {selectedFrame && <AvatarFrameArt frame={selectedFrame} />}
    </span>
  );
}
