// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS PathData INHERIT JObject
   VAR f_OFFSET INIT 0
   METHOD initFields_PathData()
   METHOD jinit_PathData_0()
ENDCLASS

CREATE CLASS PathData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PathData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathData_jstatics
    ::f_instance := PathData():jinit_PathData_0()
   RETURN Self

METHOD initFields_PathData() CLASS PathData
   PathData_jcls()
    ::f_OFFSET := 400
   RETURN Self

METHOD jinit_PathData_0() CLASS PathData
   ::JObject:jinit_JObject_0()
   ::initFields_PathData()
   RETURN Self

    
METHOD getInstance_0() CLASS PathData_jstatics
        RETURN PathData_jcls():f_instance



