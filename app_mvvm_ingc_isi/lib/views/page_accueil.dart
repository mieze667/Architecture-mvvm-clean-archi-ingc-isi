import 'package:app_mvvm_ingc_isi/app_state.dart';
import 'package:app_mvvm_ingc_isi/repositories/api_user_repository.dart';
import 'package:app_mvvm_ingc_isi/view_model/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm; //

  @override
  void initState() {
    super.initState();

  _uvm = UserViewModel(ApiUserRepository());

  _recupereUsers(); 
   
  }

  Future<void> _recupereUsers() async{
    setState(() {
      
    });
    await _uvm.chargementUtilisateur();
    setState(() {});
  }
  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(onPressed:  (){
            print("Passer en mode clair ");
            AppState().themechoisi = ThemeMode.light; // Modification de la variable
            AppState().update(() {});  // rebuilder toutes les pages abonnees
          }, icon: Icon(Icons.light_mode),
          ),
          IconButton(onPressed: (){
            print("Passer en mode sombre");
            AppState().themechoisi = ThemeMode.dark;
            AppState().update(() {});
          }, icon: Icon(Icons.dark_mode),
          ),
        ],
      ),
      body: Center(
        child:  _buildBody(context)
      ),
    );
  }

  Widget _buildBody(BuildContext context){
        //1.chargement en cours, on affiche le chargeur

        if (_uvm.isLoading){
          return CircularProgressIndicator();
        }

        //2. si une erreur 
        if (_uvm.erreur != null){
          return Text("une erreur est survenue : ${_uvm.erreur!}",
          style: TextStyle(
            color: Theme.of(context).colorScheme.error
          ),
          );
        }

        //3 Si list vide 
        if (_uvm.utilisateurs.isEmpty){
          return Text("Aucun utilisateur trouvé");
        }

        //4.  pas besoin d'un if , car  ace niveau, obligatoirement la variable utilisateurs contient des utilisateurs
        //Donc , on retourne l ListView
        return ListView.separated(itemBuilder: (context, index){
          //Recuperation de l'utilisteur encours
          final user = _uvm.utilisateurs[index];
          return ListTile(
            title: Text(user.prenomNom),
            subtitle: Text(user.emailUtilisateur),
            leading: CircleAvatar(
              radius: 40,
              backgroundImage: NetworkImage("https://i.pravatar.cc/160?img=${user.identifiant}"),
            ),
          );
        }, separatorBuilder: (context, index) =>Divider(height: 3), itemCount: _uvm.utilisateurs.length);
  }
}