// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.permission
#include "hbclass.ch"

CREATE CLASS PermissionItemData INHERIT JObject
   METHOD initFields_PermissionItemData()
   METHOD jinit_PermissionItemData_0()
ENDCLASS

CREATE CLASS PermissionItemData_jstatics
   VAR f_WHO INIT e"PERMISSIONSITEM_WHO"
   VAR f_WHAT INIT e"PERMISSIONSITEM_WHAT"
   VAR f_TYPE INIT e"PERMISSIONSITEM_TYPE"
   VAR f_START_TIME INIT e"PERMISSIONSITEM_START_TIME"
   VAR f_END_TIME INIT e"PERMISSIONSITEM_END_TIME"
   VAR f_REMOTE_ADDR INIT e"PERMISSIONSITEM_REMOTE_ADDR"
   METHOD jclinit()
ENDCLASS

FUNCTION PermissionItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PermissionItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PermissionItemData_jstatics
   RETURN Self

METHOD initFields_PermissionItemData() CLASS PermissionItemData
   PermissionItemData_jcls()
   RETURN Self

METHOD jinit_PermissionItemData_0() CLASS PermissionItemData
   ::JObject:jinit_JObject_0()
   ::initFields_PermissionItemData()
   RETURN Self



