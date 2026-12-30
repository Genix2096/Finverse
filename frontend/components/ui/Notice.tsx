interface NoticeProps {
  title: string;
  children: React.ReactNode;
  /** The way on, such as a button to sign in or to try again */
  action: React.ReactNode;
}

/** Stands in for content that can't be shown, or that isn't there yet. */
export function Notice({ title, children, action }: NoticeProps) {
  return (
    <div className="mx-auto max-w-md rounded-2xl border border-border bg-card p-8 text-center">
      <h2 className="text-xl font-semibold text-foreground">{title}</h2>
      <p className="mt-2 text-muted-foreground">{children}</p>
      <div className="mt-6 flex justify-center">{action}</div>
    </div>
  );
}
