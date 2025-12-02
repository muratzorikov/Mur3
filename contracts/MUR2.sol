// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MintableToken {
    string public name = "Mintable Token";
    string public symbol = "MNT";
    uint8 public decimals = 18;
    uint256 public totalSupply;

    address public owner;

    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor(uint256 _initialSupply) {
        owner = msg.sender;
        uint256 supplyWithDecimals = _initialSupply * (10 ** uint256(decimals));
        totalSupply = supplyWithDecimals;
        balanceOf[msg.sender] = supplyWithDecimals;
        emit Transfer(address(0), msg.sender, supplyWithDecimals);
    }

    function _transfer(address _from, address _to, uint256 _value) internal {
        require(_to != address(0), "Transfer to zero address");
        require(balanceOf[_from] >= _value, "Insufficient balance");

        unchecked {
            balanceOf[_from] -= _value;
            balanceOf[_to] += _value;
        }

        emit Transfer(_from, _to, _value);
    }

    function transfer(address _to, uint256 _value) external returns (bool) {
        _transfer(msg.sender, _to, _value);
        return true;
    }

    function approve(address _spender, uint256 _value) external returns (bool) {
        allowance[msg.sender][_spender] = _value;
        emit Approval(msg.sender, _spender, _value);
        return true;
    }

    function transferFrom(address _from, address _to, uint256 _value) external returns (bool) {
        require(allowance[_from][msg.sender] >= _value, "Insufficient allowance");

        unchecked {
            allowance[_from][msg.sender] -= _value;
        }

        _transfer(_from, _to, _value);
        return true;
    }

    function mint(address _to, uint256 _amount) external onlyOwner {
        require(_to != address(0), "Mint to zero address");

        uint256 amountWithDecimals = _amount * (10 ** uint256(decimals));

        totalSupply += amountWithDecimals;
        balanceOf[_to] += amountWithDecimals;

        emit Transfer(address(0), _to, amountWithDecimals);
    }
}
