// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS ResourceWaypointLayer INHERIT WaypointLayer
   METHOD initFields_ResourceWaypointLayer()
   METHOD jinit_ResourceWaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y)
   METHOD createHudPaintable_0()
   METHOD getHudPaintable_0()
ENDCLASS

CREATE CLASS ResourceWaypointLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResourceWaypointLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceWaypointLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceWaypointLayer_jstatics
   RETURN Self

METHOD initFields_ResourceWaypointLayer() CLASS ResourceWaypointLayer
   ResourceWaypointLayer_jcls()
   RETURN Self

    
METHOD jinit_ResourceWaypointLayer_10(l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y) CLASS ResourceWaypointLayer
        ::WaypointLayer:jinit_WaypointLayer_10( l_remoteInfo, l_parentLayer, l_groupInterface, l_rootName, l_name, l_animationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFa_7eaca79ff9, l_rectangle, l_x, l_y )
        ::initFields_ResourceWaypointLayer()
   RETURN Self

    
METHOD createHudPaintable_0() CLASS ResourceWaypointLayer
   LOCAL l_rtsLayerHudPaintable
        l_rtsLayerHudPaintable := GeologicalResourceInfoHudPaintableSingleton_jcls():getInstance_0()
        l_rtsLayerHudPaintable:setBasicColorP_1( Self:f_allBinaryGameLayerManagerP:getForegroundBasicColor_0() )
        l_rtsLayerHudPaintable:setRtsLayer_1( Self )
        RETURN l_rtsLayerHudPaintable

    
METHOD getHudPaintable_0() CLASS ResourceWaypointLayer
   LOCAL l_rtsLayerHudPaintable
        l_rtsLayerHudPaintable := GeologicalResourceInfoHudPaintableSingleton_jcls():getInstance_0()
        RETURN l_rtsLayerHudPaintable



