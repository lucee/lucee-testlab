# tests-args

General UDF argument-dispatch micro-benchmarks — one call shape per CFM, so JFR and ABBA runs can pin where defineArguments time/allocation actually lands. Every roadmap item on this path (argumentCollection zero-copy resolver, named→positional rewrite, defaults pre-coerce, 5933-style fast paths) moves one cell of the same matrix, and the TOO_BIG cluster members interact under JIT — a family-wide run sees the interaction, a single file doesn't.

Designed against the [spec-argument-collection-zero-copy](../../../../lucee-projects/perf/8.0/spec-argument-collection-zero-copy.md) spec and the [UDF call shapes spec](../../../../lucee-projects/runtime/scope-pool/kv-phase-14-udf-call-shapes.md). Correctness twin: `test/general/ArgumentCollection.cfc` in the Lucee repo.

## Naming

`args-<caller>[-<callee>][-<qualifier>].cfm`

- **Caller** (base set): `positional`, `named`, `argcoll` (named + AC), `defaults`, `dynamic`
- **Callee** (suffix): _(none)_ = plain, `rest` = `...rest` parameter, `rest-acparam` = AC param + rest
- **Qualifier**: `typed`, `overflow`, `empty`, `mixed`, `scalar`, `shifted`, `map`, `list`, `first`, `second`, etc.

Read the filename left to right: what the caller does, then what the callee is, then the variant.

## Workloads

### Plain callee — positional

| CFM | Cell |
| --- | --- |
| `args-positional.cfm` | positional, no casts — the LDEV-5933 fast-path cell |
| `args-positional-typed.cfm` | positional, typed — `castToAndClone` live on every slot |
| `args-positional-overflow.cfm` | 12 positionals into 8 slots — int-key tail production |

### Plain callee — defaults

| CFM | Cell |
| --- | --- |
| `args-defaults-literal.cfm` | 6 literal defaults filled per call — pre-coerce target |
| `args-defaults-expression.cfm` | 4 expression defaults — `getDefaultValue` evaluating CFML mid-fill |

### Plain callee — named

| CFM | Cell |
| --- | --- |
| `args-named-cfc.cfm` | named call, CFC method — static callee, named→positional rewrite target |
| `args-named-udf.cfm` | named call, template-local UDF — scope-chain callee |
| `args-named-typed-defaults.cfm` | named + typed + defaults + required — full slow-path cost |
| `args-named-dynamic.cfm` | dynamic argument name — `fromHash=true`, runtime key evaluation |
| `args-named-dynamic-mixed.cfm` | dynamic + literal mixed — the whole call is unsafe |

### Plain callee — argumentCollection

| CFM | Cell |
| --- | --- |
| `args-argcoll.cfm` | pure `argumentCollection=arguments` forward, K≈20 M≈8 — **the zero-copy headline** |
| `args-argcoll-chain.cfm` | 3-deep forwarding chain — wheels router/helper idiom |
| `args-argcoll-mixed.cfm` | named arg alongside the collection — the resolver's fallback cell |
| `args-argcoll-deleted.cfm` | `structDelete` + positional int keys — mutated-scope forward, misroute-fix shape |
| `args-argcoll-struct.cfm` | plain struct collection — the `Collection` merge branch |
| `args-argcoll-map.cfm` | `java.util.Map` collection — the `Map` merge branch |
| `args-argcoll-list.cfm` | `java.util.List` collection — the `List` merge branch |
| `args-argcoll-first.cfm` | AC first, then named — AC position variant |
| `args-argcoll-second.cfm` | named + AC second + named — AC sandwiched |

### Plain callee — dynamic

| CFM | Cell |
| --- | --- |
| `args-dynamic-invoke.cfm` | `invoke()` with an args struct — dynamic dispatch route |

### Rest callee — positional

| CFM | Cell |
| --- | --- |
| `args-positional-rest.cfm` | 10 positionals into 7 declared + rest — surplus gathers (V1) |
| `args-positional-rest-empty.cfm` | 7 positionals into 7 declared + rest — no surplus, rest empty (V3, count gate) |

### Rest callee — named

| CFM | Cell |
| --- | --- |
| `args-named-rest.cfm` | named + surplus named keys — rest empty (named surplus → leftovers, not gathered) |

### Rest callee — argumentCollection

| CFM | Cell |
| --- | --- |
| `args-argcoll-rest.cfm` | AC forward, surplus — LDEV-6947 via AC, CHECK A fires |
| `args-argcoll-rest-empty.cfm` | AC forward, no surplus — count gate via AC, rest empty |
| `args-argcoll-rest-scalar.cfm` | AC forward, named `rest` key — scalar population (not gather) |
| `args-argcoll-rest-shifted.cfm` | AC forward, named keys in front — CHECK B fires (i == restIndex) |
| `args-argcoll-rest-shifted-rename.cfm` | AC forward, named keys, i != restIndex — CHECK B misses, int key renames |
| `args-argcoll-rest-mixed.cfm` | AC + named, surplus — **the second-plus-rest cluster fucker** |
| `args-argcoll-rest-acparam.cfm` | AC param + rest callee, AC — **the cluster fucker** (both special params) |

## Comparison pairs

### Count gate — rest populated vs empty

- `positional-rest` vs `positional-rest-empty` → the count gate: `argcCount > funcArgs.length` → gather vs empty
- `argcoll-rest` vs `argcoll-rest-empty` → the count gate via AC: LDEV-6947 fires vs dead

### Named surplus doesn't gather

- `positional-rest` vs `named-rest` → positional surplus gathers, named surplus → leftovers

### CHECK B — loop counter vs rest boundary

- `argcoll-rest-shifted` vs `argcoll-rest-shifted-rename` → CHECK B fires (i == restIndex) vs misses (i != restIndex)

### Rest curveball on the mixed shape

- `argcoll-rest-mixed` vs `argcoll-mixed` → the rest curveball: named collision + rename collision + rest boundary + loop counter divergence

### Cluster fucker premium

- `argcoll-rest-acparam` vs `argcoll-rest` → both special params (AC param + rest) vs rest only

### AC value type dispatch

- `argcoll-struct` vs `argcoll-map` vs `argcoll-list` vs `argcoll-scalar` → the `instanceof` chain cost per value type

### AC position cost

- `argcoll-first` vs `argcoll-second` vs `argcoll-mixed` → AC position variants

### Dynamic name cost

- `named-udf` vs `named-dynamic` → the runtime name evaluation premium
- `named-dynamic` vs `named-dynamic-mixed` → does mixing with literals cost more?

### Existing pairs

- `argcoll` vs `named-cfc` → the forward's merge cost over the plain named floor
- `argcoll` vs `argcoll-mixed` → the zero-copy fast lane vs its fallback
- `argcoll-chain` vs `argcoll` → per-hop multiplication
- `positional-typed` vs `positional` → per-slot cast cost
- `defaults-expression` vs `defaults-literal` → CFML-evaluating defaults premium
- `named-cfc` vs `positional` → the whole named-path premium the rewrite targets

## Setup

`Application.cfc` seeds at startup:

- `application.args` — singleton CFC with the callees and forwarding callers ( param names deliberately match through the chain — that name-matching is WHY the wheels forward idiom works )
- `application.struct20` — 20-key ordered struct: 8 keys matching declared names + 12 leftovers. Framework-realistic K≈20\M≈8 sizing, deliberately not the hello.cfm floor shape

200 calls per cycle keeps per-cycle work in the harness's ~50-500µs sweet spot.

## Running

`..\..\..\test-output\benchmark-args\run-smoke.bat [filter] [cycles-k] [once-cycles-k] [jar]` — defaults to the whole family at 1k cycles against the current `loader\target` build. The baseline jar each run was smoked against is stashed alongside the results ( `loader\target` gets overwritten by every build — pass the stashed jar as the 4th arg to reproduce ). See `../tests-lambdas/README.md` for ABBA/JFR variants. Quick syntax smoke without the harness: copy the family to a local instance webroot and curl each CFM — remember the `application.args` singleton pins the compiled CFC, so `applicationStop()` after editing `utils.cfc`.

## Interpreting results

- Lead metric for the resolver is NOT throughput: watch `spawn-allocs --alloc-source tlab` event counts under `UDFUtil.argumentCollection` / `defineArguments`, then GC count and p99. Alloc-led, per the stacking thesis.
- Expect one-time C2 compile churn when a TOO_BIG cluster member gets rewritten — read steady-state, not the first cycles after a build swap.
- Don't compare numbers across workloads — each cell is meaningful against its own A/B variant only.