# Usage

Build the example with the C compiler driver:

```bash
cc -Wall -Wextra -o /tmp/hello src/hello.s
/tmp/hello
```

The source uses the System V AMD64 ABI and the PLT for `puts`. It is a reference,
not a portable runtime.
