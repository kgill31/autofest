class VehicleModel {
  const VehicleModel({
    required this.id,
    required this.title,
    required this.brand,
    required this.category,
    required this.year,
    required this.price,
    required this.kilometers,
    required this.fuel,
    required this.transmission,
    required this.location,
    required this.imageUrl,
    required this.owner,
    required this.description,
    this.featured = false,
  });

  final String id;
  final String title;
  final String brand;
  final String category;
  final int year;
  final int price;
  final int kilometers;
  final String fuel;
  final String transmission;
  final String location;
  final String imageUrl;
  final String owner;
  final String description;
  final bool featured;
}

const demoVehicles = <VehicleModel>[
  VehicleModel(
    id: '1', title: 'Hyundai Creta SX', brand: 'Hyundai', category: 'Car',
    year: 2021, price: 1185000, kilometers: 32400, fuel: 'Petrol',
    transmission: 'Manual', location: 'Chandigarh', owner: 'First owner', featured: true,
    imageUrl: 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?auto=format&fit=crop&w=1200&q=85',
    description: 'Well-maintained family SUV with complete service history, insurance and two keys. No accidental repairs.',
  ),
  VehicleModel(
    id: '2', title: 'Royal Enfield Classic 350', brand: 'Royal Enfield', category: 'Bike',
    year: 2022, price: 178000, kilometers: 8100, fuel: 'Petrol',
    transmission: 'Manual', location: 'Ludhiana', owner: 'First owner', featured: true,
    imageUrl: 'https://images.unsplash.com/photo-1558981806-ec527fa84c39?auto=format&fit=crop&w=1200&q=85',
    description: 'Single-owner bike in excellent condition. Recently serviced with valid insurance and original accessories.',
  ),
  VehicleModel(
    id: '3', title: 'Maruti Suzuki Baleno', brand: 'Maruti Suzuki', category: 'Car',
    year: 2020, price: 645000, kilometers: 42600, fuel: 'Petrol',
    transmission: 'Automatic', location: 'Mohali', owner: 'First owner',
    imageUrl: 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=1200&q=85',
    description: 'Spacious automatic hatchback with smooth engine, clean interiors and a full authorized service record.',
  ),
  VehicleModel(
    id: '4', title: 'KTM Duke 200', brand: 'KTM', category: 'Bike',
    year: 2021, price: 142000, kilometers: 12700, fuel: 'Petrol',
    transmission: 'Manual', location: 'Patiala', owner: 'Second owner',
    imageUrl: 'https://images.unsplash.com/photo-1568772585407-9361f9bf3a87?auto=format&fit=crop&w=1200&q=85',
    description: 'Sharp, responsive city bike with new tyres. Documents are clear and transfer is available immediately.',
  ),
  VehicleModel(
    id: '5', title: 'Honda City VX', brand: 'Honda', category: 'Car',
    year: 2019, price: 825000, kilometers: 51800, fuel: 'Diesel',
    transmission: 'Manual', location: 'Jalandhar', owner: 'First owner',
    imageUrl: 'https://images.unsplash.com/photo-1502877338535-766e1452684a?auto=format&fit=crop&w=1200&q=85',
    description: 'Comfortable sedan with excellent mileage, sunroof, reverse camera and comprehensive insurance.',
  ),
];
