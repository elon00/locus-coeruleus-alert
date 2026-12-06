import LeanVerify.Correctness
namespace LeanVerify
def locus_coeruleus_alertInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (locus_coeruleus_alertMint locus_coeruleus_alertInit 2 (2 * locus_coeruleus_alertUnitCostWei)).isSome = true := by decide
example : locus_coeruleus_alertMint { locus_coeruleus_alertInit with locked := 2 } 1 locus_coeruleus_alertUnitCostWei = none := by decide
example : locus_coeruleus_alertAcceptOwner locus_coeruleus_alertInit 0 = none := by decide
end LeanVerify
