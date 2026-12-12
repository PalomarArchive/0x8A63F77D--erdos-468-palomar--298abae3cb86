# Unboundedly Many New Divisor Prefix Sums

**[Erdős problem 468](https://www.erdosproblems.com/468), first question.**
For a positive integer $n$, list its divisors greater than $1$ in increasing
order. Let $D_n$ be the set of sums of nonempty prefixes of this list.
The theorem says that for every positive integer $k$ there is a single $n$ with

$$
\left|D_n \setminus \bigcup_{1\le m<n} D_m\right|\ge k.
$$

For example, $D_{12}=\{2,5,9,15,27\}$. The sum $5$ already occurs at $n=5$.
The theorem counts distinct values at their first appearance. Its scope is
unboundedness alone. It gives no growth rate or estimate for the first index
of a prescribed sum.

## Reading the statement

[Challenge.lean](Challenge.lean) and [Solution.lean](Solution.lean) each declare
`Conjectures.Erdos.P468`. The Challenge imports only Mathlib's divisor and set
cardinality modules. Its single placeholder is intentional. The Solution has
no import of the Challenge. Load the two modules separately.

The cutoff $c>1$ must divide $n$. The filter takes precisely the divisors
$d$ with $1<d\le c$, so every cutoff gives a nonempty prefix when $n>0$.
Conversely the last divisor of each prefix gives such a cutoff. The predicate
inside `Set.ncard` excludes a sum if it occurs at **any** smaller natural number.

Lean includes zero. Since `Nat.divisors 0` is empty but every positive integer
divides zero, $D(0)=\{0\}$. Also $D(1)=\varnothing$. For $n\ge2$ every prefix
sum is positive, so $m=0$ cannot remove one. The case $k=0$ is immediate.
Applying the Lean theorem to $\max(k,2)$ forces $n\ge2$, giving the
positive-integer formulation without any extra assumption.

## Proof map

Write $A=\operatorname{lcm}(1,\ldots,y)^2$ and $n=AP$ for a large prime
$P\equiv1\pmod4$. Restore the divisor $1$ in each prefix. The full divisor
sum of $A$ is odd, so the full sum for $n$ is $2$ modulo $4$. Removing a
short initial run of the largest divisors preserves this residue because
each removed term is a multiple of $4$. We choose one prime for which
all the resulting prefixes avoid earlier occurrences.

| File under [Conjectures/Erdos/P468](Conjectures/Erdos/P468) | Role |
| --- | --- |
| [Integration](Conjectures/Erdos/P468/Integration.lean) | Prefixes, prime counts in a progression, elementary product estimates, an exponential moment and a uniform upper-bound sieve |
| [Collision](Conjectures/Erdos/P468/Collision.lean) | The modulo-four obstruction, classification of collisions and separate exclusion of zero offset |
| [BadOne](Conjectures/Erdos/P468/BadOne.lean) | Counting exact collisions with exceptional integers |
| [SieveInput](Conjectures/Erdos/P468/SieveInput.lean) | Applying the uniform sieve with varying coefficients and either sign of the nonzero integer offset |
| [BadTwo](Conjectures/Erdos/P468/BadTwo.lean) | Summing the remaining bounds and proving that some candidate survives |

[Solution.lean](Solution.lean) realizes the distinct prefixes for the surviving
prime and concludes the frozen theorem. The proofs above are included in full.

## Reproduce the Lean checks

Use Lean 4.36.0 and the committed Lake manifest. The [Mathlib revision](https://github.com/leanprover-community/mathlib4/commit/fc4f59e577feb1a4956671bc04ac18aaaf8cd842)
is exactly its official `v4.36.0` tag. This satisfies the
[Palomar release-tag policy](https://github.com/PalomarRegistry/PalomarSubmission/blob/e54accd4d2753bddebc7a485cad6f6ca73ec6df5/allowed-challenge-repositories.json)
and matches Mathlib's toolchain. No pin changed during the port.

Run these commands at the repository root with the selected toolchain.
Comparator requires Linux and working bubblewrap user namespaces.

```sh
lake exe cache get
lake build Challenge Solution
printf 'import Solution\n#print axioms Conjectures.Erdos.P468\n' | lake env lean --stdin
lake comparator
```

The expected axioms are `propext`, `Classical.choice` and `Quot.sound`.
[comparator.json](comparator.json) compares one theorem and has no definition
holes. Only the three listed axioms are permitted. To replay each proof module
separately, run the following loop.

```sh
for name in Integration Collision BadOne SieveInput BadTwo
do
  lake env leanchecker -v "Conjectures.Erdos.P468.$name" || exit 1
done
lake env leanchecker -v Solution
```

### Local verification and its limits

In a separate local check, the Challenge was compiled directly with Lean
against the toolchain and pinned packages only, under a fresh module alias.
The export targets and protected configuration came from
[PalomarSubmission at e54accd](https://github.com/PalomarRegistry/PalomarSubmission/tree/e54accd4d2753bddebc7a485cad6f6ca73ec6df5).
The toolchain's Comparator accepted both exports and replayed the Solution
with Lean's kernel. The [pinned independent checker](https://github.com/PalomarRegistry/PalomarSubmission/blob/e54accd4d2753bddebc7a485cad6f6ca73ec6df5/checker-revisions.json)
`con-ron` from release `v4.37.0-rc2` accepted 71,816 declarations on the same
Solution export with `--jobs=2 --verified`. The checker release is independent
of the project toolchain. The fallback `con-leche` was unnecessary. The
advisory NanoDa replay also succeeded.

These are local checks. They imply no hosted Palomar verification, editorial
review or registration.

## Source, credit and licence

The statement is [Goldbach Research Desk L-erdos-p468](https://www.goldbach.tech/problems/erdos/api/task?lemma=L-erdos-p468).
Goldbach reported [ACCEPTED for run 1797077734596425, attempt 1](https://www.goldbach.tech/problems/erdos/api/records?before=1797077734596425-2&view=summary).
The [entry-file manifest](https://www.goldbach.tech/problems/erdos/api/record-manifest?run=1797077734596425&attempt=1)
identifies the accepted source. This mechanical verdict applies to the original
Goldbach proof.

The source is [Goldbach PR 10211](https://github.com/CGandGameEngineLearner/goldbach-proofs/pull/10211),
merge `232c7273b0a737b0f353cc5e3df70687fed1cc41`.
The [entry file](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/232c7273b0a737b0f353cc5e3df70687fed1cc41/lean/Conjectures/Erdos/P468.lean)
became `Solution.lean`. The [five supporting files](https://github.com/CGandGameEngineLearner/goldbach-proofs/tree/232c7273b0a737b0f353cc5e3df70687fed1cc41/lean/Conjectures/Erdos/P468)
retain their Lean module names. The port added module headers, public imports,
visibility annotations and attribution notices. Each of the five supporting
modules encloses its original text after the imports in an exposed public
section. All six proof bodies are unchanged byte for byte. The Challenge
copies the frozen type independently.

| UTF-8 input | SHA-256 |
| --- | --- |
| Goldbach task JSON `statement` value | `85223e8b7a6c80a5184120058ebef608a68e4b75729b3c34aa2bcb0ecdbbd107` |
| Upstream `lean/Conjectures/Erdos/P468.lean` before porting | `c06a538a8a70398c44c1056853b526ba0f7cc1c609fc0a0e98be38976261acef` |

Wen Zhang selected the problem, directed the work and coordinated the checks
and the Goldbach submission. OpenAI GPT-6.3 Astra via Codex generated the
mathematical proof and formalized it in Lean. Claude (Opus 5.5) and Gemini
Carbon separately reviewed the argument and appendices, compared the theorem
with the supplied Lean statement and revisited the revised exposition. Claude
also checked the extracted statement against the frozen Desk statement.
Codex prepared this port. The AI reviews and automated checks do not constitute
human peer review. See [formalization.yaml](formalization.yaml) for the roles
and scope.

The project retains the upstream [Apache-2.0 licence](LICENSE).
