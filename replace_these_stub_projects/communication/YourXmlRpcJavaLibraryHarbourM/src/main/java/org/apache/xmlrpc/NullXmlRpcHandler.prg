// Generated Code Do Not Modify
// package org.apache.xmlrpc
#include "hbclass.ch"

CREATE CLASS NullXmlRpcHandler INHERIT JObject
   METHOD initFields_NullXmlRpcHandler()
   METHOD jifaces()
   METHOD jinit_NullXmlRpcHandler_0()
   METHOD execute_2(l_method, l_params)
ENDCLASS

CREATE CLASS NullXmlRpcHandler_jstatics
   VAR f_NULL_XML_RPC_HANDLER
   METHOD jclinit()
ENDCLASS

FUNCTION NullXmlRpcHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullXmlRpcHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullXmlRpcHandler_jstatics
    ::f_NULL_XML_RPC_HANDLER := NullXmlRpcHandler():jinit_NullXmlRpcHandler_0()
   RETURN Self

METHOD initFields_NullXmlRpcHandler() CLASS NullXmlRpcHandler
   NullXmlRpcHandler_jcls()
   RETURN Self

METHOD jifaces() CLASS NullXmlRpcHandler
   RETURN " XmlRpcHandler " + ::JObject:jifaces()

METHOD jinit_NullXmlRpcHandler_0() CLASS NullXmlRpcHandler
   ::JObject:jinit_JObject_0()
   ::initFields_NullXmlRpcHandler()
   RETURN Self

    
METHOD execute_2(l_method, l_params) CLASS NullXmlRpcHandler
        RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT



