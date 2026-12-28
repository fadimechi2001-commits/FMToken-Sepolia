// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts@5.6.1/token/ERC20/ERC20.sol";

contract FMToken is ERC20 {
    uint256 private constant INITIAL_SUPPLY = 1_000_000;

    constructor() ERC20("FMToken", "FMT") {
        _mint(msg.sender, INITIAL_SUPPLY * 10 ** decimals());
    }
}
