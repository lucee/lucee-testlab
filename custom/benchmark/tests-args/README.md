# tests-args

General UDF argument-dispatch micro-benchmarks — one call shape per CFM, so JFR and ABBA runs can pin where defineArguments time/allocation actually lands. Every roadmap item on this path (argumentCollection zero-copy resolver, named→positional rewrite, defaults pre-coerce, 5933-style fast paths) moves one cell of the same matrix, and the TOO_BIG cluster members interact under JIT — a family-wide run sees the interaction, a single file doesn't.

Designed against the [spec-argument-collection-zero-copy](../../../../lucee-projects/perf/8.0/spec-argument-collection-zero-copy.md) spec. Correctness twin: `test/general/ArgumentCollection.cfc` in the Lucee repo.

## Workloads

| CFM | Cell |
| --- | --- |
| `args-positional-untyped.cfm` | positional, no casts — the LDEV-5933 fast-path cell |
| `args-positional-typed.cfm` | positional, typed — `castToAndClone` live on every slot |
| `args-positional-overflow.cfm` | 12 positionals into 8 slots — int-key tail production |
| `args-defaults-literal.cfm` | 6 literal defaults filled per call — pre-coerce target |
| `args-defaults-expression.cfm` | 4 expression defaults — `getDefaultValue` evaluating CFML mid-fill |
| `args-named-udf.cfm` | named call, template-local UDF — scope-chain callee |
| `args-named-cfc.cfm` | named call, CFC method — static callee, named→positional rewrite target |
| `args-named-typed-defaults.cfm` | named + typed + defaults + required — full slow-path cost |
| `args-argcoll-forward.cfm` | pure `argumentCollection=arguments` forward, K≈20 M≈8 — **the zero-copy headline** |
| `args-argcoll-chain.cfm` | 3-deep forwarding chain — wheels router/helper idiom |
| `args-argcoll-mixed.cfm` | named arg alongside the collection — the resolver's fallback cell |
| `args-argcoll-struct.cfm` | plain struct collection — the `Collection` merge branch |
| `args-argcoll-deleted.cfm` | `structDelete` + positional int keys — mutated-scope forward, misroute-fix shape |
| `args-dynamic-invoke.cfm` | `invoke()` with an args struct — dynamic dispatch route |

Comparison pairs that produce useful ratios:

- `argcoll-forward` vs `named-cfc` → the forward's merge cost over the plain named floor
- `argcoll-forward` vs `argcoll-mixed` → the zero-copy fast lane vs its fallback ( should split once the resolver lands; identical before )
- `argcoll-chain` vs `argcoll-forward` → per-hop multiplication
- `positional-typed` vs `positional-untyped` → per-slot cast cost
- `defaults-expression` vs `defaults-literal` → CFML-evaluating defaults premium
- `named-cfc` vs `positional-untyped` → the whole named-path premium the rewrite targets

## Setup

`Application.cfc` seeds at startup:

- `application.args` — singleton CFC with the 8-arg callees and the forwarding callers ( param names deliberately match through the chain — that name-matching is WHY the wheels forward idiom works )
- `application.struct20` — 20-key ordered struct: 8 keys matching declared names + 12 leftovers. Framework-realistic K≈20\M≈8 sizing, deliberately not the hello.cfm floor shape

200 calls per cycle keeps per-cycle work in the harness's ~50-500µs sweet spot.

## Running

`..\..\..\test-output\benchmark-args\run-smoke.bat [filter] [cycles-k] [once-cycles-k] [jar]` — defaults to the whole family at 1k cycles against the current `loader\target` build. The baseline jar each run was smoked against is stashed alongside the results ( `loader\target` gets overwritten by every build — pass the stashed jar as the 4th arg to reproduce ). See `../tests-lambdas/README.md` for ABBA/JFR variants. Quick syntax smoke without the harness: copy the family to a local instance webroot and curl each CFM — remember the `application.args` singleton pins the compiled CFC, so `applicationStop()` after editing `utils.cfc`.

## Interpreting results

- Lead metric for the resolver is NOT throughput: watch `spawn-allocs --alloc-source tlab` event counts under `UDFUtil.argumentCollection` / `defineArguments`, then GC count and p99. Alloc-led, per the stacking thesis.
- Expect one-time C2 compile churn when a TOO_BIG cluster member gets rewritten — read steady-state, not the first cycles after a build swap.
- Don't compare numbers across workloads — each cell is meaningful against its own A/B variant only.
