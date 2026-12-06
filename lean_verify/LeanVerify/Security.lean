import LeanVerify.Invariants
namespace LeanVerify
theorem niels_bohr_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : niels_bohr_aiMint st amt val = none := by
  simp [niels_bohr_aiMint, hLock]

theorem niels_bohr_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * niels_bohr_aiUnitCostWei) : niels_bohr_aiMint st amt val = none := by
  unfold niels_bohr_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem niels_bohr_ai_zero_owner_rejected (st : ContractState) :
    niels_bohr_aiAcceptOwner st 0 = none := by
  simp [niels_bohr_aiAcceptOwner]
end LeanVerify
