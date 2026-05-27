# Pearl alpha-miner (Linux x86_64)

Patched builds for AlphaPool. **NVIDIA GPU, Linux only.**

## Releases

| Version | SHA256 |
|---------|--------|
| [beta-174](https://github.com/Th0rn7/alpha/releases/tag/beta-174) | `9a50b1168ecf6465701e1c52ed7028cdf74fa867ec9e3080e5363cea299ee9fd` |
| [beta-173](https://github.com/Th0rn7/alpha/releases/tag/beta-173) | `e8fa8dd137a6f05caf646059fe9dc833e7be01743a7c363516af6a1738e4734f` |

## Download (latest)

```bash
curl -fL -o alpha-miner-beta-174 \
  https://github.com/Th0rn7/alpha/releases/download/beta-174/alpha-miner-beta-174
chmod +x alpha-miner-beta-174
```

## Run (AlphaPool)

```bash
./alpha-miner-beta-174 \
  --pool stratum+tcp://eu1.alphapool.tech:5566 \
  --address prl1pYOUR_ADDRESS \
  --worker rig01
```

Stratum: `us2`, `eu1`, `sg1` — port **5566**. Do not use `pearl.alphapool.tech` for TCP stratum.

## Requirements

- Linux x86_64, glibc 2.18+
- NVIDIA driver + CUDA (tensor-core GPUs)
