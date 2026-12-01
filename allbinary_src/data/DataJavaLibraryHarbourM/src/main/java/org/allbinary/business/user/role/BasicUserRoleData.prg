// Generated Code Do Not Modify
// package org.allbinary.business.user.role
#include "hbclass.ch"

CREATE CLASS BasicUserRoleData INHERIT JObject
   METHOD initFields_BasicUserRoleData()
   METHOD jinit_BasicUserRoleData_0()
ENDCLASS

CREATE CLASS BasicUserRoleData_jstatics
   VAR f_NAME INIT e"BASIC_USER_ROLE_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicUserRoleData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicUserRoleData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicUserRoleData_jstatics
   RETURN Self

METHOD initFields_BasicUserRoleData() CLASS BasicUserRoleData
   BasicUserRoleData_jcls()
   RETURN Self

    
METHOD jinit_BasicUserRoleData_0() CLASS BasicUserRoleData
   ::JObject:jinit_JObject_0()
   ::initFields_BasicUserRoleData()
   RETURN Self



