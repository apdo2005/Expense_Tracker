class Expence {
  
  int? amount;
   String? category;
  String? note;
  String ?date;
  String ?id;

  Expence( { 
     this.amount,
     this.category,
    this.note, 
     this.id,
     this.date
  });
  Map<String,dynamic>toMap(){
    return {
     
      'amount':amount,
       'category':category,
       'date':date,
      'note':note,
      if(id!=null)'id':id,
    };
  }
  Expence.fromMap(Map<String,dynamic>map){
    id=map['id'];
    amount=map['amount'];
     date=map['date'];
     category=map['category'];
    note=map['note'];
  }
  
}
