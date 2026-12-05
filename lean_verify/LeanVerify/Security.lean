import LeanVerify.Invariants
namespace LeanVerify
theorem alexandr_wang_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : alexandr_wang_aiMint st amt val = none := by
  simp [alexandr_wang_aiMint, hLock]

theorem alexandr_wang_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * alexandr_wang_aiUnitCostWei) : alexandr_wang_aiMint st amt val = none := by
  unfold alexandr_wang_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem alexandr_wang_ai_zero_owner_rejected (st : ContractState) :
    alexandr_wang_aiAcceptOwner st 0 = none := by
  simp [alexandr_wang_aiAcceptOwner]
end LeanVerify
