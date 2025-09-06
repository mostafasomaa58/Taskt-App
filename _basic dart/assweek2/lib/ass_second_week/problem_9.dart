abstract class DataClient {
  String getDataUser();
}

class RemoteClient implements DataClient {
  @override
  String getDataUser() {
    return "data user from remote";
  }
}

class LocalClient implements DataClient {
  @override
  String getDataUser() {
    return "data user from local";
  }
}

class Repository {
  final DataClient remoteClient;
  final DataClient localClient;
  
  Repository(this.remoteClient, this.localClient);

  String getData(bool connectionInternet) {
    if (connectionInternet) {
      return remoteClient.getDataUser();
    } else {
      return localClient.getDataUser();
    }
  }
}
main() {
  Repository repository = Repository(RemoteClient(), LocalClient());
  
  print(repository.getData(true));  
  print(repository.getData(false)); 
}