# GitHub governance checklist

The repository owner should configure these settings in GitHub after reviewing the governance PR:

- Require pull requests before merging into `main`.
- Require the backend and frontend CI checks shown in workflow job names.
- Disable force pushes and branch deletion for `main`.
- Require conversation resolution.
- Keep administrator bypass disabled where it will not prevent the sole owner from reviewing and merging their own PR.
- Do not require an additional independent approval while the repository has one primary maintainer.
- Enable secret scanning and push protection if available for the repository plan.
- Enable Dependabot alerts and security updates.
- Add labels matching the issue templates (`bug`, `enhancement`).

No repository administration API was available in this environment, so these settings remain a manual owner action. The workflow files are designed to provide suitable required status checks once enabled.
