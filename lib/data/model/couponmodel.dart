class Couponmodel {
  int? couponId;
  String? couponName;
  int? couponDiscount;
  String? couponExpiredate;
  int? couponCount;

  Couponmodel({
    this.couponId,
    this.couponName,
    this.couponDiscount,
    this.couponExpiredate,
    this.couponCount,
  });

  Couponmodel.fromJson(Map<String, dynamic> json) {
    couponId = json['coupon_id'];
    couponName = json['coupon_name'];
    couponDiscount = json['coupon_discount'];
    couponExpiredate = json['coupon_expiredate'];
    couponCount = json['coupon_count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coupon_id'] = this.couponId;
    data['coupon_name'] = this.couponName;
    data['coupon_discount'] = this.couponDiscount;
    data['coupon_expiredate'] = this.couponExpiredate;
    data['coupon_count'] = this.couponCount;
    return data;
  }
}
