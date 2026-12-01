// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.custom
#include "hbclass.ch"

CREATE CLASS CustomItemData INHERIT JObject
   METHOD initFields_CustomItemData()
   METHOD jinit_CustomItemData_0()
ENDCLASS

CREATE CLASS CustomItemData_jstatics
   VAR f_PACKAGE INIT e"CUSTOMITEM_PACKAGE"
   METHOD jclinit()
ENDCLASS

FUNCTION CustomItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemData_jstatics
   RETURN Self

METHOD initFields_CustomItemData() CLASS CustomItemData
   CustomItemData_jcls()
   RETURN Self

METHOD jinit_CustomItemData_0() CLASS CustomItemData
   ::JObject:jinit_JObject_0()
   ::initFields_CustomItemData()
   RETURN Self



