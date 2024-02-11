class AiModel {
  String title;
  String introduction;
  List<AiResponseModel> responseList;
  
  AiModel({required this.title, required this.introduction, required this.responseList});

  static AiModel fromJson(Map<String,dynamic> json){
    List<AiResponseModel> _list = [];

    for( int index = 0; index < json['responseList'].length; index++){
        _list.add(AiResponseModel(name: json['responseList'][index]['name'], benefits: json['responseList'][index]['benefits']));
    }
     
    return AiModel(title: json['title'], introduction: json['introduction'], responseList: _list);
  }
}

class AiResponseModel {
  String name;
  List<dynamic> benefits;
  AiResponseModel({required this.name, required this.benefits});
}