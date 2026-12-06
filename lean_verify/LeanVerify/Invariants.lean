import LeanVerify.Transitions
namespace LeanVerify
def portugal_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= portugal_sovereign_aiQuotaCap
end LeanVerify
