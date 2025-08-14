
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app/config/themes/app_theme.dart';

final themeProvider = StateProvider<bool>((ref) => false,);

//Listado de colores que nunca cambia
final colorListProvider = Provider((ref) => colorList);

final selectedColorProvider = StateProvider((ref) => 0);

//Objeto de tipo appTheme
//Las clases dentro del <> indican: la primera la clase que va a controlar, la segunda es el 
//estado interno o los datos con los que va a trabajar
final themeNotifierProvider = StateNotifierProvider <ThemeNotifier, AppTheme> (
  (ref) => ThemeNotifier(),
  );


//Clase para controlar el tema, se encarga de mantener un estado
class ThemeNotifier extends StateNotifier<AppTheme>{

  //El estado es igual a una nueva distancia del AppTheme
  ThemeNotifier(): super(AppTheme());

  void toggleDarkMode(){
    state = state.copyWith(isDarkMode:  !state.isDarkMode);
  }

  void changeColorIndex(int colorIndex){
    state = state.copyWith(selectedColor: colorIndex);
  }

}