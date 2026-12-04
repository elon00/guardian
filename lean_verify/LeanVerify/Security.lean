import LeanVerify.Invariants
namespace LeanVerify
theorem guardian_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : guardianMint st amt val = none := by
  simp [guardianMint, hLock]

theorem guardian_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * guardianUnitCostWei) : guardianMint st amt val = none := by
  unfold guardianMint
  simp [Nat.not_le_of_lt hUnder]

theorem guardian_zero_owner_rejected (st : ContractState) :
    guardianAcceptOwner st 0 = none := by
  simp [guardianAcceptOwner]
end LeanVerify
