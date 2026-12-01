// Generated Code Do Not Modify
// package org.allbinary.bounds
#include "hbclass.ch"

CREATE CLASS TopULayerBounds INHERIT LayerBounds
   METHOD initFields_TopULayerBounds()
   METHOD jinit_TopULayerBounds_1(l_rectangle)
   METHOD visit_1(l_boundsVisitorInterface)
ENDCLASS

CREATE CLASS TopULayerBounds_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TopULayerBounds_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TopULayerBounds_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TopULayerBounds_jstatics
   RETURN Self

METHOD initFields_TopULayerBounds() CLASS TopULayerBounds
   TopULayerBounds_jcls()
   RETURN Self

    
METHOD jinit_TopULayerBounds_1(l_rectangle) CLASS TopULayerBounds
        ::LayerBounds:jinit_LayerBounds_1( l_rectangle )
        ::initFields_TopULayerBounds()
   RETURN Self

    
METHOD visit_1(l_boundsVisitorInterface) CLASS TopULayerBounds
        IF ( l_boundsVisitorInterface:getX_0() > Self:f_rectangle:getMaxX_0() )
            l_boundsVisitorInterface:maxX_0()
        ENDIF
        IF ( l_boundsVisitorInterface:getX_0() < Self:f_rectangle:getPoint_0():getX_0() )
            l_boundsVisitorInterface:minX_0()
        ENDIF
        IF ( l_boundsVisitorInterface:getY_0() < Self:f_rectangle:getPoint_0():getY_0() )
            l_boundsVisitorInterface:minY_0()
        ENDIF
    RETURN NIL



