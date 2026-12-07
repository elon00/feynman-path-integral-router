import LeanVerify.Correctness
namespace LeanVerify
def feynman_path_integral_routerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (feynman_path_integral_routerMint feynman_path_integral_routerInit 2 (2 * feynman_path_integral_routerUnitCostWei)).isSome = true := by decide
example : feynman_path_integral_routerMint { feynman_path_integral_routerInit with locked := 2 } 1 feynman_path_integral_routerUnitCostWei = none := by decide
example : feynman_path_integral_routerAcceptOwner feynman_path_integral_routerInit 0 = none := by decide
end LeanVerify
