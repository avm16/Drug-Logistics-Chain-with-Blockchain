// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract DrugSupplyChain {
    
    // Define the structure of a Drug batch
    struct Drug {
        uint256 id;
        string name;
        string manufacturer;
        string manufacturingDate;
        string expiryDate;
        address currentOwner;
        string status; // e.g., "Manufactured", "Shipped", "Received"
        address[] history; // Log of all previous owners
    }

    // Mapping to store drugs by their unique ID
    mapping(uint256 => Drug) public drugs;
    uint256 public drugCount;

    // Events to log activities on the blockchain (Crucial for "Transparency")
    event DrugRegistered(uint256 id, string name, address owner);
    event StatusUpdated(uint256 id, string newStatus, address newOwner);

    // Function 1: Register a new drug (Manufacturer only)
    function registerDrug(string memory _name, string memory _date, string memory _expiry) public {
        drugCount++;
        Drug storage newDrug = drugs[drugCount];
        newDrug.id = drugCount;
        newDrug.name = _name;
        newDrug.manufacturer = "Manufactured by Sender"; // You can pass this as arg too
        newDrug.manufacturingDate = _date;
        newDrug.expiryDate = _expiry;
        newDrug.currentOwner = msg.sender;
        newDrug.status = "Manufactured";
        newDrug.history.push(msg.sender);

        emit DrugRegistered(drugCount, _name, msg.sender);
    }

    // Function 2: Update Status / Transfer Ownership (Supply Chain Movement)
    function updateStatus(uint256 _id, string memory _newStatus, address _receiver) public {
        require(drugs[_id].currentOwner == msg.sender, "Only the current owner can update status");
        
        drugs[_id].status = _newStatus;
        drugs[_id].currentOwner = _receiver;
        drugs[_id].history.push(_receiver);

        emit StatusUpdated(_id, _newStatus, _receiver);
    }

    // Function 3: Verify/Get Drug Details (For Real-time Verification)
    function getDrugDetails(uint256 _id) public view returns (string memory, string memory, address, string memory) {
        return (drugs[_id].name, drugs[_id].manufacturingDate, drugs[_id].currentOwner, drugs[_id].status);
    }
}