
component accessors="true" {

    function signUp(userParams){
        var queryObj = new query();
        queryObj.addparam(name="name", value=arguments.userparams.name);
        queryObj.addparam(name="email", value=arguments.userparams.email);
        queryObj.addparam(name="password", value=arguments.userparams.password);
        var insUsers = "INSERT INTO users(name, email, password)VALUES(:name, :email, :password)";
        queryObj.setSQL(insUsers);
        queryObj.execute().getResult();
    }

    function getUsers(){
        var queryObj = new query();
        var getUser = 'SELECT * FROM restro_list';
        queryObj.setSQL(getUser);
        return queryObj.execute().getResult();
    }

    function addRestro(userparams){
        var queryObj = new query();
        queryObj.addparam(name="name", value=arguments.userparams.name);
        queryObj.addparam(name="address", value=arguments.userparams.address);
        queryObj.addparam(name="contact", value=arguments.userparams.contact);
        var insRestro = "INSERT INTO restro_list(name, address, contact)VALUES(:name, :address, :contact)";
        queryObj.setSQL(insRestro);
        queryObj.execute().getResult();
    }

    function login(userParams){
        var queryObj = new query();
        queryObj.addparam(name="email", value=arguments.userparams.email);
        queryObj.addparam(name="password", value=arguments.userparams.password);
        var getLogin = "SELECT * FROM users WHERE email = :email AND password = :password";
        queryObj.setSQL(getLogin);
        return queryObj.execute().getResult();
    }

    function getResById(userParams){
        var queryObj = new query();
        queryObj.addparam(name="id", value=arguments.userparams.userId);
        var getUserById = "SELECT * FROM restro_list WHERE id = :id";
        queryObj.setSQL(getUserById);
        return queryObj.execute().getResult();
    }

    function updateResData(userParams){
        var queryObj = new query();
        queryObj.addparam(name="id", value=arguments.userParams.id);
        queryObj.addparam(name="name", value=arguments.userParams.name);
        queryObj.addparam(name="address", value=arguments.userParams.address);
        queryObj.addparam(name="contact", value=arguments.userParams.contact);
        var updRestro = "UPDATE restro_list SET name = :name, address = :address, contact = :contact WHERE id = :id";
        queryObj.setSQL(updRestro);
        queryObj.execute().getResult();
    }

    function delRestrodata(userParams){
        var queryObj = new query();
        queryObj.addparam(name="id", value=arguments.userparams.id);
        var delRestro = "DELETE FROM restro_list WHERE id = :id";
        queryObj.setSQL(delRestro);
        queryObj.execute().getResult();
    }
}