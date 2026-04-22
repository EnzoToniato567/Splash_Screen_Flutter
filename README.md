# Splash Screen Flutter
Exemplo de uma **Splash Screen** com animação de entrada e saída com Flutter

## Tecnologias
- Flutter
- VsCode
- Android Studio

|Efeitos screen|WidGets|
|-|:-:|
|Transparência / Opacidade|Opacity|
|Transformação|Transform|
|Imagens|Image.asset()|
|Assincronicidade|async|
|Controle de tempo|Timer|
|Controle de tamanho e opacidade|AnimationController|
|Compartilhamento de dados entre telas (shared, "LocalStorage")|Biblioteca: shared_preferences.dart SharedPreferences|
|Conversão de dados|json.encode(), json.decode()|

|![Splash](./assets/splash.png)|![Home](./assets/home.png)|
|-|-|
|Splash|Home|

# Para testar
- 1 Clone o repositório
- 2 Abra com VsCode, Abra o trminal **CTRL + "**, execute o comando `flutter pub get` para instalar as dependências
- 3 Navegue até o arquivo lib/main.dart e dê **play** ou execute o comando `flutter run` para rodar o projeto
- 4 Escolha navegador ou um emulador para testar
- O projeto irá abrir a tela de Splash com uma animação, preencha seu nome e clique em entrar.