import {
  assert,
  describe,
  test,
  clearStore,
  beforeAll,
  afterAll
} from "matchstick-as/assembly/index"

// Tests structure (matchstick-as >=0.5.0)
// https://thegraph.com/docs/en/developer/matchstick/#tests-structure-0-5-0

describe("Describe entity assertions", () => {
  beforeAll(() => {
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
