// Generated Code Do Not Modify
// package org.allbinary.business.user.group
#include "hbclass.ch"

CREATE CLASS GroupData INHERIT JObject
   METHOD initFields_GroupData()
   METHOD jinit_GroupData_0()
ENDCLASS

CREATE CLASS GroupData_jstatics
   VAR f_NAME INIT e"GROUP_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION GroupData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GroupData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GroupData_jstatics
   RETURN Self

METHOD initFields_GroupData() CLASS GroupData
   GroupData_jcls()
   RETURN Self

    
METHOD jinit_GroupData_0() CLASS GroupData
   ::JObject:jinit_JObject_0()
   ::initFields_GroupData()
   RETURN Self



