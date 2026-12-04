import LeanVerify.Correctness
namespace LeanVerify
def hybridaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hybridaMint hybridaInit 2 (2 * hybridaUnitCostWei)).isSome = true := by decide
example : hybridaMint { hybridaInit with locked := 2 } 1 hybridaUnitCostWei = none := by decide
example : hybridaAcceptOwner hybridaInit 0 = none := by decide
end LeanVerify
