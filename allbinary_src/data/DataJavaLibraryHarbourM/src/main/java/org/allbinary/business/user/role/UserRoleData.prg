// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS UserRoleData INHERIT JObject
   METHOD initFields_UserRoleData()
   METHOD jinit_UserRoleData_0()
ENDCLASS

CREATE CLASS UserRoleData_jstatics
   VAR f_NAME INIT e"ROLE"
   METHOD jclinit()
ENDCLASS

FUNCTION UserRoleData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserRoleData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserRoleData_jstatics
   RETURN Self

METHOD initFields_UserRoleData() CLASS UserRoleData
   UserRoleData_jcls()
   RETURN Self

    
METHOD jinit_UserRoleData_0() CLASS UserRoleData
   ::JObject:jinit_JObject_0()
   ::initFields_UserRoleData()
   RETURN Self



