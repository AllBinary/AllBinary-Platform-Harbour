// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS UpgradableRTSLayerHudPaintable INHERIT SelectionHudPaintable
   VAR f_PERCENT
   VAR f_rtsLayer
   VAR f_costY INIT 0
   VAR f_costY1 INIT 0
   VAR f_percentCompleteX2 INIT 0
   VAR f_rtsLayerCompositePaintableLateInit
   VAR f_charHeight INIT 0
   VAR f_charWidth INIT 0
   VAR f_percentComplete INIT 0
   VAR f_percentCompleteX INIT 0
   VAR f_percentCompleteArray
   VAR f_currentTotalDigits INIT 0
   MESSAGE initFields_UpgradableRTSLayerHudPaintable METHOD jm1()
   MESSAGE jinit_UpgradableRTSLayerHudPaintable_0 METHOD jm2()
   METHOD updateMeasurement_1(l_graphics)
   METHOD update_0()
   METHOD updateSelectionInfo_0()
   METHOD updateInfo_0()
   METHOD paint_1(l_graphics)
   METHOD setRtsLayer_1(l_rtsLayer)
   METHOD getRtsLayer_0()
ENDCLASS

CREATE CLASS UpgradableRTSLayerHudPaintable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UpgradableRTSLayerHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpgradableRTSLayerHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpgradableRTSLayerHudPaintable_jstatics
    ::f_instance := UpgradableRTSLayerHudPaintable():jinit_UpgradableRTSLayerHudPaintable_0()
   RETURN Self

METHOD jm1() CLASS UpgradableRTSLayerHudPaintable
   UpgradableRTSLayerHudPaintable_jcls()
    ::f_PERCENT := e"%"
    ::f_rtsLayer := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
    ::f_percentCompleteArray := CharArrayFactory_jcls():getInstance_0():getZeroCharArray_0()
   RETURN Self

    
METHOD getInstance_0() CLASS UpgradableRTSLayerHudPaintable_jstatics
        RETURN UpgradableRTSLayerHudPaintable_jcls():f_instance

    
METHOD jm2() CLASS UpgradableRTSLayerHudPaintable
   ::SelectionHudPaintable:jinit_SelectionHudPaintable_0()
   ::initFields_UpgradableRTSLayerHudPaintable()
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS UpgradableRTSLayerHudPaintable
   LOCAL l_font
        ::SelectionHudPaintable:updateMeasurement_1( l_graphics )
        l_font := l_graphics:getFont_0()
        Self:f_charHeight := l_font:getHeight_0()
        Self:f_charWidth := MyFontProcessor_jcls():defaultCharWidth_1( l_font )
    RETURN NIL

    
METHOD update_0() CLASS UpgradableRTSLayerHudPaintable
   LOCAL l_commonButtons, l_displayInfoSingleton
        ::SelectionHudPaintable:update_0()
        l_commonButtons := CommonButtons_jcls():getInstance_0()
        Self:f_costY := (( Self:f_y + l_commonButtons:f_STANDARD_BUTTON_SIZE ))
        Self:f_costY1 := (( ( Self:f_y + l_commonButtons:f_STANDARD_BUTTON_SIZE ) - Self:f_charHeight ))
        Self:f_percentCompleteX2 := ( ( Self:f_imageX + l_commonButtons:f_STANDARD_BUTTON_SIZE ) - Self:f_charWidth )
        l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_displayInfoSingleton:getLastWidth_0() > 320 )
            Self:f_rtsLayerCompositePaintableLateInit := UpgradableWideRTSLayerPaintable():jinit_UpgradableWideRTSLayerPaintable_1( Self )
        ELSE
            Self:f_rtsLayerCompositePaintableLateInit := RTSLayerCompositePaintable():jinit_RTSLayerCompositePaintable_1( Self )
        ENDIF
    RETURN NIL

    
METHOD updateSelectionInfo_0() CLASS UpgradableRTSLayerHudPaintable
   LOCAL l_rtsLayer
        l_rtsLayer := ::getRtsLayer_0()
        Self:f_rtsLayerCompositePaintableLateInit:update_1( l_rtsLayer )
        ::setAnimationInterface_1( l_rtsLayer:getVerticleBuildAnimationInterface_0() )
        ::setName_1( l_rtsLayer:getName_0() )
    RETURN NIL

    
METHOD updateInfo_0() CLASS UpgradableRTSLayerHudPaintable
   LOCAL l_rtsLayer
        l_rtsLayer := ::getRtsLayer_0()
        Self:f_percentComplete := l_rtsLayer:getPercentComplete_0()
        IF ( Self:f_percentComplete < 10 )
            Self:f_percentCompleteX := 32
        ELSEIF ( Self:f_percentComplete < 100 )
            Self:f_percentCompleteX := 24
        ELSE
            Self:f_percentCompleteX := 16
        ENDIF
        Self:f_percentCompleteArray := ::getPrimitiveLongUtil_0():getCharArray_1( Self:f_percentComplete )
        Self:f_currentTotalDigits := ::getPrimitiveLongUtil_0():getCurrentTotalDigits_0()
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS UpgradableRTSLayerHudPaintable
        ::SelectionHudPaintable:paint_1( l_graphics )
        Self:f_rtsLayerCompositePaintableLateInit:paint_1( l_graphics )
        l_graphics:drawChars_6( Self:f_percentCompleteArray, 0, Self:f_currentTotalDigits, ( Self:f_imageX + Self:f_percentCompleteX ), Self:f_costY, 0 )
        l_graphics:drawString_4( Self:f_PERCENT, Self:f_percentCompleteX2, Self:f_costY, 0 )
        ::getAnimationInterface_0():paintXY_3( l_graphics, Self:f_imageX, Self:f_y )
    RETURN NIL

    
METHOD setRtsLayer_1(l_rtsLayer) CLASS UpgradableRTSLayerHudPaintable
        Self:f_rtsLayer := l_rtsLayer
    RETURN NIL

    
METHOD getRtsLayer_0() CLASS UpgradableRTSLayerHudPaintable
        RETURN Self:f_rtsLayer



