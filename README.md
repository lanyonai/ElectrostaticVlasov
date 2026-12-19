# Electrostatic Vlasov Equation for Phase Space Kinetics with Lanyon

## Highlights

* End-to-end formally verified solvers (with proofs transpiled into both Lean and Rocq) for the electrostatic Vlasov equation (collisionless Boltzmann equation for the one-particle distribution function in phase space, coupled to a fixed electrostatic potential), in 1x1v, 1x2v, 1x3v, 2x2v, 2x3v, and 3x3v (i.e. from 2D phase space with 1 configuration space dimension and 1 velocity space dimension, to full 6D phase space with 3 configuration space dimensions and 3 velocity space dimensions), using second-order finite volume algorithms, p=1 (second-order) discontinuous Galerkin algorithms, and p=2 (third-order) discontinuous Galerkin algorithms.
* **Took ~123 seconds for Lanyon to generate everything**.
  * ~10 seconds for the electrostatic Vlasov equation in 1x1v, ~15 seconds for the electrostatic Vlasov equation in 1x2v, ~21 seconds for the electrostatic Vlasov equation in 1x3v, ~17 seconds for the electrostatic Vlasov equation in 2x2v, ~32 seconds for the electrostatic Vlasov equation in 2x3v, and ~28 seconds for the electrostatic Vlasov equation in 3x3v.
* Proofs transpile to **26,556 lines of Lean 4 code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 1,452 for the electrostatic Vlasov equation in 1x1v, 2,570 for the electrostatic Vlasov equation in 1x2v, 4,062 for the electrostatic Vlasov equation in 1x3v, 3,396 for the electrostatic Vlasov equation in 2x2v, 5,109 for the electrostatic Vlasov equation in 2x3v, 6,222 for the electrostatic Vlasov equation in 3x3v.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,688 for the electrostatic Vlasov equation in 1x1v.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 2,057 for the electrostatic Vlasov equation in 1x1v.
* Alternatively, proofs transpile to **32,428 lines of Rocq code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 1,826 for the electrostatic Vlasov equation in 1x1v, 3,204 for the electrostatic Vlasov equation in 1x2v, 5,044 for the electrostatic Vlasov equation in 1x3v, 4,210 for the electrostatic Vlasov equation in 2x2v, 6,315 for the electrostatic Vlasov equation in 2x3v, 7,652 for the electrostatic Vlasov equation in 3x3v.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,904 for the electrostatic Vlasov equation in 1x1v.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 2,273 for the electrostatic Vlasov equation in 1x1v.
* **1,256 total definitions** (across both Lean and Rocq) and **928 total theorems**.
* **19,001 lines of formally verified C code**.
  * With second-order finite volume algorithms: 1,155 for the electrostatic Vlasov equation in 1x1v, 1,889 for the electrostatic Vlasov equation in 1x2v, 2,795 for the electrostatic Vlasov equation in 1x3v, 2,498 for the electrostatic Vlasov equation in 2x2v, 3,522 for the electrostatic Vlasov equation in 2x3v, and 4,297 for the electrostatic Vlasov equation in 3x3v.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,296 for the electrostatic Vlasov equation in 1x1v.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 1,549 for the electrostatic Vlasov equation in 1x1v.

## Further Details

The most general form of the electrostatic Vlasov equation for a single (charged) particle species ${\alpha}$ is:

$$ \frac{\partial f_{\alpha}}{\partial t} + \mathbf{v}_{\alpha} \cdot \frac{\partial f_{\alpha}}{\partial \mathbf{x}} + \frac{q_{\alpha} \mathbf{E}}{m_{\alpha}} \cdot \frac{\partial f_{\alpha}}{\partial \mathbf{v}} = 0 $$

for one-particle distribution function ${f_{\alpha}}$, configuration space coordinates ${\mathbf{x}}$, velocity space coordinates ${\mathbf{v}}$, particle charge ${q_{\alpha}}$, particle mass ${m_{\alpha}}$, and electric field ${\mathbf{E}}$. This is often made self-consistent by coupling to the Poisson equation:

$$ \nabla^2 \phi + \frac{\rho}{\varepsilon} = 0 $$

for electrostatic potential ${\phi}$, electric charge density ${\rho}$, and electric permittivity ${\varepsilon}$, to obtain the *Vlasov-Poisson system*. In this particular case, however, we consider a fixed electrostatic potential only, and leave rigorous investigation of the full Vlasov-Poisson system for a future Lanyon research note!

![Phase space plot of a double potential well problem for the 1x1v electrostatic Vlasov equation](final_phase_space.png)