// Generated Code Do Not Modify
// package org.allbinary.graphics.font
#include "hbclass.ch"

CREATE CLASS FontDebugFactory INHERIT JObject
   METHOD initFields_FontDebugFactory()
   METHOD jinit_FontDebugFactory_0()
   METHOD setFont_2(l_font, l_graphics)
ENDCLASS

CREATE CLASS FontDebugFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FontDebugFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FontDebugFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FontDebugFactory_jstatics
    ::f_instance := FontDebugFactory():jinit_FontDebugFactory_0()
   RETURN Self

METHOD initFields_FontDebugFactory() CLASS FontDebugFactory
   FontDebugFactory_jcls()
   RETURN Self

METHOD jinit_FontDebugFactory_0() CLASS FontDebugFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FontDebugFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS FontDebugFactory_jstatics
        RETURN FontDebugFactory_jcls():f_instance

    
METHOD setFont_2(l_font, l_graphics) CLASS FontDebugFactory
        l_graphics:setFont_1( l_font )
    RETURN NIL



