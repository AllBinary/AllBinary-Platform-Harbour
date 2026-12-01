// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
#include "hbclass.ch"

CREATE CLASS EchoResponseTypeOneData INHERIT JObject
   METHOD initFields_EchoResponseTypeOneData()
   METHOD jinit_EchoResponseTypeOneData_0()
ENDCLASS

CREATE CLASS EchoResponseTypeOneData_jstatics
   VAR f_NAME INIT e"ECHOTYPE1"
   METHOD jclinit()
ENDCLASS

FUNCTION EchoResponseTypeOneData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EchoResponseTypeOneData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EchoResponseTypeOneData_jstatics
   RETURN Self

METHOD initFields_EchoResponseTypeOneData() CLASS EchoResponseTypeOneData
   EchoResponseTypeOneData_jcls()
   RETURN Self

    
METHOD jinit_EchoResponseTypeOneData_0() CLASS EchoResponseTypeOneData
   ::JObject:jinit_JObject_0()
   ::initFields_EchoResponseTypeOneData()
   RETURN Self



