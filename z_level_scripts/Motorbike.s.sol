// SPDX-License-Identifier: MIT
pragma solidity <0.7.0;

import {Motorbike, Engine} from "z_levels/Motorbike.sol";
// import {Script} from "forge-std/Script.sol";
// import {console} from "forge-std/console.sol";

// contract MotorbikeScript is Script{

//     Motorbike public motorbike = Motorbike(0x73379d8B82Fda494ee59555f333DF7D44483fD58);

//     function run() external{
       
//         vm.startBroadcast(vm.envUint("PRIVATE_KEY"));

//         vm.stopBroadcast();
//     }
// }

contract MotorbikeHack{

    Motorbike motorbike;

    constructor(address _target) public {
        motorbike = Motorbike(payable(_target));
    }

    function  attack() external{
        
    }
}