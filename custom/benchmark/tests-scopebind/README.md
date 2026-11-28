# tests-scopebind

One CFM per trigger that sets `bind = true` on a function's `arguments` or `local` scope, so an ABBA run pins which shapes cost and which don't. Each suite runs its shape 500 times in the request and nothing else.

**These are benchmarks, not tests — there are no assertions in them.** An assertion in a timing loop can only kill the suite and void the measurement (a stale `isBind()` assert invalidated 11 of 23 suites on the 2026-11-28 pass), and a fixture that asserts cannot run like-for-like against an older jar whose behaviour differs. Correctness for these shapes lives in `test/general/ScopeOrdering.cfc` and `test/tickets/LDEV7039.cfc`, which have a real failure channel.

The `expected bind` column below is documentation of the intended behaviour, not a check the fixtures perform.

Designed against the [trigger census](../../../../lucee-projects/triage/2026-11-25-scope-bind-trigger-census.md), with fix options in [compiler-scope-bind-without-escape](../../../../lucee-projects/runtime/scope-pool/compiler-scope-bind-without-escape.md).

Attribution is by construction: the JFR caller stack records the CFML frame, never the BIF, so per-shape cost can only come from suites like these.

## Workloads

| CFM | Shape | expected bind |
| --- | --- | --- |
| `scopebind-plain.cfm` | `local.i = 0` | false — floor, proves the probe works |
| `scopebind-unary.cfm` | `local.i++` | false — LDEV-6539, the bind-free reference |
| `scopebind-elvis.cfm` | `arguments.a13 ?: "none"` | false — `VariableInterpreter.scope(pc, scope, false)` |
| `scopebind-keyexists.cfm` | `StructKeyExists( local, "rv" )` | true |
| `scopebind-keyexists-args.cfm` | `StructKeyExists( arguments, "a13" )` | true — Wheels' hot site |
| `scopebind-keyexists-args-5.cfm` | `StructKeyExists( arguments, "a5" )`, 5 args | true |
| `scopebind-keyexists-args-10.cfm` | `StructKeyExists( arguments, "a10" )`, 10 args | true |
| `scopebind-keyexists-named.cfm` | `StructKeyExists( struct=arguments, key="a13" )` | true — also re-interns the key |
| `scopebind-count.cfm` | `structCount( local )` | true |
| `scopebind-keyexists-5.cfm` | `StructKeyExists( local, "k5" )`, 5 keys seeded first | true |
| `scopebind-keyexists-10.cfm` | `StructKeyExists( local, "k10" )`, 10 keys seeded first | true |
| `scopebind-count-5.cfm` | `structCount( local )`, 5 keys seeded first | true |
| `scopebind-forin.cfm` | `for ( local.k in arguments )` | true |
| `scopebind-keystore.cfm` | `structKeyArray` / `structKeyList` | true |
| `scopebind-local-20.cfm` | 20 keys seeded into `local`, then `StructKeyExists( local, "k20" )` | true — past the 16-slot scope capacity, so the holder grows |
| `scopebind-escape-udf.cfm` | `take( arguments )` | true — must stay bound |
| `scopebind-escape-argcoll.cfm` | `forward( argumentCollection = arguments )` | true — must stay bound |
| `scopebind-escape-app.cfm` | `application.spikeLocal = local` | true — must stay bound |
| `scopebind-closure.cfm` | closure over `arguments` | true — `ClosureScope.<init>` |
| `scopebind-args-overflow.cfm` | 2 declared args, then `arguments.k3/k4/k5` written in the body | false — sizing: keys arrive beyond the hint, so the holder resizes |
| `scopebind-args-wide.cfm` | 24 declared args, read positionally | false — sizing at the wide end, where presize-to-hint vs hint*2 costs money |
| `scopebind-args-wide-overflow.cfm` | 24 declared args, then `arguments.k25/k26` | false — the discriminator: presized to the hint holds 24 slots and resizes on the 25th key, headroom presizes to 32 and doesn't |
| `scopebind-child-pc.cfm` | `arrayEach( items, fn, true )`, 5 dispatches | false — the PC shape: children are cloned and the parent is refused at release (`reject=4`) |

The last three are sizing and lifetime shapes, not bind triggers — they assert `size()` and `isBind()` rather than expecting a bind, because the thing being measured is capacity and pool discard, not the flag. Wheels reads arg `hint` avg 2.3 (max 24) and Preside 1.7 (max 32), so `overflow` and `wide` put the hint axis under the same probe the bind shapes use. `escape-argcoll` already covers `argumentCollection` forwarding (`arguments publish` at 11.9 keys inside 13.2 slots); `overflow` is the complement, keys arriving beyond the declaration rather than the scope being handed onward.

Argument-bearing shapes use 13 positional args, matching the measured Wheels bind size (avg 13.2, max 26). The `-5` / `-10` shapes exist because the probe recorded testlab's `local` at **avg size 1.0** while Wheels measured avg 5.0 (max 14) — a one-key bind is the cheapest possible `convertToHashMap()` + wrap, so without a size axis the folder only measures the floor.

## Run

```sh
./dino run --app testlab --app-dir 'D:\work\lucee-testlab\custom\benchmark' \
	--jar <jar> --label <label> \
	--env BENCHMARK_TEST_DIR=tests-scopebind --env BENCHMARK_FILTER=scopebind- \
	--modes pt --jdk 25 --rounds 1
```

`BENCHMARK_FILTER` is a substring filter, not a glob — the `scopebind-` prefix selects this folder's suites. Controls sit in the same run as the bind shapes; the comparison is between shapes inside one JVM.
