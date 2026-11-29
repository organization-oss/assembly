# assembly

Minimal x86-64 GNU assembly reference and build harness.

## Layout

| Path | Holds |
| --- | --- |
| `src/hello.s` | syscall-free `main` linked against libc |
| `docs/` | usage and build notes |

## Validation

```bash
bash infra/scripts/ci.sh
```

## Rules

- Public reference only.
- x86-64 Linux System V ABI; no architecture-specific secrets or binaries.
- Assembled output is generated, never committed.
