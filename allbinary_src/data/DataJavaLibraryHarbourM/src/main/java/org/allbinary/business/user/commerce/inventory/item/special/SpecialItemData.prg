// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.special
#include "hbclass.ch"

CREATE CLASS SpecialItemData INHERIT JObject
   METHOD initFields_SpecialItemData()
   METHOD jinit_SpecialItemData_0()
ENDCLASS

CREATE CLASS SpecialItemData_jstatics
   VAR f_START_TIME INIT e"SPECIALITEM_START_TIME"
   VAR f_END_TIME INIT e"SPECIALITEM_END_TIME"
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialItemData_jstatics
   RETURN Self

METHOD initFields_SpecialItemData() CLASS SpecialItemData
   SpecialItemData_jcls()
   RETURN Self

METHOD jinit_SpecialItemData_0() CLASS SpecialItemData
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialItemData()
   RETURN Self



