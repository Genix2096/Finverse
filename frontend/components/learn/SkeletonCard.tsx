"use client";

import React from "react";

export function CategoryCardSkeleton() {
  return (
    <div className="p-6 rounded-xl border border-border bg-card flex flex-col gap-3 animate-pulse">
      <div className="w-11 h-11 rounded-lg bg-secondary" />
      <div className="w-2/3 h-5 bg-secondary rounded" />
      <div className="w-full h-3.5 bg-secondary/70 rounded" />
      <div className="w-4/5 h-3.5 bg-secondary/70 rounded" />
      <div className="w-20 h-6 bg-secondary rounded-full" />
    </div>
  );
}

export function LessonCardSkeleton() {
  return (
    <div className="p-5 rounded-xl border border-border bg-card flex gap-4 items-start animate-pulse">
      <div className="w-14 h-14 rounded-lg bg-secondary shrink-0" />
      <div className="flex-1 flex flex-col gap-2">
        <div className="w-3/5 h-4 bg-secondary rounded" />
        <div className="w-full h-3 bg-secondary/70 rounded" />
        <div className="w-4/5 h-3 bg-secondary/70 rounded" />
        <div className="flex gap-2 mt-1">
          <div className="w-16 h-5 bg-secondary rounded-full" />
          <div className="w-14 h-5 bg-secondary rounded-full" />
        </div>
      </div>
    </div>
  );
}
