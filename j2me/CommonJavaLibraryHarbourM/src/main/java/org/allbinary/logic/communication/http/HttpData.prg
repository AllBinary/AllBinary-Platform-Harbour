// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http
#include "hbclass.ch"

CREATE CLASS HttpData INHERIT JObject
   VAR f_EQUALS
   VAR f_PARAM_SEP
   VAR f_URL_PARAM_SEP
   VAR f_URL_LABEL
   METHOD initFields_HttpData()
   METHOD jinit_HttpData_0()
ENDCLASS

CREATE CLASS HttpData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION HttpData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HttpData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HttpData_jstatics
    ::f_instance := HttpData():jinit_HttpData_0()
   RETURN Self

METHOD initFields_HttpData() CLASS HttpData
   HttpData_jcls()
    ::f_URL_LABEL := e"Url: "
   RETURN Self

    
METHOD getInstance_0() CLASS HttpData_jstatics
        RETURN HttpData_jcls():f_instance

    
METHOD jinit_HttpData_0() CLASS HttpData
   LOCAL l_commonSeps
   ::JObject:jinit_JObject_0()
   ::initFields_HttpData()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        Self:f_EQUALS := l_commonSeps:f_EQUALS
        Self:f_PARAM_SEP := l_commonSeps:f_AMPERSAND
        Self:f_URL_PARAM_SEP := l_commonSeps:f_QUESTION
   RETURN Self



