# Security Policy

## Supported versions

Only the [latest release](https://github.com/pengpengliu/typeback/releases/latest) receives security fixes.

## Reporting a vulnerability

Please do **not** report security issues in public issues.

Use GitHub's private vulnerability reporting: go to the [Security tab](https://github.com/pengpengliu/typeback/security/advisories/new) and click **Report a vulnerability**. Include a description, steps to reproduce, and the affected version. You should get a response within 7 days.

## Scope

Typeback uses Accessibility permission to observe global key-press events. It only uses them to reset an idle timer: it does not read, log, store, or transmit keystroke contents, and it makes no network requests. Any behavior that contradicts this is a security issue and we want to hear about it.
