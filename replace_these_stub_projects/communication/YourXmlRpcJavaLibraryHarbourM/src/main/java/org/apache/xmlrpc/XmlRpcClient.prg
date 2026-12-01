// Generated Code Do Not Modify
// package org.apache.xmlrpc
#include "hbclass.ch"

CREATE CLASS XmlRpcClient INHERIT JObject
   VAR f_url
   METHOD initFields_XmlRpcClient()
   METHOD jifaces()
   METHOD jinit_XmlRpcClient_1(l_url)
   METHOD getURL_0()
   METHOD setBasicAuthentication_2(l_user, l_password)
   METHOD execute_2(l_method, l_params)
   METHOD executeWithCrypt_3(l_method, l_params, l_cryptInterface)
ENDCLASS

CREATE CLASS XmlRpcClient_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlRpcClient_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlRpcClient_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlRpcClient_jstatics
   RETURN Self

METHOD initFields_XmlRpcClient() CLASS XmlRpcClient
   XmlRpcClient_jcls()
   RETURN Self

METHOD jifaces() CLASS XmlRpcClient
   RETURN " XmlRpcHandler " + ::JObject:jifaces()

    
METHOD jinit_XmlRpcClient_1(l_url) CLASS XmlRpcClient
   ::JObject:jinit_JObject_0()
   ::initFields_XmlRpcClient()
        Self:f_url := URL():jinit_URL_1( l_url )
   RETURN Self

    
METHOD getURL_0() CLASS XmlRpcClient
        RETURN Self:f_url

    
METHOD setBasicAuthentication_2(l_user, l_password) CLASS XmlRpcClient
    RETURN NIL

    
METHOD execute_2(l_method, l_params) CLASS XmlRpcClient
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT

    
METHOD executeWithCrypt_3(l_method, l_params, l_cryptInterface) CLASS XmlRpcClient
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT



