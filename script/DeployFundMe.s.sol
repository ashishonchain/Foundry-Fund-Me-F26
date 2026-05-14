//SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        //before startBroadcast, we are in a "read-only" state, which means we can read
        //from the blockchain but we cannot write to it.
        //This is useful for getting information from the blockchain without actually sending a transaction.

        HelperConfig helperConfig = new HelperConfig();
        //create an instance of the HelperConfig contract
        address ethUsdPriceFeed = helperConfig.activeNetworkConfig();
        //get the price feed address from the HelperConfig contract d
        vm.startBroadcast(); //start broadcasting the transaction to the network
        FundMe fundMe = new FundMe(ethUsdPriceFeed);
        //deploy a new instance of the FundMe contract
        vm.stopBroadcast(); //stop broadcasting the transaction to the network
        return fundMe; //return the instance of the FundMe contract that we just deployed
    }
}
