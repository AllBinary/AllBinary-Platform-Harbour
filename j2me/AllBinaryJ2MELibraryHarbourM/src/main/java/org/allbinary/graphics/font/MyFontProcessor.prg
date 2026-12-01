// Generated Code Do Not Modify
// package org.allbinary.graphics.font
#include "hbclass.ch"

CREATE CLASS MyFontProcessor INHERIT JObject
   METHOD initFields_MyFontProcessor()
   METHOD jinit_MyFontProcessor_0()
   METHOD process_1(l_graphics)
ENDCLASS

CREATE CLASS MyFontProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD defaultCharWidth_1(l_font)
   METHOD defaultStringWidth_2(l_font, l_size)
   METHOD getInstance_0()
ENDCLASS

FUNCTION MyFontProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyFontProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyFontProcessor_jstatics
    ::f_instance := MyFontProcessor():jinit_MyFontProcessor_0()
   RETURN Self

METHOD initFields_MyFontProcessor() CLASS MyFontProcessor
   MyFontProcessor_jcls()
   RETURN Self

METHOD jinit_MyFontProcessor_0() CLASS MyFontProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_MyFontProcessor()
   RETURN Self

    
METHOD defaultCharWidth_1(l_font) CLASS MyFontProcessor_jstatics
        RETURN l_font:charWidth_1( 67 )

    
METHOD defaultStringWidth_2(l_font, l_size) CLASS MyFontProcessor_jstatics
        RETURN ( MyFontProcessor_jcls():defaultCharWidth_1( l_font ) * l_size )

    
METHOD getInstance_0() CLASS MyFontProcessor_jstatics
        RETURN MyFontProcessor_jcls():f_instance

    
METHOD process_1(l_graphics) CLASS MyFontProcessor
    RETURN NIL



