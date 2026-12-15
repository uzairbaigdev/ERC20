// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @title Uzair Token
/// @notice Fixed-supply ERC-20 token built on OpenZeppelin's standard implementation.
contract UzairToken is ERC20 {
    uint8 private constant TOKEN_DECIMALS = 18;
    uint256 public constant INITIAL_SUPPLY = 1_000_000 * 10 ** 18;

    constructor() ERC20("Uzair Token", "UZR") {
        _mint(msg.sender, INITIAL_SUPPLY);
    }

    /// @dev Explicitly fixes token display precision at the ERC-20 default of 18.
    function decimals() public pure override returns (uint8) {
        return TOKEN_DECIMALS;
    }
}
