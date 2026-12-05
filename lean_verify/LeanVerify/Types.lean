-- Grounded in shine (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shineUnitCostWei : Nat := 1
def shineMaxCap : Nat := 10000
def shineDecimals : Nat := 9
inductive ShineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
