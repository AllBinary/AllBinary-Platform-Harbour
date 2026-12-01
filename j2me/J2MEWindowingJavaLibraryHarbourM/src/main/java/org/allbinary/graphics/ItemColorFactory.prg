// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS ItemColorFactory INHERIT JObject
   VAR f_INVERT_PAINT INIT 0
   VAR f_PAINT INIT 0
   VAR f_TEXT_FIELD_NO_FOCUS INIT 0
   METHOD initFields_ItemColorFactory()
   METHOD jinit_ItemColorFactory_0()
ENDCLASS

CREATE CLASS ItemColorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ItemColorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ItemColorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ItemColorFactory_jstatics
    ::f_instance := ItemColorFactory():jinit_ItemColorFactory_0()
   RETURN Self

METHOD initFields_ItemColorFactory() CLASS ItemColorFactory
   ItemColorFactory_jcls()
    ::f_INVERT_PAINT := JR_I32( 0xFF000000 )
    ::f_PAINT := JR_I32( 0xFFe07718 )
    ::f_TEXT_FIELD_NO_FOCUS := 0x7F7F7F
   RETURN Self

METHOD jinit_ItemColorFactory_0() CLASS ItemColorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ItemColorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS ItemColorFactory_jstatics
        RETURN ItemColorFactory_jcls():f_instance



