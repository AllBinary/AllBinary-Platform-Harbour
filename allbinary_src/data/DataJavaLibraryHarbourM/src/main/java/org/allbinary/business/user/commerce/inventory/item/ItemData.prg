// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS ItemData INHERIT JObject
   METHOD initFields_ItemData()
   METHOD jinit_ItemData_0()
ENDCLASS

CREATE CLASS ItemData_jstatics
   VAR f_ITEM INIT e"ITEM"
   METHOD jclinit()
ENDCLASS

FUNCTION ItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemData_jstatics
   RETURN Self

METHOD initFields_ItemData() CLASS ItemData
   ItemData_jcls()
   RETURN Self

METHOD jinit_ItemData_0() CLASS ItemData
   ::JObject:jinit_JObject_0()
   ::initFields_ItemData()
   RETURN Self



