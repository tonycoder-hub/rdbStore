/*
 * Copyright (2024) Bytedance Ltd. and/or its affiliates
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { describe, beforeAll, beforeEach, afterEach, afterAll, it, expect } from '@ohos/hypium';
import {
  BigIntStrConvertor,
  integerColumnAsBigInt,
  isIntegerBigIntConvertor
} from '../main/ets/decoration/Column';
import { ColumnType } from '../main/ets/decoration/ColumnType';

const UNSAFE_INTEGER = '112233445566778899';
const UNSAFE_INTEGER_AS_NUMBER = '112233445566778900';

function mapIntegerBigIntStrQueryValue(rawFromGetString: string): string {
  const convertor = new BigIntStrConvertor();
  const dbValue = integerColumnAsBigInt(rawFromGetString);
  return convertor.convertToEntityProperty(dbValue);
}

export default function localUnitTest() {
  describe('localUnitTest', () => {
    // Defines a test suite. Two parameters are supported: test suite name and test suite function.
    beforeAll(() => {
      // Presets an action, which is performed only once before all test cases of the test suite start.
      // This API supports only one parameter: preset action function.
    });
    beforeEach(() => {
      // Presets an action, which is performed before each unit test case starts.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: preset action function.
    });
    afterEach(() => {
      // Presets a clear action, which is performed after each unit test case ends.
      // The number of execution times is the same as the number of test cases defined by **it**.
      // This API supports only one parameter: clear action function.
    });
    afterAll(() => {
      // Presets a clear action, which is performed after all test cases of the test suite end.
      // This API supports only one parameter: clear action function.
    });
    it('assertContain', 0, () => {
      // Defines a test case. This API supports three parameters: test case name, filter parameter, and test case function.
      let a = 'abc';
      let b = 'b';
      // Defines a variety of assertion methods, which are used to declare expected boolean conditions.
      expect(a).assertContain(b);
      expect(a).assertEqual(a);
    });

    it('BigIntStrConvertor_integer_112233445566778899_roundTrip', 0, () => {
      const convertor = new BigIntStrConvertor();

      // JS number is the broken query path (getRow() / Number())
      expect(Number(UNSAFE_INTEGER).toString()).assertEqual(UNSAFE_INTEGER_AS_NUMBER);

      // INTEGER + BigIntStrConvertor is the precision-preserving mapping
      expect(isIntegerBigIntConvertor(ColumnType.INTEGER, BigIntStrConvertor)).assertTrue();
      expect(isIntegerBigIntConvertor(ColumnType.TEXT, BigIntStrConvertor)).assertFalse();
      expect(isIntegerBigIntConvertor(ColumnType.INTEGER, undefined)).assertFalse();

      // Query path: ResultSet.getString → bigint → entity string
      const queried = mapIntegerBigIntStrQueryValue(UNSAFE_INTEGER);
      expect(queried).assertEqual(UNSAFE_INTEGER);
      expect(integerColumnAsBigInt(UNSAFE_INTEGER).toString()).assertEqual(UNSAFE_INTEGER);

      // Convertor write / read without going through Number
      const dbValue = convertor.convertToDatabaseValue(UNSAFE_INTEGER);
      expect(dbValue.toString()).assertEqual(UNSAFE_INTEGER);
      expect(convertor.convertToEntityProperty(dbValue)).assertEqual(UNSAFE_INTEGER);
    });
  });
}