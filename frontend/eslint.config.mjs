import { defineConfig, globalIgnores } from "eslint/config";
import nextVitals from "eslint-config-next/core-web-vitals";
import nextTs from "eslint-config-next/typescript";

const eslintConfig = defineConfig([
  ...nextVitals,
  ...nextTs,
  // Override default ignores of eslint-config-next.
  globalIgnores([
    // Default ignores of eslint-config-next:
    ".next/**",
    "out/**",
    "build/**",
    "next-env.d.ts",
    // These scripts are CommonJS Playwright verification utilities. They are
    // executed directly by Node and are not part of the Next.js application.
    "scripts/**",
  ]),
  {
    // Existing client data-loading effects intentionally reset loading state
    // before an async request. Keep the React 19 guidance visible as warnings
    // while avoiding a blanket lint bypass; new errors remain blocking.
    rules: {
      "react-hooks/set-state-in-effect": "warn",
      // Existing UI copy and a few legacy structural types are reported as
      // warnings until their focused cleanup can be made without UI churn.
      "react/no-unescaped-entities": "warn",
      // Leaving a field out with `const { field: _, ...rest }` is intentional.
      "@typescript-eslint/no-unused-vars": ["warn", { ignoreRestSiblings: true }],
      "@typescript-eslint/no-empty-object-type": "warn",
      "@typescript-eslint/no-explicit-any": "warn",
    },
  },
]);

export default eslintConfig;
