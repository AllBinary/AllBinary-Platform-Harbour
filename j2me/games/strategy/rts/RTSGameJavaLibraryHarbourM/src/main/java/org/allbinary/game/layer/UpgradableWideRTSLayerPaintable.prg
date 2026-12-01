// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS UpgradableWideRTSLayerPaintable INHERIT RTSLayerCompositePaintable
   VAR f_cost
   MESSAGE initFields_UpgradableWideRTSLayerPaintable METHOD jm1()
   MESSAGE jinit_UpgradableWideRTSLayerPaintable_1 METHOD jm2(l_upgradableRTSLayerHudPaintable)
   METHOD update_1(l_rtsLayer)
   METHOD paint_1(l_graphics)
   METHOD setCost_1(l_cost)
   METHOD getCost_0()
ENDCLASS

CREATE CLASS UpgradableWideRTSLayerPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpgradableWideRTSLayerPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpgradableWideRTSLayerPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpgradableWideRTSLayerPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS UpgradableWideRTSLayerPaintable
   UpgradableWideRTSLayerPaintable_jcls()
    ::f_cost := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
   RETURN Self

    
METHOD jm2(l_upgradableRTSLayerHudPaintable) CLASS UpgradableWideRTSLayerPaintable
        ::RTSLayerCompositePaintable:jinit_RTSLayerCompositePaintable_1( l_upgradableRTSLayerHudPaintable )
        ::initFields_UpgradableWideRTSLayerPaintable()
   RETURN Self

    
METHOD update_1(l_rtsLayer) CLASS UpgradableWideRTSLayerPaintable
        ::RTSLayerCompositePaintable:update_1( l_rtsLayer )
        ::setCost_1( StringMaker():jinit_StringMaker_0():append_1( ::getUpgradeCost_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( ::getDownGradeCost_0() ):toString_0() )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS UpgradableWideRTSLayerPaintable
        l_graphics:drawString_4( ::getCost_0(), Self:f_upgradableRTSLayerHudPaintable:f_textX, Self:f_upgradableRTSLayerHudPaintable:f_costY, 0 )
    RETURN NIL

    
METHOD setCost_1(l_cost) CLASS UpgradableWideRTSLayerPaintable
        Self:f_cost := l_cost
    RETURN NIL

    
METHOD getCost_0() CLASS UpgradableWideRTSLayerPaintable
        RETURN Self:f_cost



