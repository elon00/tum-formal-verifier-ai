import LeanVerify.Correctness
namespace LeanVerify
def tum_formal_verifier_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_formal_verifier_aiMint tum_formal_verifier_aiInit 2 (2 * tum_formal_verifier_aiUnitCostWei)).isSome = true := by decide
example : tum_formal_verifier_aiMint { tum_formal_verifier_aiInit with locked := 2 } 1 tum_formal_verifier_aiUnitCostWei = none := by decide
example : tum_formal_verifier_aiAcceptOwner tum_formal_verifier_aiInit 0 = none := by decide
end LeanVerify
