import LeanVerify.Invariants
namespace LeanVerify
theorem feynman_path_integral_router_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : feynman_path_integral_routerMint st amt val = none := by
  simp [feynman_path_integral_routerMint, hLock]

theorem feynman_path_integral_router_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * feynman_path_integral_routerUnitCostWei) : feynman_path_integral_routerMint st amt val = none := by
  unfold feynman_path_integral_routerMint
  simp [Nat.not_le_of_lt hUnder]

theorem feynman_path_integral_router_zero_owner_rejected (st : ContractState) :
    feynman_path_integral_routerAcceptOwner st 0 = none := by
  simp [feynman_path_integral_routerAcceptOwner]
end LeanVerify
