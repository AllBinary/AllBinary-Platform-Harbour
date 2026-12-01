// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS CustomItemUtil INHERIT JObject
   VAR f_CUSTOM_ITEM_ARRAY
   METHOD initFields_CustomItemUtil()
   METHOD jinit_CustomItemUtil_0()
ENDCLASS

CREATE CLASS CustomItemUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CustomItemUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomItemUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomItemUtil_jstatics
    ::f_instance := CustomItemUtil():jinit_CustomItemUtil_0()
   RETURN Self

METHOD initFields_CustomItemUtil() CLASS CustomItemUtil
   CustomItemUtil_jcls()
    ::f_CUSTOM_ITEM_ARRAY := JR_NewArray( 0, NIL )
   RETURN Self

METHOD jinit_CustomItemUtil_0() CLASS CustomItemUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CustomItemUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS CustomItemUtil_jstatics
        RETURN CustomItemUtil_jcls():f_instance



