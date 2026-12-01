// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.types
#include "hbclass.ch"

CREATE CLASS CheckType INHERIT JObject
   VAR f_types
   METHOD initFields_CheckType()
   METHOD jinit_CheckType_0()
ENDCLASS

CREATE CLASS CheckType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CheckType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CheckType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CheckType_jstatics
   RETURN Self

METHOD initFields_CheckType() CLASS CheckType
   CheckType_jcls()
    ::f_types := { e"Check", e"Money Order", e"Cashiers Check" }
   RETURN Self

    
METHOD jinit_CheckType_0() CLASS CheckType
   ::JObject:jinit_JObject_0()
   ::initFields_CheckType()
   RETURN Self



