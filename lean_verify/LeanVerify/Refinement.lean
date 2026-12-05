import LeanVerify.Correctness
namespace LeanVerify
def mirage_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mirage_gateMint mirage_gateInit 2 (2 * mirage_gateUnitCostWei)).isSome = true := by decide
example : mirage_gateMint { mirage_gateInit with locked := 2 } 1 mirage_gateUnitCostWei = none := by decide
example : mirage_gateAcceptOwner mirage_gateInit 0 = none := by decide
end LeanVerify
