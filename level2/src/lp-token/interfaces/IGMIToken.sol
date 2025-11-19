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

/// @title  IGMIToken
/// @author Energi Core

pragma solidity 0.8.22;

interface IGMIToken {
    function minters(address _account) external view returns (bool);

    function chainId() external view returns (uint256);

    function maxSupply() external view returns (uint256);

    function initialize(
        string memory name_,
        string memory symbol_,
        address owner_,
        uint256 chainId_,
        uint256 maxSupply_
    ) external;

    function mint(address _account, uint256 _amount) external;

    function burn(address _account, uint256 _amount) external;

    function updateMinter(address _account, bool _isMinter) external;

    function updateMaxSupply(uint256 _newMaxSupply) external;

    function pause() external;

    function unpause() external;
}
