// Generated Code Do Not Modify
// package org.allbinary.graphics
#include "hbclass.ch"

CREATE CLASS Rectangle INHERIT JObject
   VAR f_point
   VAR f_width INIT 0
   VAR f_height INIT 0
   METHOD initFields_Rectangle()
   METHOD jinit_Rectangle_3(l_point, l_width, l_height)
   METHOD getPoint_0()
   METHOD setPoint_1(l_point)
   METHOD getMaxX_0()
   METHOD getMaxY_0()
   METHOD getWidth_0()
   METHOD setWidth_1(l_width)
   METHOD getHeight_0()
   METHOD setHeight_1(l_height)
   METHOD toString_0()
ENDCLASS

CREATE CLASS Rectangle_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Rectangle_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Rectangle_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Rectangle_jstatics
   RETURN Self

METHOD initFields_Rectangle() CLASS Rectangle
   Rectangle_jcls()
   RETURN Self

    
METHOD jinit_Rectangle_3(l_point, l_width, l_height) CLASS Rectangle
   ::JObject:jinit_JObject_0()
   ::initFields_Rectangle()
        Self:f_point := l_point
        Self:f_width := l_width
        Self:f_height := l_height
   RETURN Self

    
METHOD getPoint_0() CLASS Rectangle
        RETURN Self:f_point

    
METHOD setPoint_1(l_point) CLASS Rectangle
        Self:f_point := l_point
    RETURN NIL

    
METHOD getMaxX_0() CLASS Rectangle
        RETURN JR_I32( Self:f_point:getX_0() + Self:f_width )

    
METHOD getMaxY_0() CLASS Rectangle
        RETURN JR_I32( Self:f_point:getY_0() + Self:f_height )

    
METHOD getWidth_0() CLASS Rectangle
        RETURN Self:f_width

    
METHOD setWidth_1(l_width) CLASS Rectangle
        Self:f_width := l_width
    RETURN NIL

    
METHOD getHeight_0() CLASS Rectangle
        RETURN Self:f_height

    
METHOD setHeight_1(l_height) CLASS Rectangle
        Self:f_height := l_height
    RETURN NIL

    
METHOD toString_0() CLASS Rectangle
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::getPoint_0():toString_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_WIDTH_LABEL )
        l_stringBuffer:appendint_1( ::getWidth_0() )
        l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_HEIGHT_LABEL )
        l_stringBuffer:appendint_1( ::getHeight_0() )
        l_stringBuffer:append_1( e" MaxX: " )
        l_stringBuffer:appendint_1( ::getMaxX_0() )
        l_stringBuffer:append_1( e" MaxY: " )
        l_stringBuffer:appendint_1( ::getMaxY_0() )
        RETURN l_stringBuffer:toString_0()



