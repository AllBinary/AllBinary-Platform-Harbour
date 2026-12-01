// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS NameSpaceRequestParamData INHERIT JObject
   METHOD initFields_NameSpaceRequestParamData()
   METHOD jinit_NameSpaceRequestParamData_0()
ENDCLASS

CREATE CLASS NameSpaceRequestParamData_jstatics
   VAR f_NAME INIT e"NAMESPACE_REQUESTDATA_NAME"
   VAR f_VALUE INIT e"INPUT_VALUE"
   VAR f_PROPERTIES INIT e"_PROPERTIES_"
   VAR f_SEP INIT e"_DOT_"
   VAR f_PROPERTIESSEPARATOR INIT e"_PROPDOT_"
   VAR f_DOCUMENT INIT e"NAMESPACE_REQUESTDATA_DOCUMENT"
   METHOD jclinit()
ENDCLASS

FUNCTION NameSpaceRequestParamData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NameSpaceRequestParamData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NameSpaceRequestParamData_jstatics
   RETURN Self

METHOD initFields_NameSpaceRequestParamData() CLASS NameSpaceRequestParamData
   NameSpaceRequestParamData_jcls()
   RETURN Self

    
METHOD jinit_NameSpaceRequestParamData_0() CLASS NameSpaceRequestParamData
   ::JObject:jinit_JObject_0()
   ::initFields_NameSpaceRequestParamData()
   RETURN Self



