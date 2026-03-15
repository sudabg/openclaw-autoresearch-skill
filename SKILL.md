---
name: autoresearch
description: "Enable any OpenClaw agent to autonomously run experiments and self-evolve. Inspired by Karpathy's autoresearch. Trigger: user asks for autonomous optimization, hyperparameter search, A/B testing, or self-improvement loops."
version: 0.1.0
author: sudabg
license: MIT
---

# Autoresearch Skill

Let your OpenClaw agent autonomously experiment, learn, and evolve.

## What It Does

Turns your agent into an autonomous researcher that:
1. Reads your project code
2. Proposes improvements
3. Runs experiments with time limits
4. Measures results against a single metric
5. Keeps improvements, reverts failures
6. Never stops until you tell it to

## Quick Start

```bash
# Install
pip install autoevolve

# Tell your agent:
"Read the autoresearch skill and start optimizing my project"
```

## Example Prompts

- "Optimize the training script in ./my_ml_project. Target metric is val_loss in the output."
- "Run A/B tests on my marketing copy. Measure click-through rate."
- "Continuously improve my code's performance. Measure ops/second."
- "Find the best hyperparameters for my model. 5 minutes per experiment."

## How It Works

Based on Karpathy's autoresearch (34K stars, used by Shopify CEO):

```
Strategy file → Agent modifies → Run experiment → Measure → Keep/Revert
```

- **Time-boxed**: Each experiment runs for a fixed duration (default 5 min)
- **Single metric**: One number to optimize (val_bpb, accuracy, latency, etc.)
- **Git-based rollback**: Bad changes automatically reverted
- **Simplicity wins**: Deleting code + same result = victory

## Components

| File | Purpose |
|------|---------|
| `autoevolve.py` | Core evolution engine (250 lines) |
| `strategy.md` | What the agent modifies |
| `results.tsv` | Experiment log |
| `.snapshots/` | Checkpoints for rollback |

## Design Principles

From Karpathy's source code analysis:
1. Single config object (all settings in one place)
2. Small modules (each does ONE thing)
3. Time-based scheduling (not step-based)
4. Fast fail (NaN → auto-rollback)
5. Never stop (run until human interrupts)

## Proven Results

- Karpathy: 100 experiments overnight, 11% improvement
- Shopify CEO: 0.8B model beat 1.6B baseline (19% improvement)
- Mac M4 user: 35 experiments, zero intervention

## Links

- [AutoEvolve Framework](https://github.com/sudabg/autoevolve)
- [Original Autoresearch](https://github.com/karpathy/autoresearch)
- [Awesome Agent Evolution](https://github.com/sudabg/awesome-agent-evolution)
