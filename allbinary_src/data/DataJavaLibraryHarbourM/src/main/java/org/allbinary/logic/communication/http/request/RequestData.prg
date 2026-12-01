// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS RequestData INHERIT JObject
   METHOD initFields_RequestData()
   METHOD jinit_RequestData_0()
ENDCLASS

CREATE CLASS RequestData_jstatics
   VAR f_REQUEST INIT e"REQUESTDATA_REQUEST"
   VAR f_PARAMETER INIT e"REQUESTDATA_PARAMETER"
   VAR f_VIEWS INIT e"REQUESTDATA_VIEWS"
   VAR f_VISITORS INIT e"REQUESTDATA_VISITORS"
   METHOD jclinit()
ENDCLASS

FUNCTION RequestData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RequestData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RequestData_jstatics
   RETURN Self

METHOD initFields_RequestData() CLASS RequestData
   RequestData_jcls()
   RETURN Self

    
METHOD jinit_RequestData_0() CLASS RequestData
   ::JObject:jinit_JObject_0()
   ::initFields_RequestData()
   RETURN Self



