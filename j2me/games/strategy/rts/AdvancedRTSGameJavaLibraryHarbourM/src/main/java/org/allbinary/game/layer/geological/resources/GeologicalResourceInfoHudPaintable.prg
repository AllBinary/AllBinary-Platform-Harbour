// Generated Code Do Not Modify
// package org.allbinary.game.layer.geological.resources
#include "hbclass.ch"

CREATE CLASS GeologicalResourceInfoHudPaintable INHERIT WaypointInfoHudPaintable
   VAR f_keyvalueDrawString
   VAR f_fontHeight INIT 0
   MESSAGE initFields_GeologicalResourceInf_d8b48c4ba6 METHOD jm1()
   MESSAGE jinit_GeologicalResourceInfoHudPaintable_0 METHOD jm2()
   METHOD updateMeasurement_1(l_graphics)
   METHOD updateSelectionInfo_0()
   METHOD paint_1(l_graphics)
ENDCLASS

CREATE CLASS GeologicalResourceInfoHudPaintable_jstatics
   VAR f_RESOURCES INIT e"Resources: "
   METHOD jclinit()
ENDCLASS

FUNCTION GeologicalResourceInfoHudPaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeologicalResourceInfoHudPaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeologicalResourceInfoHudPaintable_jstatics
   RETURN Self

METHOD jm1() CLASS GeologicalResourceInfoHudPaintable
   GeologicalResourceInfoHudPaintable_jcls()
    ::f_fontHeight := 0
   RETURN Self

    
METHOD jm2() CLASS GeologicalResourceInfoHudPaintable
   ::WaypointInfoHudPaintable:jinit_WaypointInfoHudPaintable_0()
   ::initFields_GeologicalResourceInf_d8b48c4ba6()
        Self:f_keyvalueDrawString := KeyValueDrawCharArray():jinit_KeyValueDrawCharArray_2( GeologicalResourceInfoHudPaintable_jcls():f_RESOURCES, Self:f_textX )
   RETURN Self

    
METHOD updateMeasurement_1(l_graphics) CLASS GeologicalResourceInfoHudPaintable
   LOCAL l_font
        ::WaypointInfoHudPaintable:updateMeasurement_1( l_graphics )
        l_font := l_graphics:getFont_0()
        Self:f_fontHeight := (JR_I32( 2 * l_font:getHeight_0() ))
    RETURN NIL

    
METHOD updateSelectionInfo_0() CLASS GeologicalResourceInfoHudPaintable
   LOCAL l_rtsLayer, l_list, l_total, l_index, l_geographicMapCellPosition
        ::WaypointInfoHudPaintable:updateSelectionInfo_0()
        l_rtsLayer := Self:f_rtsLayerP
        l_list := l_rtsLayer:f_geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList_0()
        l_total := 0
        l_index := l_list:size_0()
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_geographicMapCellPosition := l_list:get_1( l_index )
            l_total := JR_I32( l_total + l_geographicMapCellPosition:getGeologicalResource_0():getTotal_0() )
        ENDDO
        Self:f_keyvalueDrawString:update_2( ::getPrimitiveLongUtil_0():getCharArray_1( l_total ), ::getPrimitiveLongUtil_0():getCurrentTotalDigits_0() )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS GeologicalResourceInfoHudPaintable
        ::WaypointInfoHudPaintable:paint_1( l_graphics )
        Self:f_keyvalueDrawString:paint_2( l_graphics, (( Self:f_y + Self:f_fontHeight )) )
    RETURN NIL



