# Contoso Health Partners

The hub for a teaching project, blogged as it happens: three legacy apps with hand-rolled auth,
consolidated onto a compliant identity platform on Azure. Contoso Health Partners is fictional. This
project is not affiliated with or endorsed by Microsoft. Start with the roadmap,
[`ms-security-docs/PLAN.md`](ms-security-docs/PLAN.md).

Clone everything, submodules included:

```
git clone --recurse-submodules https://github.com/pjfitzgibbons/ms-security.git
```

| Folder | Repo | Act |
|---|---|---|
| `ms-security-docs` | `ms-security-docs` | 0 |
| `contoso-base-infra` | `contoso-base-infra` | 1 |
| `patient-directory` | `contoso-patient-directory` | 1 |
| `referral-intake` | `contoso-referral-intake` | 2 |
| `caretasks` | `contoso-caretasks` | 2 |

Submodule folders appear as each repo is added. The umbrella pins each one at a commit; a tag per
Act records the state of all of them at that Act.

## Repo configuration

Every repo above, this one included, uses the same GitHub settings: `main` only, PRs required,
squash merges, no force-push. The decision is
[ADR 0004](ms-security-docs/docs/adr/0004-github-repo-configuration.md). Apply it, or re-apply it
after the ADR changes, with
[`ms-security-docs/tools/github/configure-repos.sh`](ms-security-docs/tools/github/configure-repos.sh)
(`--dry-run` to preview). Run it on a new repo after its first push.

## AI use

Work in this repository is generated with AI models, through Claude Code. Peter Fitzgibbons
reviews every change and is its sole author; no commit or PR names an AI as author, co-author,
signer or assistant. This statement is the disclosure, in place of a per-commit tag.
