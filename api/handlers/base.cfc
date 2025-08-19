<cfscript>
    
    component displayname="base" output="false" extends="coldbox.system.EventHandler"
    {
        function preHandler( event, rc, prc ) {
            event.setHTTPHeader(
                name = "Access-Control-Allow-Origin",
                value = event.getHTTPHeader( "Origin", "*" )
            );
            event.setHTTPHeader(
                name = "Access-Control-Allow-Credentials",
                value = true
            );
            event.setHTTPHeader(
                name = "Access-Control-Allow-Methods",
                value =  "GET, POST, OPTIONS, DELETE"
                // value =  event.getHTTPMethod()
            );
            event.setHTTPHeader(
                name = "Access-Control-Allow-Headers",
                value =  "Content-Type,Content-Length,Authorization,Cookie,stationTZOffset,xsrfCookieName,xsrfHeaderName"
            );
        } 
    }
</cfscript>