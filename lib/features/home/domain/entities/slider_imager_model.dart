
class SliderImagesModel 
{
     List<String>imageUrls;
     SliderImagesModel(this.imageUrls);
    factory SliderImagesModel.fromJson(Map<String, dynamic> json) =>
      SliderImagesModel(((json['results'] as List).map(
        (e) => (e['poster_path'] as String),
      )).toList());
}