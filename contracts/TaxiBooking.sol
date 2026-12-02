// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.20;

contract TaxiBooking {
    enum RideStatus { NotBooked, Booked, Accepted, Paid }

    RideStatus public status;

address public passenger;
address public driver;
uint256 public fare;

function bookRide(address selectedDriver) external payable {
    require(status == RideStatus.NotBooked, "Ride already booked");
    require(msg.value > 0, "Send a fare deposit");
    require(selectedDriver != address(0), "Enter a driver address");
    require(selectedDriver != msg.sender, "Driver must be a different account");

    passenger = msg.sender;
    driver = selectedDriver;
    fare = msg.value;
    status = RideStatus.Booked;
}

 
    
   function acceptRide() external {
    require(status == RideStatus.Booked, "Ride must be awaiting acceptance");
    require(msg.sender == driver, "Only the selected driver can accept");

    status = RideStatus.Accepted;
} 
function completeRide() external {
    require(status == RideStatus.Accepted, "Driver must accept the ride first");
    require(msg.sender == passenger, "Only the passenger can complete the ride");

    status = RideStatus.Paid;

    (bool sent, ) = payable(driver).call{value: fare}("");
    require(sent, "Fare transfer failed");
}
}