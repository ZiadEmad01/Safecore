
abstract class Validators{
  static String? Validatename(String? name){
    if(name==null||name.trim().isEmpty) {
      return "Name Is Required";
    }
    return null;

  }
  static String? Validatemail(String? email){
    if(email==null||email.trim().isEmpty) {
      return "E-mail Is Required";
    }
    RegExp regExp= RegExp(r'^[\w\.-]+@[\w-]+\.[A-Za-z]{2,}$');
    if(!regExp.hasMatch(email)) {
      return "E-mail Not Correct";
    }
    return null;

  }
  static String? ValidatPassword(String? pass){
    if(pass==null||pass.trim().isEmpty) {
      return "Password Is Required";
    }
    if(pass.length<8) {
      return "Weak Password";
    }
    return null;

  }

}