// Copyright 2025 Energi Core

// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.

// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.

// You should have received a copy of the GNU General Public License
// along with this program.  If not, see <http://www.gnu.org/licenses/>.

// Energi Governance system is the fundamental part of Energi Core.

// NOTE: It's not allowed to change the compiler due to byte-to-byte
//       match requirement.

/// @title  LPToken
/// @author Energi Core

import { ERC20Upgradeable } from "@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol";
import { OwnableUpgradeable } from "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";
import { PausableUpgradeable } from "@openzeppelin/contracts-upgradeable/security/PausableUpgradeable.sol";
import { ReentrancyGuardUpgradeable } from "@openzeppelin/contracts-upgradeable/security/ReentrancyGuardUpgradeable.sol";

pragma solidity 0.8.22;

contract LPToken is ERC20Upgradeable, OwnableUpgradeable, PausableUpgradeable, ReentrancyGuardUpgradeable {
    /**
     * @notice Emits when minter is updated
     */
    event MinterUpdated(address indexed account, bool isMinter);

    mapping(address => bool) public minters; // Addresses allowed to mint / burn tokens

    uint256 public chainId; // Chain id of network

    /**
     * @notice Modifier to check only minters or owner
     */
    modifier onlyMintersOrOwner() {
        require(minters[msg.sender] || msg.sender == owner(), "GMIToken: Only minter or owner is allowed");
        _;
    }

    /**
     * @notice Initialize contract variables
     * @dev Only called once
     * @param name_ ~ name of token
     * @param symbol_ ~ symbol of token
     * @param owner_ ~ owner of contract
     * @param chainId_ ~ chainId of current network
     */
    function initialize(
        string memory name_,
        string memory symbol_,
        address owner_,
        uint256 chainId_
    ) external initializer {
        __ERC20_init(name_, symbol_);
        __Ownable_init();
        __Pausable_init();
        __ReentrancyGuard_init();

        _transferOwnership(owner_);

        chainId = chainId_;
    }

    /**
     * @notice Mints tokens to account
     * @dev Only minters can execute the transaction
     * @param _account ~ Address where tokens need to be minted
     * @param _amount ~ Amount of tokens
     */
    function mint(
        address _account,
        uint256 _amount
    ) external onlyMintersOrOwner whenNotPaused nonReentrant returns (bool) {
        _mint(_account, _amount);

        return true;
    }

    /**
     * @notice Burns tokens to account
     * @dev Only minters can execute the transaction
     * @param _account ~ Address where tokens need to be burned
     * @param _amount ~ Amount of tokens
     */
    function burn(
        address _account,
        uint256 _amount
    ) external onlyMintersOrOwner whenNotPaused nonReentrant returns (bool) {
        _burn(_account, _amount);
        return true;
    }

    /**
     * @notice Update minters
     * @dev onlyOwner can call this function
     * @param _account ~ account for which minter value needs to be updated
     * @param _isMinter ~ boolean if it is minter or not
     */
    function updateMinter(address _account, bool _isMinter) external onlyOwner {
        require(minters[_account] != _isMinter, "GMIToken: Duplicate operation");

        minters[_account] = _isMinter;

        emit MinterUpdated(_account, _isMinter);
    }

    /**
     * @notice Pause the contract
     * @dev Only owner can call this function
     */
    function pause() external whenNotPaused onlyOwner {
        _pause();
    }

    /**
     * @notice Unpause the contract
     * @dev Only owner can call this function
     */
    function unpause() external whenPaused onlyOwner {
        _unpause();
    }

    /**
     * @notice Returns the implementation address of the contract
     * @dev This is used for upgradeable contracts to return the current implementation address
     * @return address of the implementation
     */
    function impl() external view returns (address) {
        return address(this);
    }
}
