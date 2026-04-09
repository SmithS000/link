class EventSearchFilters {
  final List<String>? categories;
  final List<String>? types;
  final double? lat;
  final double? lng;
  final double? radius;
  final bool? upcoming;
  final String? location;
  final String? title;

  EventSearchFilters({
    this.categories,
    this.types,
    this.lat,
    this.lng,
    this.radius,
    this.upcoming,
    this.location,
    this.title
  });

  Map<String, dynamic> toMap() {
    return {
      if (categories != null && categories!.isNotEmpty)
        "categories": categories!.join(","),

      if (types != null && types!.isNotEmpty) "type": types!.join(","),

      if (lat != null) "lat": lat,
      if (lng != null) "lng": lng,
      if (radius != null) "radius": radius,

      if (upcoming != null) "upcoming": upcoming.toString(),

      if (location != null && location!.isNotEmpty) "location": location,
      if(title != null && title!.isNotEmpty) "title" : title,
    };
  }
}
