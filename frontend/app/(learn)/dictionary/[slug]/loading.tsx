import { DictionaryDetailSkeleton } from "@/components/dictionary/DictionarySkeletons";
import { RouteSkeleton } from "@/components/ui/SkeletonSwap";

export default function Loading() {
  return (
    <RouteSkeleton>
      <DictionaryDetailSkeleton />
    </RouteSkeleton>
  );
}
