import LeanVerify.Correctness
namespace LeanVerify
def niels_bohr_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (niels_bohr_aiMint niels_bohr_aiInit 2 (2 * niels_bohr_aiUnitCostWei)).isSome = true := by decide
example : niels_bohr_aiMint { niels_bohr_aiInit with locked := 2 } 1 niels_bohr_aiUnitCostWei = none := by decide
example : niels_bohr_aiAcceptOwner niels_bohr_aiInit 0 = none := by decide
end LeanVerify
