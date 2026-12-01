// Generated Code Do Not Modify
// package org.allbinary.logic.java.number
#include "hbclass.ch"

CREATE CLASS LongData INHERIT JObject
   METHOD initFields_LongData()
   METHOD jinit_LongData_0()
ENDCLASS

CREATE CLASS LongData_jstatics
   VAR f_MAX_LONG_LENGTH INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION LongData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LongData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LongData_jstatics
    ::f_MAX_LONG_LENGTH := Long_jcls():f_MAX_VALUE:toString_0():length_0()
   RETURN Self

METHOD initFields_LongData() CLASS LongData
   LongData_jcls()
   RETURN Self

    
METHOD jinit_LongData_0() CLASS LongData
   ::JObject:jinit_JObject_0()
   ::initFields_LongData()
   RETURN Self



