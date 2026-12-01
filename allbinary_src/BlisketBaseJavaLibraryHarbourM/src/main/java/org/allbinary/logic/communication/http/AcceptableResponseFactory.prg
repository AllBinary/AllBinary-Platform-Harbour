// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http
#include "hbclass.ch"

CREATE CLASS AcceptableResponseFactory INHERIT JObject
   VAR f_HTML
   VAR f_WML
   VAR f_VXML
   METHOD initFields_AcceptableResponseFactory()
   METHOD jinit_AcceptableResponseFactory_0()
ENDCLASS

CREATE CLASS AcceptableResponseFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AcceptableResponseFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AcceptableResponseFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AcceptableResponseFactory_jstatics
    ::f_instance := AcceptableResponseFactory():jinit_AcceptableResponseFactory_0()
   RETURN Self

METHOD initFields_AcceptableResponseFactory() CLASS AcceptableResponseFactory
   AcceptableResponseFactory_jcls()
    ::f_HTML := AcceptableResponse():jinit_AcceptableResponse_3( e"text/html", e"html", 0 )
    ::f_WML := AcceptableResponse():jinit_AcceptableResponse_3( e"text/wml", e"wml", 1 )
    ::f_VXML := AcceptableResponse():jinit_AcceptableResponse_3( e"text/vxml", e"vxml", 2 )
   RETURN Self

METHOD jinit_AcceptableResponseFactory_0() CLASS AcceptableResponseFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AcceptableResponseFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS AcceptableResponseFactory_jstatics
        RETURN AcceptableResponseFactory_jcls():f_instance



