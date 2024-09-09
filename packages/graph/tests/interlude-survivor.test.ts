import {
  assert,
  describe,
  test,
  clearStore,
  beforeAll,
  afterAll
} from "matchstick-as/assembly/index"
import { BigInt, Address, Bytes } from "@graphprotocol/graph-ts"
import { PriceChangeEvent } from "../generated/schema"
import { PriceChangeEvent as PriceChangeEventEvent } from "../generated/InterludeSurvivor/InterludeSurvivor"
import { handlePriceChangeEvent } from "../src/interlude-survivor"
import { createPriceChangeEventEvent } from "./interlude-survivor-utils"

// Tests structure (matchstick-as >=0.5.0)
// https://thegraph.com/docs/en/developer/matchstick/#tests-structure-0-5-0

describe("Describe entity assertions", () => {
  beforeAll(() => {
    let previousPrice = BigInt.fromI32(234)
    let newPrice = BigInt.fromI32(234)
    let lordsPrice = BigInt.fromI32(234)
    let changer = Address.fromString(
      "0x0000000000000000000000000000000000000001"
    )
    let newPriceChangeEventEvent = createPriceChangeEventEvent(
      previousPrice,
      newPrice,
      lordsPrice,
      changer
    )
    handlePriceChangeEvent(newPriceChangeEventEvent)
  })

  afterAll(() => {
    clearStore()
  })

  // For more test scenarios, see:
  // https://thegraph.com/docs/en/developer/matchstick/#write-a-unit-test

  test("PriceChangeEvent created and stored", () => {
    assert.entityCount("PriceChangeEvent", 1)

    // 0xa16081f360e3847006db660bae1c6d1b2e17ec2a is the default address used in newMockEvent() function
    assert.fieldEquals(
      "PriceChangeEvent",
      "0xa16081f360e3847006db660bae1c6d1b2e17ec2a-1",
      "previousPrice",
      "234"
    )
    assert.fieldEquals(
      "PriceChangeEvent",
      "0xa16081f360e3847006db660bae1c6d1b2e17ec2a-1",
      "newPrice",
      "234"
    )
    assert.fieldEquals(
      "PriceChangeEvent",
      "0xa16081f360e3847006db660bae1c6d1b2e17ec2a-1",
      "lordsPrice",
      "234"
    )
    assert.fieldEquals(
      "PriceChangeEvent",
      "0xa16081f360e3847006db660bae1c6d1b2e17ec2a-1",
      "changer",
      "0x0000000000000000000000000000000000000001"
    )

    // More assert options:
    // https://thegraph.com/docs/en/developer/matchstick/#asserts
  })
})
