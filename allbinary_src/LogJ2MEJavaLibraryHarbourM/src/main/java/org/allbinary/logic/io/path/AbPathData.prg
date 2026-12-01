// Generated Code Do Not Modify
// package org.allbinary.logic.io.path
#include "hbclass.ch"

CREATE CLASS AbPathData INHERIT JObject
   VAR f_EXTENSION_SEP
   VAR f_SEPARATORCHAR INIT 0
   VAR f_SEPARATOR
   METHOD initFields_AbPathData()
   METHOD jinit_AbPathData_0()
ENDCLASS

CREATE CLASS AbPathData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbPathData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbPathData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbPathData_jstatics
    ::f_instance := AbPathData():jinit_AbPathData_0()
   RETURN Self

METHOD initFields_AbPathData() CLASS AbPathData
   AbPathData_jcls()
    ::f_EXTENSION_SEP := CommonSeps_jcls():getInstance_0():f_PERIOD
    ::f_SEPARATORCHAR := 47
    ::f_SEPARATOR := CommonSeps_jcls():getInstance_0():f_FORWARD_SLASH
   RETURN Self

    
METHOD getInstance_0() CLASS AbPathData_jstatics
        RETURN AbPathData_jcls():f_instance

    
METHOD jinit_AbPathData_0() CLASS AbPathData
   ::JObject:jinit_JObject_0()
   ::initFields_AbPathData()
   RETURN Self



