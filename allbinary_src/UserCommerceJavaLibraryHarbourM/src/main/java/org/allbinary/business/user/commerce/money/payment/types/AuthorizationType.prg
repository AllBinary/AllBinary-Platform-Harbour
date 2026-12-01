// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS AuthorizationType INHERIT JObject
   VAR f_name
   METHOD initFields_AuthorizationType()
   METHOD jinit_AuthorizationType_1(l_name)
   METHOD toString_0()
ENDCLASS

CREATE CLASS AuthorizationType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AuthorizationType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AuthorizationType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AuthorizationType_jstatics
   RETURN Self

METHOD initFields_AuthorizationType() CLASS AuthorizationType
   AuthorizationType_jcls()
   RETURN Self

    
METHOD jinit_AuthorizationType_1(l_name) CLASS AuthorizationType
   ::JObject:jinit_JObject_0()
   ::initFields_AuthorizationType()
        Self:f_name := l_name
   RETURN Self

    
METHOD toString_0() CLASS AuthorizationType
        RETURN Self:f_name



