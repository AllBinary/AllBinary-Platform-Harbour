// Generated Code Do Not Modify
// package org.allbinary.business.user.commerce.inventory.item
#include "hbclass.ch"

CREATE CLASS ItemInfo INHERIT JObject
   VAR f_type
   VAR f_view
   VAR f_data
   VAR f_creationDate
   VAR f_lastModified
   METHOD initFields_ItemInfo()
   METHOD jinit_ItemInfo_0()
ENDCLASS

CREATE CLASS ItemInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ItemInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemInfo_jstatics
   RETURN Self

METHOD initFields_ItemInfo() CLASS ItemInfo
   ItemInfo_jcls()
   RETURN Self

    
METHOD jinit_ItemInfo_0() CLASS ItemInfo
   ::JObject:jinit_JObject_0()
   ::initFields_ItemInfo()
   RETURN Self



