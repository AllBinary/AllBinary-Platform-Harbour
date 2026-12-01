// Generated Code Do Not Modify
// package org.allbinary.game.displayable.canvas
#include "hbclass.ch"

CREATE CLASS BasicPaintablesCanvas INHERIT GameCommandCanvas
   VAR f_paintableArray
   VAR f_colorFillPaintable
   METHOD initFields_BasicPaintablesCanvas()
   METHOD jinit_BasicPaintablesCanvas_4(l_cmdListener, l_name, l_allBinaryGameLayerManager, l_paintableArray)
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS BasicPaintablesCanvas_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicPaintablesCanvas_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicPaintablesCanvas_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicPaintablesCanvas_jstatics
   RETURN Self

METHOD initFields_BasicPaintablesCanvas() CLASS BasicPaintablesCanvas
   BasicPaintablesCanvas_jcls()
   RETURN Self

    
METHOD jinit_BasicPaintablesCanvas_4(l_cmdListener, l_name, l_allBinaryGameLayerManager, l_paintableArray) CLASS BasicPaintablesCanvas
        ::GameCommandCanvas:jinit_GameCommandCanvas_4( l_cmdListener, l_name, l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), l_allBinaryGameLayerManager:getForegroundBasicColor_0() )
        ::initFields_BasicPaintablesCanvas()
        Self:f_paintableArray := l_paintableArray
        Self:f_colorFillPaintable := ColorFillPaintableFactory_jcls():getInstance_0():getInstance_2( l_allBinaryGameLayerManager:getBackgroundBasicColor_0(), .F. )
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS BasicPaintablesCanvas
   LOCAL l_index, jvforN79004
        Self:f_colorFillPaintable:paint_1( l_graphics )
        l_graphics:setColor_1( Self:f_foregroundColor )
        l_index := JR_I32( Len( Self:f_paintableArray ) - 1 )
        jvforN79004 := .T.
        DO WHILE IIF( jvforN79004, ( jvforN79004 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_paintableArray[ l_index + 1 ]:paint_1( l_graphics )
        ENDDO
        ::GameCommandCanvas:paint_1( l_graphics )
    RETURN NIL



