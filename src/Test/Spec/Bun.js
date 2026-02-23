import { describe, test, afterAll } from "bun:test";

export const bunDescribe = (name) => (body) => () => {
  describe(name, () => body());
};

export const bunTest = (name) => (mkPromise) => () => {
  test(name, () => mkPromise());
};

export const bunTestOnly = (name) => (mkPromise) => () => {
  test.only(name, () => mkPromise());
};

export const bunSkip = (name) => () => {
  test.skip(name, () => {});
};

export const bunAfterAll = (mkPromise) => () => {
  afterAll(() => mkPromise());
};
