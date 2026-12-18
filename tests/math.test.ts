import { describe, expect, it } from "vitest";
import { add } from "../src/math.js";

describe("BasicAddition", () => {
  it("adds positive integers", () => {
    expect(add(2, 3)).toBe(5);
  });

  it("adds negative and fractional numbers", () => {
    expect(add(-2, 3)).toBe(1);
    expect(add(1.5, 2.25)).toBe(3.75);
  });
});
