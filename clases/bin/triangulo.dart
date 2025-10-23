void main(){
  final triangulo = new Triangulo();

  triangulo.base = 5;
  triangulo.altura = 10;

  print(triangulo);
  print('Area: ${triangulo.area()}');
}

class Triangulo {

  double _base = 0;
  double _altura = 0;

  set base(double valorBase){
    if (valorBase <= 0) {
      throw ('La base no debe ser un valor menor o igual a cero.');
    }else {
      this._base = valorBase;
    }
  }

  set altura(double valorAltura){
    if (valorAltura <= 0) {
      throw ('La altura no debe ser un valor menor o igual a cero.');
    }else {
      this._altura = valorAltura;
    }
  }
  double area(){
    return (_base * _altura) / 2;
  }

  toString() => 'Base $_base ; Altura $_altura';
  

}