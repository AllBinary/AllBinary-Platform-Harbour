// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS MultipartRequestParamsData INHERIT JObject
   MESSAGE initFields_MultipartRequestParamsData METHOD jm1()
   METHOD jinit_MultipartRequestParamsData_0()
ENDCLASS

CREATE CLASS MultipartRequestParamsData_jstatics
   VAR f_HASHMAP INIT e"MULTIPART_REQUEST_HASHMAP"
   METHOD jclinit()
ENDCLASS

FUNCTION MultipartRequestParamsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipartRequestParamsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipartRequestParamsData_jstatics
   RETURN Self

METHOD jm1() CLASS MultipartRequestParamsData
   MultipartRequestParamsData_jcls()
   RETURN Self

    
METHOD jinit_MultipartRequestParamsData_0() CLASS MultipartRequestParamsData
   ::JObject:jinit_JObject_0()
   ::initFields_MultipartRequestParamsData()
   RETURN Self



