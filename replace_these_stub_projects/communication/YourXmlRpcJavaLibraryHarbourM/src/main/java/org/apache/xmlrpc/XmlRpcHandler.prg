// Generated Code Do Not Modify
// package org.apache.xmlrpc
#include "hbclass.ch"

CREATE CLASS XmlRpcHandler INHERIT JObject
   METHOD jinit_XmlRpcHandler_0()
   METHOD execute_2(l_method, l_params)
ENDCLASS

CREATE CLASS XmlRpcHandler_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlRpcHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlRpcHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlRpcHandler_jstatics
   RETURN Self

METHOD jinit_XmlRpcHandler_0() CLASS XmlRpcHandler
   RETURN Self

    
METHOD execute_2(l_method, l_params) CLASS XmlRpcHandler
   Break( JR_AbstractMethod( "execute" ) )
   RETURN NIL



