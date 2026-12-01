// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS RTSLayerCompositePaintable INHERIT Paintable
   VAR f_upgradeCost
   VAR f_downGradeCost
   VAR f_UPGRADE
   VAR f_DOWNGRADE
   VAR f_upgradableRTSLayerHudPaintable
   MESSAGE initFields_RTSLayerCompositePaintable METHOD jm1()
   METHOD jinit_RTSLayerCompositePaintable_1(l_upgradableRTSLayerHudPaintable)
   METHOD update_1(l_rtsLayer)
   METHOD paint_1(l_graphics)
   METHOD setUpgradeCost_1(l_upgradeCost)
   METHOD getUpgradeCost_0()
   METHOD setDownGradeCost_1(l_downGradeCost)
   METHOD getDownGradeCost_0()
ENDCLASS

CREATE CLASS RTSLayerCompositePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerCompositePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerCompositePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerCompositePaintable_jstatics
   RETURN Self

METHOD jm1() CLASS RTSLayerCompositePaintable
   RTSLayerCompositePaintable_jcls()
    ::f_upgradeCost := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_downGradeCost := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
    ::f_UPGRADE := e"Up: $"
    ::f_DOWNGRADE := e"Down: $-"
   RETURN Self

    
METHOD jinit_RTSLayerCompositePaintable_1(l_upgradableRTSLayerHudPaintable) CLASS RTSLayerCompositePaintable
   ::Paintable:jinit_Paintable_0()
   ::initFields_RTSLayerCompositePaintable()
        Self:f_upgradableRTSLayerHudPaintable := l_upgradableRTSLayerHudPaintable
   RETURN Self

    
METHOD update_1(l_rtsLayer) CLASS RTSLayerCompositePaintable
        IF l_rtsLayer:isUpgradeable_0()
            ::setUpgradeCost_1( StringMaker():jinit_StringMaker_0():append_1( Self:f_UPGRADE ):appendint_1( JR_D2I( l_rtsLayer:getUpgradeCost_0() ) ):toString_0() )
        ELSE
            ::setUpgradeCost_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ENDIF
        IF l_rtsLayer:isDowngradeable_0()
            ::setDownGradeCost_1( StringMaker():jinit_StringMaker_0():append_1( Self:f_DOWNGRADE ):appendint_1( l_rtsLayer:getDowngradeCost_0() ):toString_0() )
        ELSE
            ::setDownGradeCost_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ENDIF
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS RTSLayerCompositePaintable
        l_graphics:drawString_4( ::getDownGradeCost_0(), Self:f_upgradableRTSLayerHudPaintable:f_textX, Self:f_upgradableRTSLayerHudPaintable:f_costY1, 0 )
        l_graphics:drawString_4( ::getUpgradeCost_0(), Self:f_upgradableRTSLayerHudPaintable:f_textX, Self:f_upgradableRTSLayerHudPaintable:f_costY, 0 )
    RETURN NIL

    
METHOD setUpgradeCost_1(l_upgradeCost) CLASS RTSLayerCompositePaintable
        Self:f_upgradeCost := l_upgradeCost
    RETURN NIL

    
METHOD getUpgradeCost_0() CLASS RTSLayerCompositePaintable
        RETURN Self:f_upgradeCost

    
METHOD setDownGradeCost_1(l_downGradeCost) CLASS RTSLayerCompositePaintable
        Self:f_downGradeCost := l_downGradeCost
    RETURN NIL

    
METHOD getDownGradeCost_0() CLASS RTSLayerCompositePaintable
        RETURN Self:f_downGradeCost



