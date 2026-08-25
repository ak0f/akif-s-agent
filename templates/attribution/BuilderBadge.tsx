import Image from "next/image";

type BuilderBadgeProps = {
  /** Background the badge sits on. "dark" uses the white logo, "light" uses the black logo. */
  background: "light" | "dark";
  className?: string;
};

/**
 * Optional "Made by <STUDIO_NAME>" footer credit — standards/attribution.md.
 * Copy logo-black.png / logo-white.png into this project's public/branding/ once at Init,
 * then drop this component into the site footer with the background variant that matches
 * the footer it sits on.
 *
 * Replace STUDIO_NAME and STUDIO_URL below before first use.
 */
const STUDIO_NAME = "<STUDIO_NAME>";
const STUDIO_URL = "<STUDIO_URL>";

export function BuilderBadge({ background, className = "" }: BuilderBadgeProps) {
  const logoSrc =
    background === "dark" ? "/branding/logo-white.png" : "/branding/logo-black.png";
  const textColor = background === "dark" ? "text-white/50" : "text-black/40";

  return (
    <a
      href={STUDIO_URL}
      target="_blank"
      rel="noopener noreferrer"
      aria-label={`Made by ${STUDIO_NAME}`}
      className={`inline-flex items-center gap-2 transition-opacity hover:opacity-70 ${textColor} ${className}`}
    >
      <span className="text-xs tracking-wide">Made by</span>
      <Image
        src={logoSrc}
        alt={STUDIO_NAME}
        width={140}
        height={64}
        className="h-5 w-auto object-contain"
      />
    </a>
  );
}
