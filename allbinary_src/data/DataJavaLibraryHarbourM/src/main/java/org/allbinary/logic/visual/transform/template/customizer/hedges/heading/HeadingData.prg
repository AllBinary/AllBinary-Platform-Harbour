// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
#include "hbclass.ch"

CREATE CLASS HeadingData INHERIT JObject
   METHOD initFields_HeadingData()
   METHOD jinit_HeadingData_0()
ENDCLASS

CREATE CLASS HeadingData_jstatics
   VAR f_NAME INIT e"HEADER_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION HeadingData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HeadingData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HeadingData_jstatics
   RETURN Self

METHOD initFields_HeadingData() CLASS HeadingData
   HeadingData_jcls()
   RETURN Self

    
METHOD jinit_HeadingData_0() CLASS HeadingData
   ::JObject:jinit_JObject_0()
   ::initFields_HeadingData()
   RETURN Self



