import LeanVerify.State
namespace LeanVerify
def locus_coeruleus_alertMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * locus_coeruleus_alertUnitCostWei then none
  else if st.totalSupply + amount > locus_coeruleus_alertMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def locus_coeruleus_alertAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
