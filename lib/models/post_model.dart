class PostModel {
  final String profileImage;
  final String name;
  final String time;
  final String caption;
  final String postImage;

  PostModel({
    required this.profileImage,
    required this.name,
    required this.time,
    required this.caption,
    required this.postImage,
  });
}

// data statis
final List<PostModel> posts = [
  PostModel(
    profileImage: 'assets/images/user1.png',
    name: 'Dicoding',
    time: '2h',
    caption:
        'Mau jadi developer tapi cuman bisa ngoding Hello World? Ya enggak apa-apa. Jadi developer itu memang harus belajar step by step dari dasar 😌Kalau udah paham fundamental, mau bikin proyek/ngoding pake bahasa apapun, kamu enggak bakal bingung💪😤 Tungguin sebentar lagi ya, program intensif baru dari Dicoding untuk bantu kamu belajar dari nol! 🧑‍💻  Sekarang, coba kasih tau di kolom komentar, apa coding pertama kamu selain Hello World hehe 😏',
    postImage: 'assets/images/post1.png',
  ),
  PostModel(
    profileImage: 'assets/images/user2.png',
    name: 'teamrrq',
    time: '16h',
    caption: 'Borong 2 Piala DFNC dalam sehari! Rasanyaaa akhhhh “MANTAP”',
    postImage: 'assets/images/post2.png',
  ),
];
