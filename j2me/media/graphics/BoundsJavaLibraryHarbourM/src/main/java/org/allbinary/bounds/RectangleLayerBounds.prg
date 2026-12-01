// Generated Code Do Not Modify
// package org.allbinary.bounds
#include "hbclass.ch"

CREATE CLASS RectangleLayerBounds INHERIT LayerBounds
   METHOD initFields_RectangleLayerBounds()
   METHOD jinit_RectangleLayerBounds_1(l_rectangle)
   METHOD visit_1(l_boundsVisitorInterface)
ENDCLASS

CREATE CLASS RectangleLayerBounds_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RectangleLayerBounds_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RectangleLayerBounds_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RectangleLayerBounds_jstatics
   RETURN Self

METHOD initFields_RectangleLayerBounds() CLASS RectangleLayerBounds
   RectangleLayerBounds_jcls()
   RETURN Self

    
METHOD jinit_RectangleLayerBounds_1(l_rectangle) CLASS RectangleLayerBounds
        ::LayerBounds:jinit_LayerBounds_1( l_rectangle )
        ::initFields_RectangleLayerBounds()
   RETURN Self

    
METHOD visit_1(l_boundsVisitorInterface) CLASS RectangleLayerBounds
        IF ( l_boundsVisitorInterface:getX_0() > Self:f_rectangle:getMaxX_0() )
            l_boundsVisitorInterface:maxX_0()
        ENDIF
        IF ( l_boundsVisitorInterface:getY_0() > Self:f_rectangle:getMaxY_0() )
            l_boundsVisitorInterface:maxY_0()
        ENDIF
        IF ( l_boundsVisitorInterface:getX_0() < Self:f_rectangle:getPoint_0():getX_0() )
            l_boundsVisitorInterface:minX_0()
        ENDIF
        IF ( l_boundsVisitorInterface:getY_0() < Self:f_rectangle:getPoint_0():getY_0() )
            l_boundsVisitorInterface:minY_0()
        ENDIF
    RETURN NIL



