// Generated Code Do Not Modify
// package org.allbinary.game.paint
#include "hbclass.ch"

CREATE CLASS OverScanColorFillPaintable INHERIT ColorFillPaintable
   MESSAGE initFields_OverScanColorFillPaintable METHOD jm1()
   METHOD jinit_OverScanColorFillPaintable_1(l_basicColor)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS OverScanColorFillPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OverScanColorFillPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OverScanColorFillPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OverScanColorFillPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS OverScanColorFillPaintable
   OverScanColorFillPaintable_jcls()
   RETURN Self

    
METHOD jinit_OverScanColorFillPaintable_1(l_basicColor) CLASS OverScanColorFillPaintable
        ::ColorFillPaintable:jinit_ColorFillPaintable_1( l_basicColor )
        ::initFields_OverScanColorFillPaintable()
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS OverScanColorFillPaintable
        l_graphics:setColor_1( Self:f_colorP )
        l_graphics:fillRect_4( JR_I32( - ( l_graphics:getClipX_0() ) ), JR_I32( - ( l_graphics:getClipY_0() ) ), JR_I32( Self:f_displayInfoSingleton:getLastWidth_0() + (JR_I32( l_graphics:getClipX_0() * 2 )) ), JR_I32( Self:f_displayInfoSingleton:getLastHeight_0() + (JR_I32( l_graphics:getClipY_0() * 2 )) ) )
    RETURN NIL



