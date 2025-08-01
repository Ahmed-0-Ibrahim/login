class ProfileModle {
  int? id;
  String? name;
  String? phone;
  int? zoinId;
  Address? address;

  // ProfileModle({this.address,this.id,this.name,})
  ProfileModle.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
    zoinId = json['zoinId'];
    address = Address.fromJson(json['address']);
  }
}

class Address {
  int? id;
  String? name;
  String? address;
  String? region;
  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    address = json['address'];
    region = json['region'];
  }
  toJson(Address address) {
    Map<String, dynamic> data = {
      'id': address.id,
      'name': address.name,
      'address': address.address,
      'region': address.region,
    };
    return data;
  }
}
// class LawyerModel {
//   final int id;
//   final String name;
//   final String? email;
//   final String phone;
//   final String whatsappNumber;
//   final int zoneId;
//   final String image;
//   final String description;
//   final String specialization;
//   final String barId;
//   final PoliceDepartmentAddress policeDepartmentAddress;
//   final String membershipCardFront;
//   final String membershipCardBack;
//   final String status;
//   final int yearsOfExperience;
//   final double averageRating;
//   final List<LawyerReview> lawyerReviews;

//   LawyerModel({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.whatsappNumber,
//     required this.zoneId,
//     required this.image,
//     required this.description,
//     required this.specialization,
//     required this.barId,
//     required this.policeDepartmentAddress,
//     required this.membershipCardFront,
//     required this.membershipCardBack,
//     required this.status,
//     required this.yearsOfExperience,
//     required this.averageRating,
//     required this.lawyerReviews,
//   });

//   factory LawyerModel.fromJson(Map<String, dynamic> json) {
//     return LawyerModel(
//       id: json['id'],
//       name: json['name'],
//       email: json['email'],
//       phone: json['phone'],
//       whatsappNumber: json['whatsapp_number'],
//       zoneId: json['zone_id'],
//       image: json['image'],
//       description: json['description'],
//       specialization: json['specialization'],
//       barId: json['bar_id'],
//       policeDepartmentAddress: PoliceDepartmentAddress.fromJson(json['police_department_address']),
//       membershipCardFront: json['membership_card_front'],
//       membershipCardBack: json['membership_card_back'],
//       status: json['status'],
//       yearsOfExperience: json['years_of_experience'],
//       averageRating: (json['average_rating'] as num).toDouble(),
//       lawyerReviews: List<LawyerReview>.from(
//         json['lawyer_reviews'].map((e) => LawyerReview.fromJson(e)),
//       ),
//     );
//   }
// }

// class PoliceDepartmentAddress {
//   final int id;
//   final String name;
//   final String address;
//   final String region;

//   PoliceDepartmentAddress({
//     required this.id,
//     required this.name,
//     required this.address,
//     required this.region,
//   });

//   factory PoliceDepartmentAddress.fromJson(Map<String, dynamic> json) {
//     return PoliceDepartmentAddress(
//       id: json['id'],
//       name: json['name'],
//       address: json['address'],
//       region: json['region'],
//     );
//   }
// }

// class LawyerReview {
//   final int id;
//   final int userId;
//   final int lawyerId;
//   final int rating;
//   final String comment;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final ReviewUser user;

//   LawyerReview({
//     required this.id,
//     required this.userId,
//     required this.lawyerId,
//     required this.rating,
//     required this.comment,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.user,
//   });

//   factory LawyerReview.fromJson(Map<String, dynamic> json) {
//     return LawyerReview(
//       id: json['id'],
//       userId: json['user_id'],
//       lawyerId: json['lawyer_id'],
//       rating: json['rating'],
//       comment: json['comment'],
//       createdAt: DateTime.parse(json['created_at']),
//       updatedAt: DateTime.parse(json['updated_at']),
//       user: ReviewUser.fromJson(json['user']),
//     );
//   }
// }

// class ReviewUser {
//   final int id;
//   final String fName;
//   final String lName;
//   final String? image;
//   final String? imageFullUrl;

//   ReviewUser({
//     required this.id,
//     required this.fName,
//     required this.lName,
//     this.image,
//     this.imageFullUrl,
//   });

//   factory ReviewUser.fromJson(Map<String, dynamic> json) {
//     return ReviewUser(
//       id: json['id'],
//       fName: json['f_name'],
//       lName: json['l_name'],
//       image: json['image'],
//       imageFullUrl: json['image_full_url'],
//     );
//   }
// }
