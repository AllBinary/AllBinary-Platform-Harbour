// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS VisualWaypointLayer INHERIT WaypointLayer
   METHOD initFields_VisualWaypointLayer()
   METHOD jinit_VisualWaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y)
   METHOD createHudPaintable_0()
   METHOD getHudPaintable_0()
ENDCLASS

CREATE CLASS VisualWaypointLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VisualWaypointLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VisualWaypointLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VisualWaypointLayer_jstatics
   RETURN Self

METHOD initFields_VisualWaypointLayer() CLASS VisualWaypointLayer
   VisualWaypointLayer_jcls()
   RETURN Self

    
METHOD jinit_VisualWaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y) CLASS VisualWaypointLayer
        ::WaypointLayer:jinit_WaypointLayer_10( l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y )
        ::initFields_VisualWaypointLayer()
   RETURN Self

    
METHOD createHudPaintable_0() CLASS VisualWaypointLayer
   LOCAL l_rtsLayerHudPaintable
        l_rtsLayerHudPaintable := WaypointInfoHudPaintableSingleton_jcls():getInstance_0()
        l_rtsLayerHudPaintable:setBasicColorP_1( Self:f_allBinaryGameLayerManagerP:getForegroundBasicColor_0() )
        l_rtsLayerHudPaintable:setRtsLayer_1( Self )
        RETURN l_rtsLayerHudPaintable

    
METHOD getHudPaintable_0() CLASS VisualWaypointLayer
   LOCAL l_rtsLayerHudPaintable
        l_rtsLayerHudPaintable := WaypointInfoHudPaintableSingleton_jcls():getInstance_0()
        RETURN l_rtsLayerHudPaintable



