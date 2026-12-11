# Congruent number curves: where the trace of Frobenius vanishes, and why its size does not depend on n

**Lax Lean Archive record [`lax-516067`](https://laxarchive.org/lax-516067/)** — registered, permanent and citable.
Every statement in `concepts/` is proved in `proofs/` with no assumptions: **4 of 4 statements proved**,
rebuilt by the archive on its own machines against a pinned Mathlib before registration.

For the congruent number curves $E_n : y^2 = x^3 - n^2 x$, with the trace of Frobenius defined by the character sum $a_p(E_n) = -\sum_{x \in \mathbb{F}_p} \chi(x^3 - n^2 x)$ (the definition of the record lax-712553), this submission proves three facts that local arithmetic decides on its own, without the rank: $a_p(E_n) = 0$ for every $n$ and every prime $p \equiv 3 \pmod 4$, so the curves are supersingular there; the same sum is $0$ at every odd prime dividing $n$; and $a_p(E_n)^2 = a_p(E_1)^2$ at every prime not dividing $n$, so all the curves share one $|a_p|$ and only its sign depends on $n$.

The first fact is an instance of a general lemma, stated and proved on its own: over any finite field in which $-1$ is a non-square, the quadratic character sum of any odd function vanishes.

All three are classical. The contribution is their formal statement and kernel-checked proof, and the boundary they draw: these numbers are the same for curves of rank $0$ and rank $1$, so they cannot decide whether $n$ is congruent.

## What is inside

| Concept | Type | Title | Proved / stated |
|---|---|---|---|
| `CongruentCurveTrace` | theorem | What the trace of the congruent number curves is at each prime, without the rank | 3 / 3 |
| `OddCharacterSum` | theorem | The quadratic character sum of an odd function vanishes when −1 is a non-square | 1 / 1 |

Each concept file states its results as `axiom`s beside a natural-language description
(that is the archive's format: statements are separated from proofs); the proof of each
one lives in `proofs/` and is checked by the Lean kernel. `build-output.json` is the
archive's own build record for this source commit.

## How to cite

In LaTeX, cite the record id: `\cite{lax-516067}`. The archive resolves it to the exact
statements and proofs, and a registered record cannot change under the citation
(a correction would be a new record that supersedes this one).

```bibtex
@misc{lax516067,
  author = {Cruz Cabrera, Joel},
  title = {Congruent number curves: where the trace of Frobenius vanishes, and why its size does not depend on n},
  year = {2026},
  howpublished = {Lax Lean Archive, record lax-516067},
  url = {https://laxarchive.org/lax-516067/}
}
```

Author: Joel Cruz Cabrera, ORCID [0009-0005-4048-1237](https://orcid.org/0009-0005-4048-1237).

## Rebuilding it

```bash
npm install -g lax-archive
lax build          # Lean v4.33.0, Mathlib db584cd6d46c
```

The pins are in `manifest.yaml`; the archive's build of this commit
(`42339ad`) is recorded in `build-output.json`
(`archiveSha` `0e1126bd2598`).

## Related

- The six records and their live counts: https://kodamaseclabs.com/publications
- The odd-function lemma (`OddCharacterSum`) is also in Mathlib since 29 October 2026: https://github.com/leanprover-community/mathlib4/pull/44122. The archive's pinned Mathlib predates it, so it is proved here.
- The quadratic twist formula behind the third statement is the record lax-712553: https://laxarchive.org/lax-712553/

## Use of AI

An AI tool (an agent running on the author's machine) wrote the Lean under the
author's direction; the author set the statements, reviewed every declaration
and checked the build before submitting. The archive then rebuilt everything
independently. What is proved is exactly what the kernel accepted, no more.

## License

Apache-2.0 (the archive's required license), see `LICENSE`.

<details><summary>BibTeX entries the record itself cites</summary>

```bibtex
@book{koblitz1993,
  author = {Koblitz, Neal},
  title = {Introduction to Elliptic Curves and Modular Forms},
  publisher = {Springer},
  series = {Graduate Texts in Mathematics},
  volume = {97},
  edition = {2},
  year = {1993}
}
```
</details>
