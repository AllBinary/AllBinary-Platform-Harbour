// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS ColorFillBasePaintable INHERIT Paintable
   VAR f_basicColor
   VAR f_colorP INIT 0
   METHOD initFields_ColorFillBasePaintable()
   METHOD jifaces()
   METHOD jinit_ColorFillBasePaintable_1(l_basicColor)
   METHOD setBasicColorP_1(l_basicColor)
   METHOD getBasicColorP_0()
   METHOD getColor_0()
   METHOD setColor_1(l_color)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS ColorFillBasePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorFillBasePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorFillBasePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorFillBasePaintable_jstatics
   RETURN Self

METHOD initFields_ColorFillBasePaintable() CLASS ColorFillBasePaintable
   ColorFillBasePaintable_jcls()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
   RETURN Self

METHOD jifaces() CLASS ColorFillBasePaintable
   RETURN " ColorCompositeInterface " + ::Paintable:jifaces()

    
METHOD jinit_ColorFillBasePaintable_1(l_basicColor) CLASS ColorFillBasePaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_ColorFillBasePaintable()
        ::setBasicColorP_1( l_basicColor )
   RETURN Self

    
METHOD setBasicColorP_1(l_basicColor) CLASS ColorFillBasePaintable
        Self:f_basicColor := l_basicColor
        ::setColor_1( ::getBasicColorP_0():intValue_0() )
    RETURN NIL

    
METHOD getBasicColorP_0() CLASS ColorFillBasePaintable
        RETURN Self:f_basicColor

    
METHOD getColor_0() CLASS ColorFillBasePaintable
        RETURN Self:f_colorP

    
METHOD setColor_1(l_color) CLASS ColorFillBasePaintable
        Self:f_colorP := l_color
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS ColorFillBasePaintable
    RETURN NIL



