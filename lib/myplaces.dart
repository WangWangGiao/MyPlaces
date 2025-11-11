class Myplaces {
  int id;
  String name;
  String state;
  String category;
  String description;
  String image_url;
  String latitude;
  String longitude;
  String contact;
  String rating;

  Myplaces(
    this.id,
    this.name,
    this.state,
    this.category,
    this.description,
    this.image_url,
    this.latitude,
    this.longitude,
    this.contact,
    this.rating,
  );

  factory Myplaces.fromMap(Map<String, dynamic> map) {
    return Myplaces(
      map['id'],
      map['name'],
      map['state'],
      map['category'],
      map['description'],
      map['image_url'],
      map['latitude'].toString(),
      map['longitude'].toString(),
      map['contact'],
      map['rating'].toString(),
    );
  }
}
