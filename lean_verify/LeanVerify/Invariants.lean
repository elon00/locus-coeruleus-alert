import LeanVerify.Transitions
namespace LeanVerify
def locus_coeruleus_alertSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= locus_coeruleus_alertMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
