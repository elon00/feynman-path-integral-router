-- Grounded in feynman-path-integral-router (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def feynman_path_integral_routerUnitCostWei : Nat := 100000
def feynman_path_integral_routerMaxCap : Nat := 10000
def feynman_path_integral_routerDecimals : Nat := 18
inductive FeynmanPathIntegralRouterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
