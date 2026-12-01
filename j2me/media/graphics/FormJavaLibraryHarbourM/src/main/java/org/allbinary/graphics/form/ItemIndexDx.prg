// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS ItemIndexDx INHERIT JObject
   METHOD initFields_ItemIndexDx()
   METHOD jinit_ItemIndexDx_0()
   METHOD getDx_4(l_index, l_item, l_dx, l_dy)
ENDCLASS

CREATE CLASS ItemIndexDx_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ItemIndexDx_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemIndexDx_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemIndexDx_jstatics
    ::f_instance := ItemIndexDx():jinit_ItemIndexDx_0()
   RETURN Self

METHOD initFields_ItemIndexDx() CLASS ItemIndexDx
   ItemIndexDx_jcls()
   RETURN Self

METHOD jinit_ItemIndexDx_0() CLASS ItemIndexDx
   ::JObject:jinit_JObject_0()
   ::initFields_ItemIndexDx()
   RETURN Self

    
METHOD getInstance_0() CLASS ItemIndexDx_jstatics
        RETURN ItemIndexDx_jcls():f_instance

    
METHOD getDx_4(l_index, l_item, l_dx, l_dy) CLASS ItemIndexDx
        RETURN 0



