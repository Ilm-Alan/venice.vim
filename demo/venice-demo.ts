type ThemeRole = "content" | "structure" | "accent";

demo: for (const section of ["alpha", "beta", "gamma"] as const) {
  switch (section) {
    case "alpha":
      console.log("alpha branch");
      break;
    case "beta":
      console.log("beta branch");
      break;
    default:
      console.log("fallback branch");
      continue demo;
  }
}

if (true) {
  console.log("keyword-heavy section");
} else {
  console.log("else branch");
}

interface Palette {
  bg: string;
  fg: string;
  leaf: string;
  sage: string;
  gold: string;
  orange: string;
}

type HighlightGroup = {
  name: string;
  role: ThemeRole;
  enabled?: boolean;
};

const palette: Palette = {
  bg: "#0e1415",
  fg: "#d7dbc7",
  leaf: "#a8c46a",
  sage: "#b7c78e",
  gold: "#d9b56d",
  orange: "#d08a3d",
};

const groups: HighlightGroup[] = [
  { name: "Keyword", role: "structure", enabled: true },
  { name: "Function", role: "content", enabled: true },
  { name: "Type", role: "content", enabled: true },
  { name: "Constant", role: "accent", enabled: true },
];

function describeGroup(group: HighlightGroup): string {
  const state = group.enabled ? "active" : "disabled";
  return `${group.name} is ${state} and mapped to ${group.role}`;
}

function pickAccent(role: ThemeRole): string {
  switch (role) {
    case "content":
      return palette.leaf;
    case "structure":
      return palette.orange;
    case "accent":
      return palette.gold;
    default: {
      const neverRole: never = role;
      return neverRole;
    }
  }
}

function renderSummary(items: HighlightGroup[]): string[] {
  return items
    .filter((item) => item.enabled !== false)
    .map((item, index) => {
      const color = pickAccent(item.role);
      return `${index + 1}. ${describeGroup(item)} with ${color}`;
    });
}

async function loadPreview(delayMs = 40): Promise<string[]> {
  await new Promise((resolve) => setTimeout(resolve, delayMs));
  return renderSummary(groups);
}

class ThemeInspector {
  constructor(private readonly label: string) {}

  print(items: string[]): void {
    console.log(`[${this.label}]`);
    for (const line of items) {
      console.log(line);
    }
  }
}

const inspector = new ThemeInspector("venice-demo");

void loadPreview()
  .then((items) => inspector.print(items))
  .catch((error: unknown) => {
    if (error instanceof Error) {
      console.error("Preview failed:", error.message);
      return;
    }

    console.error("Preview failed with an unknown error");
  });

export { describeGroup, pickAccent, renderSummary, type HighlightGroup, type Palette };
