// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Project {
    struct Car {
        address owner;
        uint256 price;
        bool available;
    }

    uint256 public carCount;
    mapping(uint256 => Car) public cars;

    /// @notice List a new car for rental
    function listCar(uint256 _price) external {
        carCount++;
        cars[carCount] = Car(msg.sender, _price, true);
    }

    /// @notice Rent a listed car by paying the daily price
    function rentCar(uint256 _carId) external payable {
        Car storage car = cars[_carId];
        require(car.available, "Car not available");
        require(msg.value >= car.price, "Insufficient payment");

        car.available = false;
        payable(car.owner).transfer(msg.value);
    }

    /// @notice Toggle car availability
    function setAvailability(uint256 _carId, bool _status) external {
        Car storage car = cars[_carId];
        require(msg.sender == car.owner, "Not car owner");
        car.available = _status;
    }
}

