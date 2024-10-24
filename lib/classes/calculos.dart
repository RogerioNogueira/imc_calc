
class Imc {
  double _imctotal = 0.0;
  double _peso;
  double _altura;

  Imc(this._peso, this._altura);

  setPeso(double p) => _peso = p;

  get getpeso => _peso;

  setAltura(double a) => _altura = a;

  get getAltura => _altura;

  setImcTotal(double x) => _imctotal = x;

  double getImcTotal() => _imctotal;

//\-------------------------------------------

  double calculaImc(double p, double a) {
    double imc = 0.00;
    imc = p / (a * a);
    setImcTotal(imc);
    return imc;
  }

  retornaStatus(imc) {
    var informacoesImc = {
      'id': 0,
      'status': '',
      'resumo': '',
      'url': '',
    };

    switch (_imctotal) {
      case <= 18.5:
        informacoesImc = {
          'id': 01,
          'status': 'Muito abaixo do peso',
          'resumo':
              'Na situação em que se encontra, precisa procurar ajuda sobre seu peso, avaliar se é seu biotipo ou um problema de saúde',
          'url': 'lib/imagens/mulheres/muitoabaixodopeso.png'
        };
        return informacoesImc;

      case <= 18.49:
        informacoesImc = {
          'id': 02,
          'status': 'Abaixo do peso',
          'resumo':
              'Somente considerada uma pessoa de baixo peso, não há com o que se preocupar',
          'url': 'lib/imagens/mulheres/abaixodopeso.png'
        };
        return informacoesImc;

      case <= 24.99:
        informacoesImc = {
          'id': 03,
          'status': 'Peso normal',
          'resumo': 'Parabéns você está no seu peso ideal  ',
          'url': 'lib/imagens/mulheres/normal.png'
        };
        return informacoesImc;
      
      case <= 25.99:
        informacoesImc = {
          'id': 04,
          'status': 'Sobrepeso  ',
          'resumo':
              'Este resultado não é preocupante mas é um alerta para se cuidar, pois já está fora do padrão',
          'url': 'lib/imagens/mulheres/acimadopeso.png',
        };
        return informacoesImc;

      case <= 34.99:
        informacoesImc = {
          'id': 05,
          'status': 'Obesidade I',
          'resumo':
              'Você está no início da obesidade, o ideal é que procure um médico!',
          'url': 'lib/imagens/mulheres/obesidade1.png',
        };
        return informacoesImc;
        
      case <= 39.99:
        informacoesImc = {
          'id': 06,
          'status': 'Obesidade II',
          'resumo':
              'Você está apto a ter vários problemas de saúde que podem levar a morte, procure um médico',
          'url': 'lib/imagens/mulheres/obesidade2.png',
        };
        return informacoesImc;
      case >= 40:
        informacoesImc = {
          'id': 07,
          'status': 'Obesidade III',
          'resumo':
              'Caso delicado, procure um médico urgente, faça exercícios, e acredite que tem como reverter só basta se  esforçar',
          'url': 'lib/imagens/mulheres/obesidade3.png',
        };
        return informacoesImc;
    }
  }
}
 
    
    

