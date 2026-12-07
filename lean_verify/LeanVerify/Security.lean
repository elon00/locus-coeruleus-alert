import LeanVerify.Invariants
namespace LeanVerify
theorem locus_coeruleus_alert_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : locus_coeruleus_alertMint st amt val = none := by
  simp [locus_coeruleus_alertMint, hLock]

theorem locus_coeruleus_alert_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * locus_coeruleus_alertUnitCostWei) : locus_coeruleus_alertMint st amt val = none := by
  unfold locus_coeruleus_alertMint
  simp [Nat.not_le_of_lt hUnder]

theorem locus_coeruleus_alert_zero_owner_rejected (st : ContractState) :
    locus_coeruleus_alertAcceptOwner st 0 = none := by
  simp [locus_coeruleus_alertAcceptOwner]
end LeanVerify
