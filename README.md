> [!IMPORTANT]
> **This repository has been migrated to [github.com/Create-Vlang-App](https://github.com/Create-Vlang-App) and is now archived.**
>
> For actively maintained V and VSL project starters, templates, and scaffolding workflows, please visit **[Create-Vlang-App](https://github.com/Create-Vlang-App)**.

# VSL &ndash; V Scientific Library (Hello World)

[![CI](https://github.com/ulises-jeremias/hello-vsl/actions/workflows/ci.yml/badge.svg)](https://github.com/ulises-jeremias/hello-vsl/actions/workflows/ci.yml)
[![Discord](https://img.shields.io/discord/1527933660764831825?label=Discord&logo=discord&logoColor=white)](https://discord.gg/bR5VyATgka)

Starter template and runnable examples for developing scientific computing applications with [VSL](https://github.com/vlang-science/vsl).

## Run Locally (without Docker)

1. Install [V](https://vlang.io/).
2. Install VSL:

   ```bash
   v install --git https://github.com/vlang-science/vsl
   ```

3. Clone this repository and run the demo:

   ```bash
   git clone https://github.com/ulises-jeremias/hello-vsl
   cd hello-vsl
   v run main.v
   ```

### Expected Output

```text
f(x) = x^(3/2)
x = 2.0
f'(x) = 2.121320312002221 +/- 5.006336847315164e-07
exact = 2.121320343559643
x = 0.0
f'(x) = 1.6035278987061506e-08 +/- 3.3901617884853e-08
exact = 0.0
```

Run the unit tests with:

```bash
v test .
```

### Troubleshooting

- **`module 'vsl.deriv' not found`**: run `v install --git https://github.com/vlang-science/vsl` and ensure `~/.vmodules/vsl` exists.
- **Compiler errors after updating V**: update both V (`v up`) and VSL (`v update vsl` or reinstall from `vlang-science/vsl`).

## Additional Examples

| Example | VSL Module | Command |
| --- | --- | --- |
| Sparse CSR matrix-vector product | `vsl.la` | `v run examples/linear_algebra.v` |
| Forward FFT peak detection | `vsl.fft` | `v run examples/fft_demo.v` |
| 3D quaternion rotation | `vsl.quaternion` | `v run examples/quaternion_demo.v` |
| Plotly chart generation (`--show` for browser) | `vsl.plot` | `v run examples/plot_demo.v` |

## Run with Docker / VS Code Dev Containers

Build and run with the included `Dockerfile`:

```bash
docker build -t hello-vsl .
docker run --rm hello-vsl
```

Or open the repository in VS Code with the **Dev Containers** extension and choose **Open Folder in Container**:

![Open in Container](static/vscode-open-in-container.gif)

![Run tests inside docker](static/hello-vsl.gif)

## Contributors

<a href="https://github.com/ulises-jeremias/hello-vsl/contributors">
  <img src="https://contrib.rocks/image?repo=ulises-jeremias/hello-vsl"/>
</a>

Made with [contributors-img](https://contrib.rocks).
