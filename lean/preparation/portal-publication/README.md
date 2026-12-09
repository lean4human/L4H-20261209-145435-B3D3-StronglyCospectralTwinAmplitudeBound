# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A return-amplitude bound for sedentary strongly cospectral twins (Meagher–Monterde–Nguyen)

## Original statement

    Let \(A\) be the adjacency matrix of a finite simple graph and \(U(t)=\exp(itA)\). Let \(u,v\) be distinct strongly cospectral twins. Put \(\theta=-1\) if \(u\) and \(v\) are adjacent, and \(\theta=0\) otherwise. Let \(J\) be the set of distinct eigenvalues \(\lambda\ne\theta\) for which \(a_\lambda=(E_\lambda)_{uu}>0\), with \(E_\lambda\) the orthogonal projector onto the full \(\lambda\)-eigenspace of \(A\).
    
    Show that \(U(t)_{uu}=U(t)_{vv}\) for every real \(t\) and that \(u\) is sedentary if and only if there is an integer family \((\ell_\lambda)_{\lambda\in J}\) with
    \[
    \sum_{\lambda\in J}\ell_\lambda(\lambda-\theta)=0,\qquad
    \sum_{\lambda\in J}\ell_\lambda\ \text{odd}.
    \]
    For every such family, show that \(D(\ell)=\sum_{\lambda\in J}\ell_\lambda^2/a_\lambda>0\) and that for every real \(t\),
    \[
    |U(t)_{uu}|=|U(t)_{vv}|\ge \frac{2}{D(\ell)}.
    \]

## Source or original work

    Karen Meagher, Hermie Monterde, and Tung T. Nguyen, Sedentariness in Cayley graphs, arXiv:2611.00567v1 (31 October 2026), DOI 10.48550/arXiv.2611.00567. §9, second research question, printed and PDF p. 27.

## Definitions and assumptions

    Twin vertices have the same neighbors outside \(\{u,v\}\). Strong cospectrality means that for every eigenvalue \(\lambda\), \(E_\lambda\mathbf e_u=\pm E_\lambda\mathbf e_v\), with the sign allowed to depend on \(\lambda\) and \(\mathbf e_x\) the coordinate vector at \(x\). A vertex \(u\) is sedentary if there exists \(C>0\) such that \(|U(t)_{uu}|\ge C\) for every \(t>0\).
