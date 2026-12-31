# Contributing to hello-vsl

Thanks for contributing to `hello-vsl`.

## Local Setup

1. Install [V](https://vlang.io/) (`v version`).
2. Install [VSL](https://github.com/vlang-science/vsl):

   ```bash
   v install --git https://github.com/vlang-science/vsl
   ```

3. Run the demo and tests:

   ```bash
   v run main.v
   v test .
   ```

## Pull Request Workflow

1. Fork the repository and create a topic branch from `main`.
2. Format and lint your changes before committing:

   ```bash
   v fmt -w .
   v fmt -verify .
   v vet .
   v test .
   ```

3. Verify every example in `examples/` compiles and runs cleanly:

   ```bash
   v run examples/linear_algebra.v
   v run examples/fft_demo.v
   v run examples/quaternion_demo.v
   v run examples/plot_demo.v
   ```

4. Open a pull request against `main` with a clear summary and link to any related issue.
