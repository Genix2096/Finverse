import { DictionarySkeleton } from "@/components/ui/PageSkeletons";
import { RouteSkeleton } from "@/components/ui/SkeletonSwap";

export default function Loading() {
  return (
    <RouteSkeleton>
      <DictionarySkeleton />
    </RouteSkeleton>
  );
}
