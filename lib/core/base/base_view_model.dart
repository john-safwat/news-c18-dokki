import 'package:flutter/material.dart';
import 'package:news_c18_dokki/presentation/home/home_screen_navigator.dart';

abstract class BaseNavigator{

}

abstract class BaseViewModel<N extends BaseNavigator> extends ChangeNotifier{

  N? navigator;


}