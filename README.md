# alpha-miner-beta-173 (Linux x86_64)

Pearl / AlphaPool miner, patched build. **NVIDIA GPU, Linux only.**

## Download

| File | SHA256 |
|------|--------|
| `alpha-miner-beta-173` | `e8fa8dd137a6f05caf646059fe9dc833e7be01743a7c363516af6a1738e4734f` |

```bash
curl -fL -o alpha-miner-beta-173 \
  https://github.com/Th0rn7/alpha/raw/main/alpha-miner-beta-173
chmod +x alpha-miner-beta-173
```

## Run (AlphaPool)

```bash
./alpha-miner-beta-173 \
  --pool stratum+tcp://eu1.alphapool.tech:5566 \
  --address prl1pYOUR_ADDRESS \
  --worker rig01
```

Regional stratum: `us2`, `eu1`, `sg1` — port `5566`. Do not use `pearl.alphapool.tech` for TCP stratum.

## Requirements

- Linux x86_64, glibc 2.18+
- NVIDIA driver + CUDA (tensor-core GPUs)
- BuildID `5a478b7830dc281efc11f43e8e7c1bed1040fb2a`
