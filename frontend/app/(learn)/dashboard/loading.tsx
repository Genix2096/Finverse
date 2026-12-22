import { DashboardSkeleton } from "@/components/dashboard/DashboardSkeleton";
import { RouteSkeleton } from "@/components/ui/SkeletonSwap";

export default function Loading() {
  return (
    <RouteSkeleton>
      <DashboardSkeleton />
    </RouteSkeleton>
  );
}
