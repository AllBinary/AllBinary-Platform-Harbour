// Generated Code Do Not Modify
// package org.allbinary.business.user
#include "hbclass.ch"

CREATE CLASS UsersData INHERIT JObject
   METHOD initFields_UsersData()
   METHOD jinit_UsersData_0()
ENDCLASS

CREATE CLASS UsersData_jstatics
   VAR f_NAME INIT e"USERS_NAME"
   METHOD jclinit()
ENDCLASS

FUNCTION UsersData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UsersData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UsersData_jstatics
   RETURN Self

METHOD initFields_UsersData() CLASS UsersData
   UsersData_jcls()
   RETURN Self

    
METHOD jinit_UsersData_0() CLASS UsersData
   ::JObject:jinit_JObject_0()
   ::initFields_UsersData()
   RETURN Self



