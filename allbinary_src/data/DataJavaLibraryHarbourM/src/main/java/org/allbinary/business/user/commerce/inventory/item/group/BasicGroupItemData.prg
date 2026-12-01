// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item.group
#include "hbclass.ch"

CREATE CLASS BasicGroupItemData INHERIT JObject
   METHOD initFields_BasicGroupItemData()
   METHOD jinit_BasicGroupItemData_0()
ENDCLASS

CREATE CLASS BasicGroupItemData_jstatics
   VAR f_ITEM_ONE INIT e"BASICGROUPITEM_ONE"
   VAR f_ITEM_TWO INIT e"BASICGROUPITEM_TWO"
   VAR f_ITEM_THREE INIT e"BASICGROUPITEM_THREE"
   VAR f_ITEM_FOUR INIT e"BASICGROUPITEM_FOUR"
   VAR f_ITEM_FIVE INIT e"BASICGROUPITEM_FIVE"
   VAR f_ITEM_SIX INIT e"BASICGROUPITEM_SIX"
   VAR f_ITEM_SEVEN INIT e"BASICGROUPITEM_SEVEN"
   VAR f_ITEM_EIGHT INIT e"BASICGROUPITEM_EIGHT"
   VAR f_ITEM_NINE INIT e"BASICGROUPITEM_NINE"
   VAR f_ITEM_TEN INIT e"BASICGROUPITEM_TEN"
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGroupItemData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGroupItemData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGroupItemData_jstatics
   RETURN Self

METHOD initFields_BasicGroupItemData() CLASS BasicGroupItemData
   BasicGroupItemData_jcls()
   RETURN Self

METHOD jinit_BasicGroupItemData_0() CLASS BasicGroupItemData
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGroupItemData()
   RETURN Self



