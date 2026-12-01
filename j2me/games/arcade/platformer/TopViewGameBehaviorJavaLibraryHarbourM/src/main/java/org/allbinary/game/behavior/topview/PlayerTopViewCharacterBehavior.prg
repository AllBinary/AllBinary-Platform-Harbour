// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS PlayerTopViewCharacterBehavior INHERIT TopViewCharacterBehavior
   VAR f_logUtil
   MESSAGE initFields_PlayerTopViewCharacterBehavior METHOD jm1()
   MESSAGE jinit_PlayerTopViewCharacterBehavior_0 METHOD jm2()
   METHOD terrainEvent_6(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition)
   METHOD terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y)
   METHOD moveIfOnScreen_3(l_layer, l_ax, l_ay)
   METHOD isTiledLayerMoveable_3(l_terrainTiledLayer, l_x, l_y)
ENDCLASS

CREATE CLASS PlayerTopViewCharacterBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PlayerTopViewCharacterBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayerTopViewCharacterBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayerTopViewCharacterBehavior_jstatics
   RETURN Self

METHOD jm1() CLASS PlayerTopViewCharacterBehavior
   PlayerTopViewCharacterBehavior_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS PlayerTopViewCharacterBehavior
   ::TopViewCharacterBehavior:jinit_TopViewCharacterBehavior_0()
   ::initFields_PlayerTopViewCharacterBehavior()
   RETURN Self

    
METHOD terrainEvent_6(l_layer, l_direction, l_x, l_y, l_geographicMapInterfaceArray, l_geographicMapCellPosition) CLASS PlayerTopViewCharacterBehavior
        TrackingEventHandler_jcls():getInstance_0():fireEvent_1( TrackingEventCircularStaticPool_jcls():getInstance_0():getNextInstance_1( l_layer ) )
    RETURN NIL

    
METHOD terrainMove_4(l_layer, l_geographicMapInterfaceArray, l_x, l_y) CLASS PlayerTopViewCharacterBehavior
   LOCAL l_basicGeographicMapUtil
        l_basicGeographicMapUtil := BasicGeographicMapUtil_jcls():getInstance_0()
        l_basicGeographicMapUtil:setPosition_3( l_geographicMapInterfaceArray, l_x, l_y )
    RETURN NIL

    
METHOD moveIfOnScreen_3(l_layer, l_ax, l_ay) CLASS PlayerTopViewCharacterBehavior
    RETURN NIL

    
METHOD isTiledLayerMoveable_3(l_terrainTiledLayer, l_x, l_y) CLASS PlayerTopViewCharacterBehavior
        RETURN ( (( ( JR_I32( l_terrainTiledLayer:getXP_0() + DisplayInfoSingleton_jcls():getInstance_0():getLastWidth_0() ) < l_terrainTiledLayer:getWidth_0() ) .OR. ( l_x < 0 ) )) .AND. (( ( l_terrainTiledLayer:getXP_0() > 0 ) .OR. ( l_x > 0 ) )) )



