import LeanVerify.Security
namespace LeanVerify
theorem locus_coeruleus_alert_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : locus_coeruleus_alertMint st amt val = some st') :
    st'.totalSupply <= locus_coeruleus_alertMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold locus_coeruleus_alertMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem locus_coeruleus_alert_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : locus_coeruleus_alertMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold locus_coeruleus_alertMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
