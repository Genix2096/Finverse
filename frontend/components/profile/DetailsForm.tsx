"use client";

import { useState, type FormEvent } from "react";
import { Button } from "@/components/ui/Button";
import { Input } from "@/components/ui/Input";
import { ApiError } from "@/lib/api";
import { updateDetails } from "@/lib/profile-api";
import { dateOfBirthProblem, EARLIEST_DATE_OF_BIRTH, latestDateOfBirth } from "@/lib/profile-rules";
import type { Profile } from "@/types/profile";
import { ProfileSection } from "./ProfileSection";

const NAME_MAX = 100;

interface Errors {
  firstName?: string;
  lastName?: string;
  dateOfBirth?: string;
  form?: string;
}

export function DetailsForm({ profile, onSaved }: { profile: Profile; onSaved: (profile: Profile) => void }) {
  const [form, setForm] = useState({
    firstName: profile.firstName,
    lastName: profile.lastName,
    dateOfBirth: profile.dateOfBirth ?? "",
  });
  const [errors, setErrors] = useState<Errors>({});
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(false);

  const field = (name: keyof typeof form) => ({
    id: `details-${name}`,
    name,
    value: form[name],
    error: errors[name],
    onChange: (e: { target: { value: string } }) => {
      setForm((now) => ({ ...now, [name]: e.target.value }));
      setErrors((now) => ({ ...now, [name]: undefined, form: undefined }));
      setSaved(false);
    },
  });

  async function save(e: FormEvent<HTMLFormElement>) {
    e.preventDefault();
    if (saving) return;
    const fields = e.currentTarget.elements;
    // A half-typed date reads as empty, and saving that would delete the stored one
    const halfTyped = (fields.namedItem("dateOfBirth") as HTMLInputElement).validity?.badInput;
    const found: Errors = {
      firstName: form.firstName.trim() ? undefined : "First name is required",
      lastName: form.lastName.trim() ? undefined : "Last name is required",
      dateOfBirth: halfTyped ? "Enter the full date, or clear it." : dateOfBirthProblem(form.dateOfBirth) ?? undefined,
    };
    setErrors(found);
    const firstWrong = (Object.keys(found) as (keyof Errors)[]).find((name) => found[name]);
    if (firstWrong) {
      (fields.namedItem(firstWrong) as HTMLInputElement).focus();
      return;
    }

    setSaving(true);
    try {
      const result = await updateDetails({ ...form, dateOfBirth: form.dateOfBirth || null });
      setForm({ firstName: result.firstName, lastName: result.lastName, dateOfBirth: result.dateOfBirth ?? "" });
      setSaved(true);
      onSaved(result);
    } catch (err) {
      setErrors({ form: err instanceof ApiError ? err.message : "Your details weren't saved. Please try again." });
    } finally {
      setSaving(false);
    }
  }

  return (
    <ProfileSection id="details-heading" title="Personal details" description="Only you can see these.">
      <form onSubmit={save} noValidate className="space-y-4">
        <Input {...field("firstName")} label="First name" maxLength={NAME_MAX} autoComplete="given-name" required />
        <Input {...field("lastName")} label="Last name" maxLength={NAME_MAX} autoComplete="family-name" required />
        <Input
          {...field("dateOfBirth")}
          type="date"
          label="Date of birth (optional)"
          min={EARLIEST_DATE_OF_BIRTH}
          max={latestDateOfBirth(new Date())}
          autoComplete="bday"
          helperText="Never shown to anyone else. Clear it to remove it."
        />
        {errors.form && <p role="alert" className="text-sm text-destructive">{errors.form}</p>}
        <div className="flex items-center gap-3">
          <Button type="submit" isLoading={saving}>Save details</Button>
          <p role="status" className="text-sm text-positive">{saved && "Saved"}</p>
        </div>
      </form>
    </ProfileSection>
  );
}
