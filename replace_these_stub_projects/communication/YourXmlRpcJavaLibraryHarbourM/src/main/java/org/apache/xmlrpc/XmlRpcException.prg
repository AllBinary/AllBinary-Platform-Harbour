// Generated Code Do Not Modify
// package org.apache.xmlrpc
#include "hbclass.ch"

CREATE CLASS XmlRpcException INHERIT Exception
   METHOD initFields_XmlRpcException()
   METHOD jinit_XmlRpcException_2(l_code, l_message)
ENDCLASS

CREATE CLASS XmlRpcException_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlRpcException_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlRpcException_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlRpcException_jstatics
   RETURN Self

METHOD initFields_XmlRpcException() CLASS XmlRpcException
   XmlRpcException_jcls()
   RETURN Self

    
METHOD jinit_XmlRpcException_2(l_code, l_message) CLASS XmlRpcException
        ::Exception:jinit_Exception_1( l_message )
        ::initFields_XmlRpcException()
   RETURN Self



