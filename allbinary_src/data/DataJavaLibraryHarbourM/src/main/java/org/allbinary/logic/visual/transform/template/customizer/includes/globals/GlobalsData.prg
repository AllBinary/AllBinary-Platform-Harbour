// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.globals
#include "hbclass.ch"

CREATE CLASS GlobalsData INHERIT JObject
   METHOD initFields_GlobalsData()
   METHOD jinit_GlobalsData_0()
ENDCLASS

CREATE CLASS GlobalsData_jstatics
   VAR f_NAME INIT e"GLOBALS_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GlobalsData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GlobalsData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GlobalsData_jstatics
   RETURN Self

METHOD initFields_GlobalsData() CLASS GlobalsData
   GlobalsData_jcls()
   RETURN Self

    
METHOD jinit_GlobalsData_0() CLASS GlobalsData
   ::JObject:jinit_JObject_0()
   ::initFields_GlobalsData()
   RETURN Self



