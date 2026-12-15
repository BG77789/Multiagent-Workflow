# Research and evidence policy

This workflow expects agents to retrieve current evidence when facts are version-sensitive or materially affect engineering decisions.

## When to research

Research is required for current API behavior, model/provider availability, pricing, SDK/toolchain compatibility, deprecations, security advisories, platform policy, package/licence terms, maintained implementation patterns, and claims about performance or reliability.

## Source priority

1. Official product/framework/platform documentation and API references.
2. Standards bodies and protocol specifications.
3. Release notes, migration guides and security advisories.
4. Maintained source repositories, tests and implementation code.
5. Peer-reviewed papers and benchmark methodology for research claims.
6. Reputable technical analysis when primary sources do not answer the question.

Blogs, videos, forums and social posts can reveal practical issues but should not be the sole authority for consequential claims.

## Repository inspection checklist

For a candidate GitHub repository inspect:
- Exact source files implementing the relevant behavior.
- Architecture and dependency direction.
- Tests and CI evidence.
- Release and commit recency.
- Open issues and known limitations.
- Dependency health and security advisories.
- Licence and compatibility with intended reuse.
- Whether the project solves the same problem or only resembles it visually.

Do not recommend copying code until its licence is understood. Link to exact source files or symbols when possible.

## Evidence format

For each consequential claim provide:
- Claim.
- Source URL and title.
- Source publication/update date or release version.
- Exact version/platform the source applies to.
- What the source proves—and what it does not prove.
- Confidence and unresolved uncertainty.

Separate sourced fact, inference, opinion, estimate and experimental result. Do not invent benchmark numbers, current prices, API features, licence terms or repository behavior.

## Applying evidence

Research should lead to a project-specific decision. Explain why the finding matters to this project's stack, target device, users, budget, performance and security constraints. Avoid dumping dozens of links without synthesis.
