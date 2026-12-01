// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory
#include "hbclass.ch"

CREATE CLASS InventoryData INHERIT JObject
   METHOD initFields_InventoryData()
   METHOD jinit_InventoryData_0()
ENDCLASS

CREATE CLASS InventoryData_jstatics
   VAR f_INVENTORY INIT e"INVENTORY"
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryData_jstatics
   RETURN Self

METHOD initFields_InventoryData() CLASS InventoryData
   InventoryData_jcls()
   RETURN Self

METHOD jinit_InventoryData_0() CLASS InventoryData
   ::JObject:jinit_JObject_0()
   ::initFields_InventoryData()
   RETURN Self



