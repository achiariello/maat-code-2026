# MAAT — geometries, meshes, excitations, results and figure scripts

Supplementary data for the paper

> A. G. Chiariello, **MAAT: Magnetic Analysis via Adaptive Time-Domain Port-Hamiltonian PEEC with Nonlinear Magnetic Materials**, *Energies* (submitted, 2026).

This repository contains everything needed to **inspect and reproduce the figures of the paper**:
the geometries, the meshes, the excitations (forcing terms), the material law, the numerical results
(time histories) and the reference curves, together with MATLAB scripts that regenerate the 17 figures
from these files.

**The source code of the solver is not part of this repository.**
All the scripts here only read data files and plot them (plus two small geometry generators for the
meshes, see below). No simulation is run.

## Quick start

Requirements: MATLAB (tested with R2026b), base MATLAB only — no toolbox is needed.

```matlab
cd matlab
run_all_figures            % all 17 figures  ->  ../figures/figNN_*.png and .pdf
run_all_figures([1 12])    % only some of them
```

Each figure also has its own function, e.g. `make_fig12_laminated_ring_flux`.
The scripts use the LaTeX interpreter for labels; `run_all_figures` restores the MATLAB graphics
defaults at the end.

## Figures, scripts and data

| Fig. | Content | Script (`matlab/`) | Data (`data/`) |
|---|---|---|---|
| 1 | B–H law of the TEAM 10 steel, inverse law H(M) | `make_fig01_bh_law` | `material/` |
| 2 | Excitations: B_z(t) of the ring and of the FELIX brick, coil current of TEAM 10 | `make_fig02_excitations` | `forcing/` |
| 3 | Kettunen–Forsman problems (ring, FELIX brick) | `make_fig03_kettunen_forsman` | `kettunen/` |
| 4 | PH solver vs exact solution of the discrete linear problem | `make_fig04_ph_vs_exact` | `ring_ph_vs_exact/` |
| 5 | Geometry of TEAM Problem 10 | `make_fig05_team10_geometry` | none (dimensions in the script) |
| 6 | Voxel mesh of TEAM 10 (2400 cells) | `make_fig06_team10_mesh` | `team10/meshes/` |
| 7 | Mesh refinement near the 0.5 mm air gap (meshes A, B, C) | `make_fig07_airgap_refinement` | `team10/meshes/` |
| 8 | TEAM 10, flux density at the probes S1–S3 | `make_fig08_team10_probes` | `team10/probes/`, `team10/reference_digitized/` |
| 9 | Through-thickness subdivision (3, 6, 10 layers) | `make_fig09_layers` | `team10/meshes/` |
| 10 | Probes S1–S3 for 3, 6, 10 layers | `make_fig10_team10_layers` | `team10/probes/`, `team10/reference_digitized/` |
| 11 | Mixed brick/prism mesh of the laminated ring | `make_fig11_laminated_ring_mesh` | `laminated_ring/meshes/` |
| 12 | Flux linkage of the laminated ring | `make_fig12_laminated_ring_flux` | `laminated_ring/` |
| 13 | Deviation of the mixed meshes from the reference | `make_fig13_laminated_ring_deviation` | `laminated_ring/` |
| 14 | Cumulative energy balance, saturating ring, 10 periods | `make_fig14_ring_energy_balance` | `ring_periodic/` |
| 15 | Dissipated energy | `make_fig15_ring_dissipation` | `ring_periodic/` |
| 16 | Current, Joule power, current error, peak error | `make_fig16_ring_solution` | `ring_periodic/` |
| 17 | Step control and cost | `make_fig17_ring_step_control` | `ring_periodic/` |

Helper files: `maat_setup.m` (paths, plotting defaults), `maat_read.m`, `maat_save.m`, `maat_title.m`,
`team10_helpers.m` (drawing helpers), `laminated_ring_data.m`, `ring_periodic_data.m` (data loaders).

Small tools in `matlab/tools/` (geometry only, no solver):

* `team10_mesh.m` — generates the voxel meshes of TEAM Problem 10 (`team10_mesh('gapfine',6)` gives the 2400-cell mesh of Fig. 6; the CSV files in `data/team10/meshes/` were written with it and checked against the meshes actually used in the simulations);
* `ring_mixed_mesh.m` — generates the mixed brick/prism meshes of the laminated ring (cell polygons);
* `export_material_and_forcing.m` — writes the material table and the excitations in `data/material` and `data/forcing`.

## Data

All files are plain CSV (comma separated, SI units unless the column name says otherwise).
Every sub-folder is described below.

### `data/material/`
* `team10_bh_table.csv` — 27-point B–H table of the TEAM 10 steel: `H_A_per_m`, `B_T`.
* `team10_bh_quadratic.csv` — coefficients `a, b, c` (SI) and `Ms_T` of the law used above the table, `B = μ0 H + a H² + b H + c` for H > 9423 A/m, and `B = μ0 H + Ms` above the vertex H* = −b/2a.

### `data/forcing/`
* `ring_felix_Bz.csv` — applied uniform axial field of the Kettunen–Forsman ring (τ = 10 ms) and FELIX brick (τ = 11.9 ms), B_z = 100 mT (1 − e^(−t/τ)), and its time derivative.
* `team10_coil_current.csv` — coil current of TEAM 10, I(t) = 5.64 A (1 − e^(−t/50 ms)), 162 turns, and ampere-turns.
* The excitation of the periodic test (uniform axial field B_z = 0.1 T sin(2π·50 Hz·t)) is given in `ring_periodic/` description below; the triangular current of the laminated ring is described in Section 3.6 of the paper.

### `data/team10/`
* `meshes/mesh_{A,B,C}_*_6layers.csv`, `meshes/mesh_C_984cells_3layers.csv`, `meshes/mesh_C_4960cells_10layers.csv` — voxel meshes. One row per brick cell, columns `block, cx, cy, cz, dx, dy, dz` (**mm**: centre and edge lengths). Blocks: 1 plate; 2, 3 upper/lower flange of the right channel; 4, 5 upper/lower flange of the left channel; 6, 7 right/left leg. Meshes A (1608 cells), B (1920) and C (2400) differ in the discretization across the 0.5 mm gap (Fig. 7); the 3/6/10-layer meshes (Fig. 9) are refinements of C through the 3.2 mm thickness.
* `probes/probes_*.csv` — computed flux density at the probe surfaces. Columns: `t_ms`, `|B|` at S1, S2, S3 (T), then three current-density probes (MA/m², not used in the paper figures). Files: 6 layers up to 107 ms and up to 25 ms, 3 layers, 10 layers.
* `reference_digitized/` — see "Third-party data" below.

### `data/kettunen/`
* `results/kettunen_ring_rise_h{10,5,4}.csv`, `kettunen_felix_h{12.7,6.35}.csv` — PEEC results: `t_ms`, total current (A), ohmic power (W) for the cubic mesh of side h (mm).
* `reference_digitized/` — see below.

### `data/ring_ph_vs_exact/`
* `ring_ph_h10_dtmax2e-05_compare.csv` — ring, h = 10 mm, PH solver with maximum step 20 µs and exact solution of the discrete linear problem (spectral): `t_ms`, `I_PH`, `P_PH`, `I_exact`, `P_exact`.

### `data/laminated_ring/`
* `gd2004_ref_lin_n0_n2.csv` — reference flux linkage of the laminated ring (homogenized model with the lumped lamination models of order n = 0 and n = 2, 50/250/500/1000/2000 Hz, triangular current), normalized by the static flux linkage: `f_Hz, n, t_over_T, flux_over_static_peak`. It is a semi-analytical solution (radial quadrature, backward Euler with T/100) of the homogenized model; the curves reproduce Fig. 4 of Gyselinck & Dular (2004).
* `meshes/mixed_h{3,2,1.5,1}_na64.csv` — mixed meshes (2-D polygons of the cross-section, extruded over the 10.4 mm height): `cell, is_brick, vertex, x_mm, y_mm`. `is_brick = 1` for the uncut bricks, 0 for the prisms that replace the bricks cut by the inner/outer chord polygons (64 sides, vertices on the circles r = 40 mm and r = 50 mm).
* `curves_mixed_h*.csv` — flux linkage of the PEEC solution on each mixed mesh, `f_Hz, t_over_T, lambda_over_Ifl_static` (normalized by the exact static flux linkage of the homogenized ring).
* `summary_mixed_meshes.csv` — number of cells, bricks, prisms and static flux linkage over the exact value for each mesh.

### `data/ring_periodic/`  (periodic test of the saturating ring, Section 3.7)
Ring of inner radius 30 mm, outer radius 60 mm, thickness 20 mm, σ = 10⁵ S/m, 160 cubic cells of side 10 mm; reversible saturating law `M(H) = (2 Js/πμ0) arctan(H/Hc)` with Js = 0.3 T, μr0 = 100; uniform axial field `B_z = 0.1 T · sin(2π 50 Hz t)`, ten periods from rest (T = 20 ms).
* `ring_per_ref.csv` — reference (ode15s, rel. tol. 1e-8, sampled 1600 times per period): `t_ms, I_A, D_J, …` (D = cumulative dissipated energy).
* `ring_per_run01.csv … run10.csv` — the ten runs listed in `ring_per_names.txt` (1–3 PH fixed T/40, T/80 and Newton rule; 4–6 PH with step doubling 1e-2, 1e-3, 1e-4; 7–10 Gear-2 T/40…T/320). Columns: `t_ms, I_A, Pjoule_W, D_J, cumulative_balance_residual_J, dt_ms, Mz, eI, eD`, with `eI = |I−I_ref|/I_pk`, `eD = |D−D_ref|/D_ref`.
* `ring_per_stats.csv` — solves, rejected steps, wall time, balance residual and errors of each run (Table 9 of the paper).

### Third-party data (digitized curves)
`data/team10/reference_digitized/` and `data/kettunen/reference_digitized/` contain curves **digitized from published figures**, used only for comparison and credited here to their authors:

* Kettunen & Forsman, *IEE Proc.-Sci. Meas. Technol.* 143 (1996) 91–98 — current and power of the ring and FELIX brick (`paper_*.csv`);
* Nakata & Fujiwara, *COMPEL* 9 (1990) 181–190 — measured flux density B1–B3 of TEAM Problem 10 (`nakata_B*_exp_digitized.csv`; the extra columns of these files are the finite-element curves of the same figure and are not used);
* Albanese, Hantila & Rubinacci, *IEEE Trans. Magn.* 32 (1996) 784–787 — numerical solution at S1 (`ahr96_S1_numerical_markers_digitized.csv`);
* Çaldichoury & L'Eplattenier, LS-DYNA validation case EM-VAL-6.1 (LSTC, 2012) — flux density with 8 elements through the thickness (`lsdyna_team10_B*_8elem_digitized.csv`).

The digitization has the accuracy of the reading of the original plots. If you reuse these curves please cite the original works; the repository license does not extend to them.

## What is not included

* The solver (assembly of the PEEC matrices, time integrators, Newton iteration) and the scripts that run the simulations.
* The data of the tables of the paper other than Table 9 (`ring_per_stats.csv`) and the static probe values.

## Differences with the figures of the paper

The figures of the paper were drawn with another plotting library; the MATLAB versions contain the same data but differ in fonts, line widths, legend placement and minor annotations.

## License

* Scripts (`matlab/`): MIT License (see `LICENSE`).
* Data produced by the author (meshes, excitations, results): Creative Commons Attribution 4.0 (CC BY 4.0), see `LICENSE-DATA.md`.
* Digitized third-party curves: see above; they remain subject to the rights of the original publications.

## How to cite

If you use these data, please cite the paper above (see `CITATION.cff`).
