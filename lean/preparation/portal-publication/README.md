# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is one third the sharp Hellinger separation coefficient for complete multiqubit stabilizer measurements?

## Original statement

    For every integer $n\ge 2$, does the complete $n$-qubit stabilizer measurement $\mathcal M_n$ satisfy
    \[
    \kappa(\mathcal M_n)=\frac13,\qquad
    \kappa(\mathcal M_n)=\inf_{\rho\ne\sigma}\frac{H^2(p_\rho,p_\sigma)}{\epsilon(\rho,\sigma)},
    \]
    where the infimum ranges over distinct pure states? Proposition Six and Equation Sixty give $\kappa(\mathcal M_n)\le 1/3$. The missing direction is the uniform lower bound
    \[
    H^2(p_\rho,p_\sigma)\ge \frac13\,\epsilon(\rho,\sigma)
    \]
    for every pair of pure states in each such dimension. A pair with a smaller ratio in any one dimension would give a negative answer.
    
    For one qubit the equality follows from Proposition Twelve and the coincidence of the extremal three-design and stabilizer measurements in Figure Seven. For $d=4,8$, the authors' numerical searches found ratios above $1/3$ that approach it at small infidelity. The question concerns global separation at arbitrary infidelity for the complete measurement in each dimension.

## Source or original work

    Zhiyao Yang, Bowen Xiao and Huangjun Zhu, Sharp Uniform Fisher Information Bounds from Projective Designs, arXiv:2611.17288v1, 12 November 2026. Printed page twelve, Section Five, subsection A, the paragraph on Figure Seven following Equation Sixty-Five.

## Definitions and assumptions

    Set $d=2^n$ and $\mathcal H=(\mathbb C^2)^{\otimes n}$. Let $\mathrm{Stab}_n$ be the set of distinct rank-one stabilizer projectors on $\mathcal H$, identifying kets that differ by global phase. These projectors are the Clifford orbit of the projector onto the all-zero computational ket. Equivalently, they are the one-dimensional joint eigenspace projectors of maximal commuting Pauli subgroups. Put $N_n=|\mathrm{Stab}_n|$. The complete measurement has one outcome per $\phi\in\mathrm{Stab}_n$ with effect $E_\phi=d\phi/N_n$.
    
    A pure state is a projector $\rho=|\psi\rangle\langle\psi|$ for a unit ket $|\psi\rangle$. For pure states $\rho,\sigma$, define Born probabilities, infidelity and squared Hellinger distance by
    \[
    \begin{aligned}
    p_\rho(\phi)&=\operatorname{tr}(E_\phi\rho),\\
    \epsilon(\rho,\sigma)&=1-\operatorname{tr}(\rho\sigma),\\
    H^2(p_\rho,p_\sigma)&=\sum_{\phi\in\mathrm{Stab}_n}
       \bigl(\sqrt{p_\rho(\phi)}-\sqrt{p_\sigma(\phi)}\bigr)^2.
    \end{aligned}
    \]
    This is the convention without a factor of one half. The distinctness of the pure states ensures a positive denominator.
