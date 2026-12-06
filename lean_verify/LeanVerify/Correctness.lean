import LeanVerify.Security
namespace LeanVerify
theorem feynman_path_integral_router_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : feynman_path_integral_routerMint st amt val = some st') :
    st'.totalSupply <= feynman_path_integral_routerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold feynman_path_integral_routerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem feynman_path_integral_router_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : feynman_path_integral_routerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold feynman_path_integral_routerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
