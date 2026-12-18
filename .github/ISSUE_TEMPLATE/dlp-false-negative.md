---
name: "DLP False Negative"
about: "Report a synthetic secret or PII format missed by Brain Matter DLP"
title: "[DLP FN] "
labels: ["dlp-false-negative"]
assignees: ""
---

> **Security Policy Reminder:** NEVER paste real production API keys, live tokens, private keys, or real personal PII. Use checksum-valid or synthetic mock shapes only.

## Missed Secret / PII Category
- **Category:** (API Token / Checksum PII / Entropy / Path or Prompt Boundary)
- **Brain Matter Version (`bm --version`):**

## Minimal Synthetic Reproducer
```text
Paste a safe synthetic example illustrating the pattern that was not redacted/blocked
```

## Expected Behavior
Explain which rule or threshold should match and why false positives remain bounded (`< 1%`).
