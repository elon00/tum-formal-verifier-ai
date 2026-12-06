import LeanVerify.Invariants
namespace LeanVerify
theorem tum_formal_verifier_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_formal_verifier_aiMint st amt val = none := by
  simp [tum_formal_verifier_aiMint, hLock]

theorem tum_formal_verifier_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_formal_verifier_aiUnitCostWei) : tum_formal_verifier_aiMint st amt val = none := by
  unfold tum_formal_verifier_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_formal_verifier_ai_zero_owner_rejected (st : ContractState) :
    tum_formal_verifier_aiAcceptOwner st 0 = none := by
  simp [tum_formal_verifier_aiAcceptOwner]
end LeanVerify
