// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS PaintableLayerComposite INHERIT Paintable
   VAR f_paintableArray
   METHOD initFields_PaintableLayerComposite()
   METHOD jinit_PaintableLayerComposite_1(l_paintableArray)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS PaintableLayerComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaintableLayerComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaintableLayerComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaintableLayerComposite_jstatics
   RETURN Self

METHOD initFields_PaintableLayerComposite() CLASS PaintableLayerComposite
   PaintableLayerComposite_jcls()
   RETURN Self

    
METHOD jinit_PaintableLayerComposite_1(l_paintableArray) CLASS PaintableLayerComposite
   ::Paintable:jinit_Paintable_0()
   ::initFields_PaintableLayerComposite()
        Self:f_paintableArray := l_paintableArray
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS PaintableLayerComposite
   LOCAL l_index
        l_index := Len( Self:f_paintableArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_paintableArray[ l_index + 1 ]:paint_1( l_graphics )
        ENDDO
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS PaintableLayerComposite
   LOCAL l_paintableInterface, l_index
        l_paintableInterface := NIL
        l_index := Len( Self:f_paintableArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_paintableInterface := Self:f_paintableArray[ l_index + 1 ]
            l_paintableInterface:paintThreed_1( l_graphics )
        ENDDO
    RETURN NIL



