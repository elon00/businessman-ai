import LeanVerify.Invariants
namespace LeanVerify
theorem businessman_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : businessman_aiMint st amt val = none := by
  simp [businessman_aiMint, hLock]

theorem businessman_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * businessman_aiUnitCostWei) : businessman_aiMint st amt val = none := by
  unfold businessman_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem businessman_ai_zero_owner_rejected (st : ContractState) :
    businessman_aiAcceptOwner st 0 = none := by
  simp [businessman_aiAcceptOwner]
end LeanVerify
