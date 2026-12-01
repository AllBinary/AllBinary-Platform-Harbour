// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
#include "hbclass.ch"

CREATE CLASS EchoResponseTypeThreeData INHERIT JObject
   METHOD initFields_EchoResponseTypeThreeData()
   METHOD jinit_EchoResponseTypeThreeData_0()
ENDCLASS

CREATE CLASS EchoResponseTypeThreeData_jstatics
   VAR f_NAME INIT e"ECHOTYPE3"
   METHOD jclinit()
ENDCLASS

FUNCTION EchoResponseTypeThreeData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EchoResponseTypeThreeData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EchoResponseTypeThreeData_jstatics
   RETURN Self

METHOD initFields_EchoResponseTypeThreeData() CLASS EchoResponseTypeThreeData
   EchoResponseTypeThreeData_jcls()
   RETURN Self

    
METHOD jinit_EchoResponseTypeThreeData_0() CLASS EchoResponseTypeThreeData
   ::JObject:jinit_JObject_0()
   ::initFields_EchoResponseTypeThreeData()
   RETURN Self



