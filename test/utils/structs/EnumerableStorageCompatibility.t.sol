// SPDX-License-Identifier: MIT
// This file was procedurally generated from scripts/generate/templates/EnumerableStorageCompatibility.t.sol.eta.

pragma solidity ^0.8.31;

import {Test} from "forge-std/Test.sol";
import {Math} from "@openzeppelin/contracts/utils/math/Math.sol";
import {EnumerableSet} from "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";
import {EnumerableMap} from "@openzeppelin/contracts/utils/structs/EnumerableMap.sol";
import {EnumerableSetV5} from "./legacy/EnumerableSetV5.sol";
import {EnumerableMapV5} from "./legacy/EnumerableMapV5.sol";

/**
 * Checks that the structs of EnumerableSet and EnumerableMap keep the storage layout of v5: a struct populated with
 * the v5 library must be read identically by the current library, and the other way around after the current library
 * modifies it. Each test aliases a v5 struct and a current struct to the same storage slot.
 */
contract EnumerableStorageCompatibilityTest is Test {
    using EnumerableSet for *;
    using EnumerableMap for *;
    using EnumerableSetV5 for *;
    using EnumerableMapV5 for *;

    EnumerableSetV5.Bytes32Set private _bytes32Set;

    function testFuzzBytes32Set(bytes32[] memory values, bytes32 extra, uint256 seed) public {
        EnumerableSetV5.Bytes32Set storage oldSet = _bytes32Set;
        EnumerableSet.Bytes32Set storage newSet;
        assembly ("memory-safe") {
            newSet.slot := oldSet.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < values.length; ++i) oldSet.add(values[i]);
        _check(oldSet, newSet);

        // modified by the current version, read by both
        if (newSet.length() > 0) newSet.removeAt(seed % newSet.length());
        newSet.add(extra);
        _check(oldSet, newSet);
    }

    function _check(EnumerableSetV5.Bytes32Set storage oldSet, EnumerableSet.Bytes32Set storage newSet) private view {
        assertEq(newSet.length(), oldSet.length());
        for (uint256 i = 0; i < oldSet.length(); ++i) {
            assertEq(newSet.pos(i), oldSet.pos(i));
            assertTrue(newSet.contains(oldSet.pos(i)));
            assertTrue(oldSet.contains(newSet.pos(i)));
        }
    }

    EnumerableSetV5.Bytes4Set private _bytes4Set;

    function testFuzzBytes4Set(bytes4[] memory values, bytes4 extra, uint256 seed) public {
        EnumerableSetV5.Bytes4Set storage oldSet = _bytes4Set;
        EnumerableSet.Bytes4Set storage newSet;
        assembly ("memory-safe") {
            newSet.slot := oldSet.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < values.length; ++i) oldSet.add(values[i]);
        _check(oldSet, newSet);

        // modified by the current version, read by both
        if (newSet.length() > 0) newSet.removeAt(seed % newSet.length());
        newSet.add(extra);
        _check(oldSet, newSet);
    }

    function _check(EnumerableSetV5.Bytes4Set storage oldSet, EnumerableSet.Bytes4Set storage newSet) private view {
        assertEq(newSet.length(), oldSet.length());
        for (uint256 i = 0; i < oldSet.length(); ++i) {
            assertEq(bytes32(newSet.pos(i)), bytes32(oldSet.pos(i)));
            assertTrue(newSet.contains(oldSet.pos(i)));
            assertTrue(oldSet.contains(newSet.pos(i)));
        }
    }

    EnumerableSetV5.AddressSet private _addressSet;

    function testFuzzAddressSet(address[] memory values, address extra, uint256 seed) public {
        EnumerableSetV5.AddressSet storage oldSet = _addressSet;
        EnumerableSet.AddressSet storage newSet;
        assembly ("memory-safe") {
            newSet.slot := oldSet.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < values.length; ++i) oldSet.add(values[i]);
        _check(oldSet, newSet);

        // modified by the current version, read by both
        if (newSet.length() > 0) newSet.removeAt(seed % newSet.length());
        newSet.add(extra);
        _check(oldSet, newSet);
    }

    function _check(EnumerableSetV5.AddressSet storage oldSet, EnumerableSet.AddressSet storage newSet) private view {
        assertEq(newSet.length(), oldSet.length());
        for (uint256 i = 0; i < oldSet.length(); ++i) {
            assertEq(newSet.pos(i), oldSet.pos(i));
            assertTrue(newSet.contains(oldSet.pos(i)));
            assertTrue(oldSet.contains(newSet.pos(i)));
        }
    }

    EnumerableSetV5.UintSet private _uintSet;

    function testFuzzUintSet(uint256[] memory values, uint256 extra, uint256 seed) public {
        EnumerableSetV5.UintSet storage oldSet = _uintSet;
        EnumerableSet.UintSet storage newSet;
        assembly ("memory-safe") {
            newSet.slot := oldSet.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < values.length; ++i) oldSet.add(values[i]);
        _check(oldSet, newSet);

        // modified by the current version, read by both
        if (newSet.length() > 0) newSet.removeAt(seed % newSet.length());
        newSet.add(extra);
        _check(oldSet, newSet);
    }

    function _check(EnumerableSetV5.UintSet storage oldSet, EnumerableSet.UintSet storage newSet) private view {
        assertEq(newSet.length(), oldSet.length());
        for (uint256 i = 0; i < oldSet.length(); ++i) {
            assertEq(newSet.pos(i), oldSet.pos(i));
            assertTrue(newSet.contains(oldSet.pos(i)));
            assertTrue(oldSet.contains(newSet.pos(i)));
        }
    }

    EnumerableSetV5.StringSet private _stringSet;

    function testFuzzStringSet(string[] memory values, string memory extra, uint256 seed) public {
        EnumerableSetV5.StringSet storage oldSet = _stringSet;
        EnumerableSet.StringSet storage newSet;
        assembly ("memory-safe") {
            newSet.slot := oldSet.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < values.length; ++i) oldSet.add(values[i]);
        _check(oldSet, newSet);

        // modified by the current version, read by both
        if (newSet.length() > 0) newSet.removeAt(seed % newSet.length());
        newSet.add(extra);
        _check(oldSet, newSet);
    }

    function _check(EnumerableSetV5.StringSet storage oldSet, EnumerableSet.StringSet storage newSet) private view {
        assertEq(newSet.length(), oldSet.length());
        for (uint256 i = 0; i < oldSet.length(); ++i) {
            assertEq(newSet.pos(i), oldSet.pos(i));
            assertTrue(newSet.contains(oldSet.pos(i)));
            assertTrue(oldSet.contains(newSet.pos(i)));
        }
    }

    EnumerableSetV5.BytesSet private _bytesSet;

    function testFuzzBytesSet(bytes[] memory values, bytes memory extra, uint256 seed) public {
        EnumerableSetV5.BytesSet storage oldSet = _bytesSet;
        EnumerableSet.BytesSet storage newSet;
        assembly ("memory-safe") {
            newSet.slot := oldSet.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < values.length; ++i) oldSet.add(values[i]);
        _check(oldSet, newSet);

        // modified by the current version, read by both
        if (newSet.length() > 0) newSet.removeAt(seed % newSet.length());
        newSet.add(extra);
        _check(oldSet, newSet);
    }

    function _check(EnumerableSetV5.BytesSet storage oldSet, EnumerableSet.BytesSet storage newSet) private view {
        assertEq(newSet.length(), oldSet.length());
        for (uint256 i = 0; i < oldSet.length(); ++i) {
            assertEq(newSet.pos(i), oldSet.pos(i));
            assertTrue(newSet.contains(oldSet.pos(i)));
            assertTrue(oldSet.contains(newSet.pos(i)));
        }
    }

    EnumerableMapV5.UintToUintMap private _uintToUintMap;

    function testFuzzUintToUintMap(
        uint256[] memory keys,
        uint256[] memory values,
        uint256 extraKey,
        uint256 extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.UintToUintMap storage oldMap = _uintToUintMap;
        EnumerableMap.UintToUintMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.UintToUintMap storage oldMap,
        EnumerableMap.UintToUintMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (uint256 oldKey, uint256 oldValue) = oldMap.pos(i);
            (uint256 newKey, uint256 newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.UintToAddressMap private _uintToAddressMap;

    function testFuzzUintToAddressMap(
        uint256[] memory keys,
        address[] memory values,
        uint256 extraKey,
        address extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.UintToAddressMap storage oldMap = _uintToAddressMap;
        EnumerableMap.UintToAddressMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.UintToAddressMap storage oldMap,
        EnumerableMap.UintToAddressMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (uint256 oldKey, address oldValue) = oldMap.pos(i);
            (uint256 newKey, address newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.UintToBytes32Map private _uintToBytes32Map;

    function testFuzzUintToBytes32Map(
        uint256[] memory keys,
        bytes32[] memory values,
        uint256 extraKey,
        bytes32 extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.UintToBytes32Map storage oldMap = _uintToBytes32Map;
        EnumerableMap.UintToBytes32Map storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.UintToBytes32Map storage oldMap,
        EnumerableMap.UintToBytes32Map storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (uint256 oldKey, bytes32 oldValue) = oldMap.pos(i);
            (uint256 newKey, bytes32 newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.AddressToUintMap private _addressToUintMap;

    function testFuzzAddressToUintMap(
        address[] memory keys,
        uint256[] memory values,
        address extraKey,
        uint256 extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.AddressToUintMap storage oldMap = _addressToUintMap;
        EnumerableMap.AddressToUintMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.AddressToUintMap storage oldMap,
        EnumerableMap.AddressToUintMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (address oldKey, uint256 oldValue) = oldMap.pos(i);
            (address newKey, uint256 newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.AddressToAddressMap private _addressToAddressMap;

    function testFuzzAddressToAddressMap(
        address[] memory keys,
        address[] memory values,
        address extraKey,
        address extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.AddressToAddressMap storage oldMap = _addressToAddressMap;
        EnumerableMap.AddressToAddressMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.AddressToAddressMap storage oldMap,
        EnumerableMap.AddressToAddressMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (address oldKey, address oldValue) = oldMap.pos(i);
            (address newKey, address newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.AddressToBytes32Map private _addressToBytes32Map;

    function testFuzzAddressToBytes32Map(
        address[] memory keys,
        bytes32[] memory values,
        address extraKey,
        bytes32 extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.AddressToBytes32Map storage oldMap = _addressToBytes32Map;
        EnumerableMap.AddressToBytes32Map storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.AddressToBytes32Map storage oldMap,
        EnumerableMap.AddressToBytes32Map storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (address oldKey, bytes32 oldValue) = oldMap.pos(i);
            (address newKey, bytes32 newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.Bytes32ToUintMap private _bytes32ToUintMap;

    function testFuzzBytes32ToUintMap(
        bytes32[] memory keys,
        uint256[] memory values,
        bytes32 extraKey,
        uint256 extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.Bytes32ToUintMap storage oldMap = _bytes32ToUintMap;
        EnumerableMap.Bytes32ToUintMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.Bytes32ToUintMap storage oldMap,
        EnumerableMap.Bytes32ToUintMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (bytes32 oldKey, uint256 oldValue) = oldMap.pos(i);
            (bytes32 newKey, uint256 newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.Bytes32ToAddressMap private _bytes32ToAddressMap;

    function testFuzzBytes32ToAddressMap(
        bytes32[] memory keys,
        address[] memory values,
        bytes32 extraKey,
        address extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.Bytes32ToAddressMap storage oldMap = _bytes32ToAddressMap;
        EnumerableMap.Bytes32ToAddressMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.Bytes32ToAddressMap storage oldMap,
        EnumerableMap.Bytes32ToAddressMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (bytes32 oldKey, address oldValue) = oldMap.pos(i);
            (bytes32 newKey, address newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.Bytes32ToBytes32Map private _bytes32ToBytes32Map;

    function testFuzzBytes32ToBytes32Map(
        bytes32[] memory keys,
        bytes32[] memory values,
        bytes32 extraKey,
        bytes32 extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.Bytes32ToBytes32Map storage oldMap = _bytes32ToBytes32Map;
        EnumerableMap.Bytes32ToBytes32Map storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.Bytes32ToBytes32Map storage oldMap,
        EnumerableMap.Bytes32ToBytes32Map storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (bytes32 oldKey, bytes32 oldValue) = oldMap.pos(i);
            (bytes32 newKey, bytes32 newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.Bytes4ToAddressMap private _bytes4ToAddressMap;

    function testFuzzBytes4ToAddressMap(
        bytes4[] memory keys,
        address[] memory values,
        bytes4 extraKey,
        address extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.Bytes4ToAddressMap storage oldMap = _bytes4ToAddressMap;
        EnumerableMap.Bytes4ToAddressMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.Bytes4ToAddressMap storage oldMap,
        EnumerableMap.Bytes4ToAddressMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (bytes4 oldKey, address oldValue) = oldMap.pos(i);
            (bytes4 newKey, address newValue) = newMap.pos(i);
            assertEq(bytes32(newKey), bytes32(oldKey));
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }

    EnumerableMapV5.BytesToBytesMap private _bytesToBytesMap;

    function testFuzzBytesToBytesMap(
        bytes[] memory keys,
        bytes[] memory values,
        bytes memory extraKey,
        bytes memory extraValue,
        uint256 seed
    ) public {
        EnumerableMapV5.BytesToBytesMap storage oldMap = _bytesToBytesMap;
        EnumerableMap.BytesToBytesMap storage newMap;
        assembly ("memory-safe") {
            newMap.slot := oldMap.slot
        }

        // written by v5, read by both
        for (uint256 i = 0; i < Math.min(keys.length, values.length); ++i) oldMap.set(keys[i], values[i]);
        _check(oldMap, newMap);

        // modified by the current version, read by both
        if (newMap.length() > 0) newMap.removeAt(seed % newMap.length());
        newMap.set(extraKey, extraValue);
        _check(oldMap, newMap);
    }

    function _check(
        EnumerableMapV5.BytesToBytesMap storage oldMap,
        EnumerableMap.BytesToBytesMap storage newMap
    ) private view {
        assertEq(newMap.length(), oldMap.length());
        for (uint256 i = 0; i < oldMap.length(); ++i) {
            (bytes memory oldKey, bytes memory oldValue) = oldMap.pos(i);
            (bytes memory newKey, bytes memory newValue) = newMap.pos(i);
            assertEq(newKey, oldKey);
            assertEq(newValue, oldValue);
            assertEq(newMap.get(oldKey), oldValue);
            assertEq(oldMap.get(newKey), newValue);
        }
    }
}
