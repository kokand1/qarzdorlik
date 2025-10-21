class Model {
  final int id;
  final String rasm;
  final String name;

  Model({
    required this.id,
    required this.rasm,
    required this.name,
  });
}

List<Model> navBtn = [
  Model(id: 0, rasm: 'assets/icon/home.png', name: 'asosiy'),
  Model(id: 1, rasm: 'assets/icon/delete.png', name: 'oldim'),
  Model(id: 2, rasm: 'assets/icon/add.png', name: 'berdim'),
  
  Model(id: 3, rasm: 'assets/icon/user.png', name: 'yaratish'),
];
