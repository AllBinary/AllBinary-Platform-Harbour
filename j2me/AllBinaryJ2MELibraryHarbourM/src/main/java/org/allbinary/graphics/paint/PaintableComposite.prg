// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS PaintableComposite INHERIT Paintable
   VAR f_paintableArray
   METHOD initFields_PaintableComposite()
   METHOD jinit_PaintableComposite_1(l_paintableArray)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS PaintableComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaintableComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaintableComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaintableComposite_jstatics
   RETURN Self

METHOD initFields_PaintableComposite() CLASS PaintableComposite
   PaintableComposite_jcls()
   RETURN Self

    
METHOD jinit_PaintableComposite_1(l_paintableArray) CLASS PaintableComposite
   ::Paintable:jinit_Paintable_0()
   ::initFields_PaintableComposite()
        Self:f_paintableArray := l_paintableArray
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS PaintableComposite
   LOCAL l_index, jvforN66524
        l_index := JR_I32( Len( Self:f_paintableArray ) - 1 )
        jvforN66524 := .T.
        DO WHILE IIF( jvforN66524, ( jvforN66524 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_paintableArray[ l_index + 1 ]:paint_1( l_graphics )
        ENDDO
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS PaintableComposite
   LOCAL l_index, jvforN66728
        l_index := JR_I32( Len( Self:f_paintableArray ) - 1 )
        jvforN66728 := .T.
        DO WHILE IIF( jvforN66728, ( jvforN66728 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            Self:f_paintableArray[ l_index + 1 ]:paintThreed_1( l_graphics )
        ENDDO
    RETURN NIL



