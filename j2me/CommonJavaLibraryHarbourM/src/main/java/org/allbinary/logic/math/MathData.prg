// Generated Code Do Not Modify
// package org.allbinary.logic.math
#include "hbclass.ch"

CREATE CLASS MathData INHERIT JObject
   VAR f_EQUALS
   VAR f_PLUS
   VAR f_GREATER_THAN
   VAR f_MINUS
   VAR f_DIVIDE
   VAR f_MULTIPLY
   METHOD initFields_MathData()
   METHOD jinit_MathData_0()
ENDCLASS

CREATE CLASS MathData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MathData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MathData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MathData_jstatics
    ::f_instance := MathData():jinit_MathData_0()
   RETURN Self

METHOD initFields_MathData() CLASS MathData
   MathData_jcls()
    ::f_PLUS := e"+"
    ::f_GREATER_THAN := e">"
   RETURN Self

    
METHOD getInstance_0() CLASS MathData_jstatics
        RETURN MathData_jcls():f_instance

    
METHOD jinit_MathData_0() CLASS MathData
   LOCAL l_commonSeps
   ::JObject:jinit_JObject_0()
   ::initFields_MathData()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        Self:f_EQUALS := l_commonSeps:f_EQUALS
        Self:f_MINUS := l_commonSeps:f_DASH
        Self:f_DIVIDE := l_commonSeps:f_FORWARD_SLASH
        Self:f_MULTIPLY := CommonPhoneStrings_jcls():getInstance_0():f_STAR
   RETURN Self



