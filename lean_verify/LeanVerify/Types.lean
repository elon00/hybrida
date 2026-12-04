-- Grounded in hybrida (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hybridaUnitCostWei : Nat := 1
def hybridaMaxCap : Nat := 10000
def hybridaDecimals : Nat := 9
inductive HybridaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
