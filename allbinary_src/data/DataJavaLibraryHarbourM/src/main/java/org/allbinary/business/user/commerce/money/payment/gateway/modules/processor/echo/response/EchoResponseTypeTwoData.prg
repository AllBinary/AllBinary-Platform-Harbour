// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
#include "hbclass.ch"

CREATE CLASS EchoResponseTypeTwoData INHERIT JObject
   METHOD initFields_EchoResponseTypeTwoData()
   METHOD jinit_EchoResponseTypeTwoData_0()
ENDCLASS

CREATE CLASS EchoResponseTypeTwoData_jstatics
   VAR f_NAME INIT e"ECHOTYPE2"
   METHOD jclinit()
ENDCLASS

FUNCTION EchoResponseTypeTwoData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EchoResponseTypeTwoData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EchoResponseTypeTwoData_jstatics
   RETURN Self

METHOD initFields_EchoResponseTypeTwoData() CLASS EchoResponseTypeTwoData
   EchoResponseTypeTwoData_jcls()
   RETURN Self

    
METHOD jinit_EchoResponseTypeTwoData_0() CLASS EchoResponseTypeTwoData
   ::JObject:jinit_JObject_0()
   ::initFields_EchoResponseTypeTwoData()
   RETURN Self



