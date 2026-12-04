import LeanVerify.Invariants
namespace LeanVerify
theorem hybrida_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hybridaMint st amt val = none := by
  simp [hybridaMint, hLock]

theorem hybrida_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hybridaUnitCostWei) : hybridaMint st amt val = none := by
  unfold hybridaMint
  simp [Nat.not_le_of_lt hUnder]

theorem hybrida_zero_owner_rejected (st : ContractState) :
    hybridaAcceptOwner st 0 = none := by
  simp [hybridaAcceptOwner]
end LeanVerify
