// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS RaceTrackPickupLayer INHERIT PickupLayer
   VAR f_viewPositionEventHandler
   METHOD initFields_RaceTrackPickupLayer()
   METHOD jinit_RaceTrackPickupLayer_0()
   METHOD setTiledLayer_1(l_tiledLayer)
   METHOD setDestroyed_1(l_destroyed)
ENDCLASS

CREATE CLASS RaceTrackPickupLayer_jstatics
   VAR f_NAME INIT e"RaceTrackPickupLayer"
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackPickupLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackPickupLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackPickupLayer_jstatics
   RETURN Self

METHOD initFields_RaceTrackPickupLayer() CLASS RaceTrackPickupLayer
   RaceTrackPickupLayer_jcls()
    ::f_viewPositionEventHandler := ViewPositionEventHandler_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_RaceTrackPickupLayer_0() CLASS RaceTrackPickupLayer
        ::PickupLayer:jinit_PickupLayer_7( RaceTrackPickupLayer_jcls():f_NAME, RemoteInfo_jcls():f_REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 ), Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 ), TileLayerPositionIntoViewPosition():jinit_TileLayerPositionIntoViewPosition_0() )
        ::initFields_RaceTrackPickupLayer()
   RETURN Self

    
METHOD setTiledLayer_1(l_tiledLayer) CLASS RaceTrackPickupLayer
   LOCAL l_viewPosition
        l_viewPosition := ::getViewPosition_0()
        l_viewPosition:setTiledLayer_1( l_tiledLayer )
        Self:f_viewPositionEventHandler:addListener_1( Self )
    RETURN NIL

    
METHOD setDestroyed_1(l_destroyed) CLASS RaceTrackPickupLayer
        ::PickupLayer:setDestroyed_1( l_destroyed )
        IF ::isDestroyed_0()
            Self:f_viewPositionEventHandler:removeListener_1( Self )
        ENDIF
    RETURN NIL



