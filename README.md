# LeanCourse

Exercises for the course *Verifying the theorems of a physics paper in Lean 4*, written for physicists who have never used a proof assistant. The notes are in `notes/lean_course.pdf` (English) and `notes/lean_course_zh.pdf` (Traditional Chinese). The slides are in `notes/lean_slides.pdf`. The comparison of the paper's condition (S3) with its Lean definition is in `notes/dfinite_comparison.pdf`.

## Contents

| File | Topic | Section of the notes |
|---|---|---|
| `E01_Statements.lean` | reading statements, the trap of natural-number subtraction | 4 |
| `E02_FirstTactics.lean` | `norm_num`, `ring`, `linarith`, `nlinarith`, `positivity`, `field_simp`, `rw` | 5 |
| `E03_Logic.lean` | `intro`, `use`, `constructor`, `obtain`, negation | 5 |
| `E04_Calculus.lean` | derivatives with `HasDerivAt`, the chain rule | 6 |
| `E05_Definitions.lean` | a definition with three sanity checks | 7 |
| `E06_Hypotheses.lean` | a missing fact as a hypothesis, and the same fact as an axiom | 8 |
| `E07_RedFlags.lean` | four theorems that compile and prove less than they seem | 8 |
| `E08_Capstone.lean` | energy and action of the harmonic oscillator | 10 |

The folder `LeanCourse/Exercises` has the statements with `sorry` in place of the proofs. The folder `LeanCourse/Solutions` has the full proofs.

## Installation

1. Install VS Code and the extension **Lean 4** (`leanprover.lean4`). Follow the setup guide that the extension opens. Details are in Section 2 of the notes and at https://lean-lang.org/install/.
2. Open a terminal in this folder and run

   ```sh
   lake exe cache get
   ```

   This downloads the precompiled Mathlib, about 7 GB.
3. In VS Code choose **File → Open Folder** and select this folder.

## Checking

```sh
lake build
lake env lean Verify.lean
```

The first command compiles the solutions. The second prints the axioms of every solved theorem. Each line must list only `propext`, `Classical.choice` and `Quot.sound`, or a subset of them. The file `E07_RedFlags.lean` is not part of the build, because two of its theorems use `sorry` and a false axiom on purpose.

## Versions

Lean `v4.29.0` and Mathlib `v4.29.0`, fixed in `lean-toolchain` and `lake-manifest.json`.

## License

Apache 2.0, the license of Mathlib.
