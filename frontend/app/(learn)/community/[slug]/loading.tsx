import { CommunityPostDetailSkeleton } from "@/components/community/CommunitySkeleton";
import { RouteSkeleton } from "@/components/ui/SkeletonSwap";

export default function Loading() {
  return (
    <RouteSkeleton>
      <CommunityPostDetailSkeleton />
    </RouteSkeleton>
  );
}
