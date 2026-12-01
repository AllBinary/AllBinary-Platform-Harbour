// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS DomData INHERIT JObject
   METHOD initFields_DomData()
   METHOD jinit_DomData_0()
ENDCLASS

CREATE CLASS DomData_jstatics
   VAR f_ID INIT e"id"
   VAR f_CHILD INIT e"child"
   VAR f_NAME INIT e"name"
   VAR f_VALUE INIT e"value"
   VAR f_INDEX INIT e"index"
   METHOD jclinit()
ENDCLASS

FUNCTION DomData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomData_jstatics
   RETURN Self

METHOD initFields_DomData() CLASS DomData
   DomData_jcls()
   RETURN Self

    
METHOD jinit_DomData_0() CLASS DomData
   ::JObject:jinit_JObject_0()
   ::initFields_DomData()
   RETURN Self



