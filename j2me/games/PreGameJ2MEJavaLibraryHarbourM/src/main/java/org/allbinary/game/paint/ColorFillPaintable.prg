// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS ColorFillPaintable INHERIT ColorFillBasePaintable
   VAR f_displayInfoSingleton
   METHOD initFields_ColorFillPaintable()
   METHOD jinit_ColorFillPaintable_1(l_basicColor)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS ColorFillPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ColorFillPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorFillPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorFillPaintable_jstatics
   RETURN Self

METHOD initFields_ColorFillPaintable() CLASS ColorFillPaintable
   ColorFillPaintable_jcls()
    ::f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ColorFillPaintable_1(l_basicColor) CLASS ColorFillPaintable
        ::ColorFillBasePaintable:jinit_ColorFillBasePaintable_1( l_basicColor )
        ::initFields_ColorFillPaintable()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS ColorFillPaintable
        l_graphics:setColor_1( Self:f_colorP )
        l_graphics:fillRect_4( 0, 0, Self:f_displayInfoSingleton:getLastWidth_0(), Self:f_displayInfoSingleton:getLastHeight_0() )
    RETURN NIL



