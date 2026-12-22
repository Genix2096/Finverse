import Link from "next/link";
import { Award } from "lucide-react";
import { formatDate } from "@/lib/utils";
import type { Certificate } from "@/types/profile";
import { NothingYet, ProfileSection } from "./ProfileSection";

/** On screen only: nothing to download or share */
export function Certificates({ certificates, fullName }: { certificates: Certificate[]; fullName: string }) {
  return (
    <ProfileSection id="certificates-heading" title="Certificates">
      {certificates.length === 0 ? (
        <NothingYet>
          Finish every lesson of a learning path and its certificate appears here.{" "}
          <Link href="/roadmap" className="font-medium text-primary underline">Go to your roadmap</Link>
        </NothingYet>
      ) : (
        <ul className="grid grid-cols-1 gap-4 md:grid-cols-2">
          {certificates.map((certificate) => (
            <li key={certificate.pathSlug} className="rounded-xl border-2 border-primary p-1">
              <div className="flex h-full flex-col items-center rounded-lg border border-border px-4 py-6 text-center">
                <Award size={28} aria-hidden="true" className="text-reward" />
                <p className="mt-3 text-xs text-muted-foreground">This certifies that</p>
                <p className="mt-1 max-w-full font-heading text-xl font-semibold text-foreground [overflow-wrap:anywhere]">{fullName}</p>
                <p className="mt-2 text-xs text-muted-foreground">completed the learning path</p>
                <h3 className="mt-1 text-base font-semibold text-primary">{certificate.pathTitle}</h3>
                <p className="mt-auto pt-4 text-xs text-muted-foreground">
                  <time dateTime={certificate.completedAt}>{formatDate(certificate.completedAt)}</time> · FinVerse
                </p>
              </div>
            </li>
          ))}
        </ul>
      )}
    </ProfileSection>
  );
}
