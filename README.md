# 🧬 Autoresearch — OpenClaw Skill

**Turn your OpenClaw agent into an autonomous researcher.**

Inspired by [Karpathy's autoresearch](https://github.com/karpathy/autoresearch) — run hundreds of experiments overnight while you sleep.

## Install

```bash
# In your OpenClaw agent:
skillhub install autoresearch

# Or manually:
pip install autoevolve
```

## What It Does

Your agent becomes an autonomous experimenter:

```
1. Reads your code/project
2. Proposes a change (hyperparameter, architecture, strategy)
3. Runs experiment with time limit
4. Measures result against single metric
5. Keeps if better, reverts if worse
6. Repeats forever (until you stop it)
```

## Real Results

| Who | Experiments | Improvement | Time |
|-----|-------------|-------------|------|
| Karpathy | 100+ | 11% val_bpb | 8 hours |
| Shopify CEO | 37 | 19% (0.8B beat 1.6B) | 8 hours |
| Mac M4 User | 35 | Simpler=better | Overnight |

## Example

```bash
# Tell your OpenClaw agent:
"Use the autoresearch skill to optimize train.py in ./my_project.
 Target metric is 'val_loss:' in the output.
 Each experiment: 5 minutes.
 Never stop until I say so."
```

## Components

- `autoevolve.py` — Evolution engine (250 lines, zero deps)
- `strategy.md` — What the agent modifies each cycle
- `results.tsv` — Full experiment log
- `.snapshots/` — Auto-checkpoints for rollback

## How It's Different

vs LangChain/CrewAI agents: **This isn't a chatbot wrapper.** It's a tight experiment loop with automatic rollback, time-boxing, and metric-driven decisions. Think of it as `git bisect` but for agent self-improvement.

## Links

- [AutoEvolve Framework](https://github.com/sudabg/autoevolve) — Standalone Python library
- [Awesome Agent Evolution](https://github.com/sudabg/awesome-agent-evolution) — Papers, tools, patterns
- [Original Autoresearch](https://github.com/karpathy/autoresearch) — Karpathy's 34K⭐ project

## License

MIT
