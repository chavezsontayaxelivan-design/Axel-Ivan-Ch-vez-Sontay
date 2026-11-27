import 'package:flutter/material.dart';


class ThemeApp {

  static const Color _indigo = Colors.indigo;
  static const Color _indigoAccent = Colors.indigoAccent;
  static const Color _lightBlue = Colors.lightBlue;
   



  
static ThemeData get temaPrincipal {
    final  colorScheme = ColorScheme.fromSeed(
    seedColor: _indigo,
    primary: _indigo,
    onPrimary: _indigoAccent,
    secondary: _lightBlue,
  );
  return ThemeData(
       appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      centerTitle: true,
      elevation: 6,
      shadowColor: Colors.black54,
      iconTheme: IconThemeData(
        color: Colors.white,
        size: 28,
      ),
      actionsIconTheme: IconThemeData(
        color: Colors.blue,
        size: 26,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.vertical(
          bottom: Radius.circular(25)
        )
      ),
      titleTextStyle: TextStyle(
        letterSpacing: 5,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: _lightBlue
      ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: colorScheme.primary,
      side: BorderSide(color: colorScheme.primary, width: 3),
      padding:  EdgeInsets.symmetric(horizontal: 24 ,vertical: 18)
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: colorScheme.primary,
      side: BorderSide(
        color: colorScheme.primary,
        width: 7,
      ),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),

    )
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: colorScheme.primary,
      textStyle: TextStyle(fontWeight: FontWeight.bold,
      )
    )
  ),
  textTheme: TextTheme(
    headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: -0.5),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
    bodyLarge:  TextStyle(fontSize: 16, height: 1.5 ),
    bodyMedium: TextStyle(fontSize: 14)
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: Colors.white,
    elevation: 10.0,
         shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
          side: BorderSide(color: colorScheme.primary , width: 3)
        ),
        titleTextStyle: TextStyle(
          color: colorScheme.primary,
          fontSize: 40,
          fontWeight: FontWeight.bold
        ),
        contentTextStyle: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontWeight: FontWeight.w400
        ),


      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: Colors.deepPurple.shade100,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: colorScheme.primary, width: 15)
        ) ,
        labelStyle: TextStyle(color: colorScheme.primary),
        prefixIconColor: Colors.white,
        prefixIconConstraints: BoxConstraints(
          minWidth: 48,
          maxHeight: 48,
        )
      ),
 switchTheme: SwitchThemeData(
  thumbColor: WidgetStateProperty.resolveWith((states){
    return states.contains(WidgetState.selected) ? Colors.green.shade100: Colors.blue.shade100;
  }),
  trackColor:  WidgetStateProperty.resolveWith((states){
    return states.contains(WidgetState.selected) ? Colors.green: Colors.blue;
  }),
 ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStateProperty.resolveWith((states){
    return states.contains(WidgetState.selected) ? Colors.green: Colors.blue;
    
  }),
  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(4))
  ),
  sliderTheme: SliderThemeData(
    activeTrackColor: colorScheme.primary,
    inactiveTrackColor: Colors.green,
    thumbColor: Colors.amber
  ),
  chipTheme: ChipThemeData(
    backgroundColor: colorScheme.primary,
    labelStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8)),
    side: BorderSide.none,
  ),
 dividerTheme: DividerThemeData(
        color: colorScheme.primary,
        thickness: 2.5,
        space: 32
      ),
      
      iconTheme: IconThemeData(
        color: colorScheme.primary,
        size: 30
      )

  );
}
}
