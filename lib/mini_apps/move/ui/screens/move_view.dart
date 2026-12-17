/// The screens reachable from Move, with their app bar titles.
enum MoveView {
  session('Move'),
  justStart('Just 2 minutes'),
  focus('Focus'),
  formTips('How to do it'),
  workTogether('Work together');

  const MoveView(this.title);

  final String title;
}
