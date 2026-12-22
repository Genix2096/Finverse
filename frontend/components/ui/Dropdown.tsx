"use client";

import * as React from "react";
import Link from "next/link";
import { useFocusTrap } from "@/lib/useFocusTrap";
import { cn } from "@/lib/utils";

interface DropdownContextValue {
  open: boolean;
  setOpen: React.Dispatch<React.SetStateAction<boolean>>;
}

const DropdownContext = React.createContext<DropdownContextValue | undefined>(undefined);

function useDropdown() {
  const ctx = React.useContext(DropdownContext);
  if (!ctx) throw new Error("Dropdown parts must be used within Dropdown");
  return ctx;
}

export interface DropdownProps {
  children: React.ReactNode;
}

export function Dropdown({ children }: DropdownProps) {
  const [open, setOpen] = React.useState(false);
  const containerRef = React.useRef<HTMLDivElement>(null);

  React.useEffect(() => {
    if (!open) return;
    function handleClickOutside(event: MouseEvent) {
      if (!containerRef.current?.contains(event.target as Node)) setOpen(false);
    }
    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, [open]);

  return (
    <DropdownContext.Provider value={{ open, setOpen }}>
      <div ref={containerRef} className="relative inline-block text-left">
        {children}
      </div>
    </DropdownContext.Provider>
  );
}

export interface DropdownTriggerProps {
  children: React.ReactElement<React.ButtonHTMLAttributes<HTMLButtonElement>>;
}

export function DropdownTrigger({ children }: DropdownTriggerProps) {
  const { open, setOpen } = useDropdown();

  return React.cloneElement(children, {
    "aria-haspopup": "menu",
    "aria-expanded": open,
    onClick: (e: React.MouseEvent<HTMLButtonElement>) => {
      children.props.onClick?.(e);
      setOpen((prev) => !prev);
    },
  });
}

export interface DropdownMenuProps extends React.HTMLAttributes<HTMLDivElement> {
  align?: "left" | "right";
  /** Shown above the items, and not one of them */
  header?: React.ReactNode;
}

export function DropdownMenu({ align = "right", header, className, children, ...props }: DropdownMenuProps) {
  const { open, setOpen } = useDropdown();
  const menuRef = React.useRef<HTMLDivElement>(null);
  useFocusTrap(menuRef, open, () => setOpen(false), { arrowKeys: true });

  if (!open) return null;

  return (
    <div
      className={cn(
        "absolute z-50 mt-2 min-w-[180px] rounded-xl border border-border bg-popover p-1.5 text-popover-foreground shadow-popover animate-in fade-in-0 zoom-in-95",
        align === "right" ? "right-0" : "left-0",
        className
      )}
    >
      {header}
      <div ref={menuRef} role="menu" tabIndex={-1} {...props}>
        {children}
      </div>
    </div>
  );
}

export interface DropdownItemProps {
  icon?: React.ReactNode;
  destructive?: boolean;
  /** Makes the item a link */
  href?: string;
  onClick?: () => void;
  className?: string;
  children: React.ReactNode;
}

export function DropdownItem({ icon, destructive = false, href, onClick, className, children }: DropdownItemProps) {
  const { setOpen } = useDropdown();
  const itemProps = {
    role: "menuitem",
    onClick: () => {
      onClick?.();
      setOpen(false);
    },
    className: cn(
      "flex w-full cursor-pointer items-center gap-2.5 rounded-lg px-2.5 py-1.5 text-left text-xs font-medium transition-colors",
      destructive ? "text-destructive hover:bg-destructive/10" : "text-foreground hover:bg-secondary",
      className
    ),
  };
  const content = (
    <>
      {icon && <span className="shrink-0 text-muted-foreground" aria-hidden="true">{icon}</span>}
      <span className="flex-1 truncate">{children}</span>
    </>
  );

  return href ? (
    <Link href={href} {...itemProps}>{content}</Link>
  ) : (
    <button type="button" {...itemProps}>{content}</button>
  );
}

export function DropdownSeparator({ className }: React.HTMLAttributes<HTMLDivElement>) {
  return <div className={cn("my-1 h-px bg-border", className)} role="separator" />;
}
