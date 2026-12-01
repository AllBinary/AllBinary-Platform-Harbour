// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackData INHERIT JObject
   VAR f_tileSetImage
   VAR f_miniTileSetImage
   VAR f_cellWidth INIT 0
   VAR f_cellHeight INIT 0
   VAR f_miniCellWidth INIT 0
   VAR f_miniCellHeight INIT 0
   VAR f_mapArray
   VAR f_cellTypeIdToGeographicMapCellTypeArray
   VAR f_NO_OVER_PASSES_ARRAY
   VAR f_overPassGeographicMapCellPositionArray
   VAR f_id
   METHOD initFields_RaceTrackData()
   METHOD jinit_RaceTrackData_7(l_id, l_cellWidth, l_cellHeight, l_miniCellWidth, l_miniCellHeight, l_cellTypeIdToGeographicMapCellTypeArray, l_mapArray)
   METHOD setMapArray_1(l_mapArray)
   METHOD getMapArray_0()
   METHOD setCellTypeIdToGeographicMapCellTypeArray_1(l_cellTypeIdToGeographicMapCellTypeArray)
   METHOD getCellTypeIdToGeographicMapCellTypeArray_0()
   METHOD setCellWidth_1(l_cellWidth)
   METHOD getCellWidth_0()
   METHOD setCellHeight_1(l_cellHeight)
   METHOD getCellHeight_0()
   METHOD getOverPassGeographicMapCellPositionArray_0()
   METHOD setOverPassGeographicMapCellPositionArray_1(l_overPassGeographicMapCellPositionArray)
   METHOD getTileSetImage_0()
   METHOD setTileSetImage_1(l_tileSetImage)
   METHOD getMiniTileSetImage_0()
   METHOD setMiniTileSetImage_1(l_miniTileSetImage)
   METHOD getMiniCellWidth_0()
   METHOD setMiniCellWidth_1(l_miniCellWidth)
   METHOD getMiniCellHeight_0()
   METHOD setMiniCellHeight_1(l_miniCellHeight)
   METHOD setId_1(l_id)
   METHOD getId_0()
ENDCLASS

CREATE CLASS RaceTrackData_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackData_jstatics
   RETURN Self

METHOD initFields_RaceTrackData() CLASS RaceTrackData
   RaceTrackData_jcls()
    ::f_tileSetImage := NullImage_jcls():f_NULL_IMAGE
    ::f_miniTileSetImage := NullImage_jcls():f_NULL_IMAGE
    ::f_cellWidth := 0
    ::f_cellHeight := 0
    ::f_miniCellWidth := 0
    ::f_miniCellHeight := 0
    ::f_mapArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY_ARRAY
    ::f_cellTypeIdToGeographicMapCellTypeArray := NullUtil_jcls():getInstance_0():f_NULL_INT_ARRAY
    ::f_NO_OVER_PASSES_ARRAY := JR_NewArray( 0, NIL )
    ::f_overPassGeographicMapCellPositionArray := Self:f_NO_OVER_PASSES_ARRAY
   RETURN Self

    
METHOD jinit_RaceTrackData_7(l_id, l_cellWidth, l_cellHeight, l_miniCellWidth, l_miniCellHeight, l_cellTypeIdToGeographicMapCellTypeArray, l_mapArray) CLASS RaceTrackData
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackData()
        Self:f_id := l_id
        Self:f_cellWidth := l_cellWidth
        Self:f_cellHeight := l_cellHeight
        Self:f_miniCellWidth := l_miniCellWidth
        Self:f_miniCellHeight := l_miniCellHeight
        Self:f_mapArray := l_mapArray
        Self:f_cellTypeIdToGeographicMapCellTypeArray := l_cellTypeIdToGeographicMapCellTypeArray
   RETURN Self

    
METHOD setMapArray_1(l_mapArray) CLASS RaceTrackData
        Self:f_mapArray := l_mapArray
    RETURN NIL

    
METHOD getMapArray_0() CLASS RaceTrackData
        RETURN Self:f_mapArray

    
METHOD setCellTypeIdToGeographicMapCellTypeArray_1(l_cellTypeIdToGeographicMapCellTypeArray) CLASS RaceTrackData
        Self:f_cellTypeIdToGeographicMapCellTypeArray := l_cellTypeIdToGeographicMapCellTypeArray
    RETURN NIL

    
METHOD getCellTypeIdToGeographicMapCellTypeArray_0() CLASS RaceTrackData
        RETURN Self:f_cellTypeIdToGeographicMapCellTypeArray

    
METHOD setCellWidth_1(l_cellWidth) CLASS RaceTrackData
        Self:f_cellWidth := l_cellWidth
    RETURN NIL

    
METHOD getCellWidth_0() CLASS RaceTrackData
        RETURN Self:f_cellWidth

    
METHOD setCellHeight_1(l_cellHeight) CLASS RaceTrackData
        Self:f_cellHeight := l_cellHeight
    RETURN NIL

    
METHOD getCellHeight_0() CLASS RaceTrackData
        RETURN Self:f_cellHeight

    
METHOD getOverPassGeographicMapCellPositionArray_0() CLASS RaceTrackData
        RETURN Self:f_overPassGeographicMapCellPositionArray

    
METHOD setOverPassGeographicMapCellPositionArray_1(l_overPassGeographicMapCellPositionArray) CLASS RaceTrackData
        Self:f_overPassGeographicMapCellPositionArray := l_overPassGeographicMapCellPositionArray
    RETURN NIL

    
METHOD getTileSetImage_0() CLASS RaceTrackData
        RETURN Self:f_tileSetImage

    
METHOD setTileSetImage_1(l_tileSetImage) CLASS RaceTrackData
        Self:f_tileSetImage := l_tileSetImage
    RETURN NIL

    
METHOD getMiniTileSetImage_0() CLASS RaceTrackData
        RETURN Self:f_miniTileSetImage

    
METHOD setMiniTileSetImage_1(l_miniTileSetImage) CLASS RaceTrackData
        Self:f_miniTileSetImage := l_miniTileSetImage
    RETURN NIL

    
METHOD getMiniCellWidth_0() CLASS RaceTrackData
        RETURN Self:f_miniCellWidth

    
METHOD setMiniCellWidth_1(l_miniCellWidth) CLASS RaceTrackData
        Self:f_miniCellWidth := l_miniCellWidth
    RETURN NIL

    
METHOD getMiniCellHeight_0() CLASS RaceTrackData
        RETURN Self:f_miniCellHeight

    
METHOD setMiniCellHeight_1(l_miniCellHeight) CLASS RaceTrackData
        Self:f_miniCellHeight := l_miniCellHeight
    RETURN NIL

    
METHOD setId_1(l_id) CLASS RaceTrackData
        Self:f_id := l_id
    RETURN NIL

    
METHOD getId_0() CLASS RaceTrackData
        RETURN Self:f_id



