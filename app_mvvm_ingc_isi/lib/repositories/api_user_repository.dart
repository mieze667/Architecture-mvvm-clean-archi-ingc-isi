import 'dart:convert';

import 'package:app_mvvm_ingc_isi/dto/user_dto.dart';
import 'package:app_mvvm_ingc_isi/models/user_model.dart';
import 'package:app_mvvm_ingc_isi/repositories/user_repository.dart';
import 'package:http/http.dart' as http;

class ApiUserRepository implements UserRepository {
  static const String _baseUrl = "https://jsonplaceholder.typicode.com";
  @override
  Future<UserModel> deleteUser(int identifiant) {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserModel>> fetchAllUsers() async {
    List<UserModel> users = [];
     try {
       final response = await http.get(Uri.parse("$_baseUrl/users"));
       if(response.statusCode == 200){
        print(response.body);
        // Traitement avec Userdto, UserModel
        //Important !!!

        //1. recuperation de resultat
        final resultat = jsonDecode(response.body);

        //2. convertir le resultat en liste map strinf dynamic
        List<Map<String, dynamic>> contenu = List<Map<String, dynamic>>.from(resultat,
        );

        //3. convertir contenu en List<UserModel>
        users = contenu.map((utilisateurEncours){
            //3.1 Convertir l'utilisateur  encoursDTo

            UserDto dto =   UserDto.fromJson(utilisateurEncours);

            //3.2 Convertir le dto en model
            UserModel user =  UserModel(identifiant: dto.id, prenomNom: dto.name, nomUtilisateur: dto.username, emailUtilisateur: dto.email);
            //3.3 on returne le usermodel dans la liste 
            return user;
        }).toList();
        return users;
       }else{
        throw Exception("Erreur de chargement d'utilisateur  ");
       }
     } catch (e) {
      print("erreur de chargement");
      rethrow; //Important
       
     }
    
  }

  @override
  Future<UserModel> fetchuser(int identifiant) {
    // TODO: implement fetchuser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> updateUser(UserModel user) {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}