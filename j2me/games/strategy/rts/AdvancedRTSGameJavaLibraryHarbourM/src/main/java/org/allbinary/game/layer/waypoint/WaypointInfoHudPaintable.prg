// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointInfoHudPaintable INHERIT SelectionHudPaintable
   VAR f_keyvalueDrawString
   VAR f_rtsLayerP
   VAR f_textLine2Y INIT 0
   METHOD initFields_WaypointInfoHudPaintable()
   METHOD jinit_WaypointInfoHudPaintable_0()
   METHOD updateMeasurement_1(l_graphics)
   METHOD updateSelectionInfo_0()
   METHOD setRtsLayer_1(l_rtsLayer)
   METHOD getRtsLayer_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS WaypointInfoHudPaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointInfoHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointInfoHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointInfoHudPaintable_jstatics
   RETURN Self

METHOD initFields_WaypointInfoHudPaintable() CLASS WaypointInfoHudPaintable
   WaypointInfoHudPaintable_jcls()
    ::f_rtsLayerP := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
   RETURN Self

    
METHOD jinit_WaypointInfoHudPaintable_0() CLASS WaypointInfoHudPaintable
   ::SelectionHudPaintable:jinit_SelectionHudPaintable_0()
   ::initFields_WaypointInfoHudPaintable()
        Self:f_keyvalueDrawString := KeyValueDrawString():jinit_KeyValueDrawString_2( e"Owner: ", Self:f_textX )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS WaypointInfoHudPaintable
   LOCAL l_font
        ::SelectionHudPaintable:updateMeasurement_1( l_graphics )
        l_font := l_graphics:getFont_0()
        Self:f_textLine2Y := (( Self:f_y + l_font:getHeight_0() ))
    RETURN NIL

    
METHOD updateSelectionInfo_0() CLASS WaypointInfoHudPaintable
   LOCAL l_rtsLayer
        l_rtsLayer := Self:f_rtsLayerP
        ::setName_1( l_rtsLayer:getName_0() )
        ::setAnimationInterface_1( l_rtsLayer:getVerticleBuildAnimationInterface_0() )
        Self:f_keyvalueDrawString:update_1( l_rtsLayer:getParentLayer_0():getName_0() )
    RETURN NIL

    
METHOD setRtsLayer_1(l_rtsLayer) CLASS WaypointInfoHudPaintable
        Self:f_rtsLayerP := l_rtsLayer
    RETURN NIL

    
METHOD getRtsLayer_0() CLASS WaypointInfoHudPaintable
        RETURN Self:f_rtsLayerP

    
METHOD paint_1(l_graphics) CLASS WaypointInfoHudPaintable
        ::SelectionHudPaintable:paint_1( l_graphics )
        Self:f_keyvalueDrawString:paint_2( l_graphics, Self:f_textLine2Y )
        ::getAnimationInterface_0():paintXY_3( l_graphics, Self:f_imageX, Self:f_y )
    RETURN NIL



