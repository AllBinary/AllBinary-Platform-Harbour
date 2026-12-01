// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS BoundBounceAI INHERIT BasicAI
   VAR f_currentRelativeAngle INIT 0
   VAR f_layerBounds
   VAR f_boundsVisitorInterface
   METHOD initFields_BoundBounceAI()
   METHOD jinit_BoundBounceAI_4(l_ownerLayerInterface, l_gameInput, l_layerBounds, l_boundsVisitorInterface)
   METHOD paint_1(l_graphics)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS BoundBounceAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BoundBounceAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BoundBounceAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BoundBounceAI_jstatics
   RETURN Self

METHOD initFields_BoundBounceAI() CLASS BoundBounceAI
   BoundBounceAI_jcls()
    ::f_currentRelativeAngle := 0
   RETURN Self

    
METHOD jinit_BoundBounceAI_4(l_ownerLayerInterface, l_gameInput, l_layerBounds, l_boundsVisitorInterface) CLASS BoundBounceAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_BoundBounceAI()
        Self:f_layerBounds := l_layerBounds
        Self:f_boundsVisitorInterface := l_boundsVisitorInterface
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS BoundBounceAI
   LOCAL l_rectange
        l_rectange := Self:f_layerBounds:getRectangleP_0()
        l_graphics:drawRect_4( l_rectange:getPoint_0():getX_0(), l_rectange:getPoint_0():getY_0(), l_rectange:getWidth_0(), l_rectange:getHeight_0() )
    RETURN NIL

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS BoundBounceAI
        Self:f_layerBounds:visit_1( Self:f_boundsVisitorInterface )
    RETURN NIL



