// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS GameLayerUtil INHERIT JObject
   METHOD initFields_GameLayerUtil()
   METHOD jinit_GameLayerUtil_0()
ENDCLASS

CREATE CLASS GameLayerUtil_jstatics
   METHOD jclinit()
   METHOD isOnScreen_1(l_layer)
   METHOD isInside_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2)
ENDCLASS

FUNCTION GameLayerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameLayerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameLayerUtil_jstatics
   RETURN Self

METHOD initFields_GameLayerUtil() CLASS GameLayerUtil
   GameLayerUtil_jcls()
   RETURN Self

    
METHOD jinit_GameLayerUtil_0() CLASS GameLayerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GameLayerUtil()
   RETURN Self

    
METHOD isOnScreen_1(l_layer) CLASS GameLayerUtil_jstatics
   LOCAL l_displayInfo, l_viewPosition
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_viewPosition := l_layer:getViewPosition_0()
        RETURN GameLayerUtil_jcls():isInside_8( l_viewPosition:getX_0(), l_viewPosition:getY_0(), l_viewPosition:getX2_0(), l_viewPosition:getY2_0(), 0, 0, l_displayInfo:getLastWidth_0(), l_displayInfo:getLastHeight_0() )

    
METHOD isInside_8(l_rectX1, l_rectY1, l_rectX2, l_rectY2, l_rect2X1, l_rect2Y1, l_rect2X2, l_rect2Y2) CLASS GameLayerUtil_jstatics
        IF ( ( ( ( l_rectX1 > l_rect2X1 ) .AND. ( l_rectX2 < l_rect2X2 ) ) .AND. ( l_rectY1 > l_rect2Y1 ) ) .AND. ( l_rectY2 < l_rect2Y2 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



