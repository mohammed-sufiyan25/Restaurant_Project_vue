component extends="base" {
    property name="user" inject="userServices";

    function signUp(event, rc, prc){
        try {
            var res = user.signUp(rc);
            return true;
        } catch (any e) {
            writeDump(e);abort;
        }
    }

    function getUsers(event, rc, prc){
        var getUser = user.getUsers();
        return getUser;
    }

    function addRestro(event, rc, prc){
        try {
            var res = user.addRestro(rc);
            return true;
        } catch (any e) {
            writeDump(e);abort;
        }
    }

    function login(event, rc, prc){
        try {
            var userLog = user.login(rc);
            return userLog;
        } catch (any e) {
            writeDump(e);abort;
        }
    }

    function getResById(event, rc, prc){
        try {
            var getRes = user.getResById(rc);
            return getRes;
        } catch (any e) {
            writeDump(e);abort;
        }
    }

    function updateResData(event, rc, prc){
        try {
            var updRestro = user.updateResData(rc);
            return true;
        } catch (any e) {
            writeDump(e);abort;
        }
    }

    function delRestrodata(event, rc, prc){
        try {
            var delRestro = user.delRestrodata(rc);
            return true;
        } catch (any e) {
            writeDump(e);abort;
        }
        writeDump(rc);abort;
    }
}