class StatusCode{
  StatusCode._();
  static final StatusCode _instance = StatusCode._();
  static StatusCode get instance => _instance;
  bool checkStatusCode(int code){
    if(code == 200 ||code == 201 || code == 204 || code== 409 || code== 400 || code == 405 || code == 404 || code == 500 || code == 401 || code == 302 ){
      return true;
    }
    return false;
  }
}