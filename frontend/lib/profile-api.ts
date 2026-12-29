import { api } from "@/lib/api";
import type {
  AvatarLook,
  EarnedBadge,
  Profile,
  ProfileDetails,
  ProfileProgress,
  UsernameAvailability,
} from "@/types/profile";

// Everything here is about the signed-in user. There is no way to ask for someone else's profile.

export async function getProfile(): Promise<Profile> {
  return (await api.get<Profile>("/users/me/profile")).data;
}

export async function getProfileProgress(): Promise<ProfileProgress> {
  return (await api.get<ProfileProgress>("/users/me/profile/progress")).data;
}

export async function updateDetails(details: ProfileDetails): Promise<Profile> {
  return (await api.put<Profile>("/users/me/profile", details)).data;
}

export async function checkUsername(username: string): Promise<UsernameAvailability> {
  const query = new URLSearchParams({ username });
  return (await api.get<UsernameAvailability>(`/users/me/username-availability?${query}`)).data;
}

export async function changeUsername(username: string): Promise<Profile> {
  return (await api.put<Profile>("/users/me/username", { username })).data;
}

export async function updateAvatar(look: AvatarLook): Promise<Profile> {
  return (await api.put<Profile>("/users/me/avatar", look)).data;
}

/** Replaces the pinned badges, in this order */
export async function pinBadges(badgeIds: string[]): Promise<EarnedBadge[]> {
  return (await api.put<EarnedBadge[]>("/users/me/pinned-badges", { badgeIds })).data;
}
