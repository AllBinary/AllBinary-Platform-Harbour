// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS SimpleGeographicMap INHERIT JObject
   VAR f_commonStrings
   VAR f_id
   VAR f_name
   VAR f_cellTypeIdToGeographicMapCellType
   VAR f_tiledLayer
   VAR f_foregroundBasicColor
   VAR f_backgroundBasicColor
   VAR f_geographicMapCellTypeFactory
   METHOD initFields_SimpleGeographicMap()
   METHOD jinit_SimpleGeographicMap_6(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor)
   METHOD getId_0()
   METHOD getName_0()
   METHOD reset_0()
   METHOD getAllBinaryTiledLayer_0()
   METHOD getCellTypeAt_1(l_cellPosition)
   METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
   METHOD getForegroundBasicColor_0()
   METHOD setForegroundBasicColor_1(l_foregroundBasicColor)
   METHOD getBackgroundBasicColor_0()
   METHOD setBackgroundBasicColor_1(l_backgroundBasicColor)
ENDCLASS

CREATE CLASS SimpleGeographicMap_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleGeographicMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleGeographicMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleGeographicMap_jstatics
   RETURN Self

METHOD initFields_SimpleGeographicMap() CLASS SimpleGeographicMap
   SimpleGeographicMap_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_foregroundBasicColor := BasicColorFactory_jcls():getInstance_0():f_NULL_COLOR
    ::f_backgroundBasicColor := BasicColorFactory_jcls():getInstance_0():f_NULL_COLOR
    ::f_geographicMapCellTypeFactory := GeographicMapCellTypeFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_SimpleGeographicMap_6(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor) CLASS SimpleGeographicMap
   ::JObject:jinit_JObject_0()
   ::initFields_SimpleGeographicMap()
        Self:f_id := l_id
        Self:f_name := l_name
        Self:f_cellTypeIdToGeographicMapCellType := l_cellTypeIdToGeographicMapCellType
        Self:f_tiledLayer := l_tiledLayer
        ::setBackgroundBasicColor_1( l_backgroundBasicColor )
        ::setForegroundBasicColor_1( l_foregroundBasicColor )
   RETURN Self

    
METHOD getId_0() CLASS SimpleGeographicMap
        RETURN Self:f_id

    
METHOD getName_0() CLASS SimpleGeographicMap
        RETURN Self:f_name

    
METHOD reset_0() CLASS SimpleGeographicMap
    RETURN NIL

    
METHOD getAllBinaryTiledLayer_0() CLASS SimpleGeographicMap
        RETURN Self:f_tiledLayer

    
METHOD getCellTypeAt_1(l_cellPosition) CLASS SimpleGeographicMap
   LOCAL l_i_column, l_i_row, l_cellTypeId
        l_i_column := l_cellPosition:getColumn_0()
        l_i_row := l_cellPosition:getRow_0()
        l_cellTypeId := Self:f_tiledLayer:getCell_2( l_i_column, l_i_row )
        IF ( l_cellTypeId < 0 )
            l_cellTypeId := Self:f_tiledLayer:getAnimatedTile_1( l_cellTypeId )
        ENDIF
        RETURN Self:f_geographicMapCellTypeFactory:get_1( Self:f_cellTypeIdToGeographicMapCellType[ l_cellTypeId + 1 ] )

    
METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId) CLASS SimpleGeographicMap
        RETURN Self:f_cellTypeIdToGeographicMapCellType[ l_cellTypeId + 1 ]

    
METHOD getForegroundBasicColor_0() CLASS SimpleGeographicMap
        RETURN Self:f_foregroundBasicColor

    
METHOD setForegroundBasicColor_1(l_foregroundBasicColor) CLASS SimpleGeographicMap
        Self:f_foregroundBasicColor := l_foregroundBasicColor
    RETURN NIL

    
METHOD getBackgroundBasicColor_0() CLASS SimpleGeographicMap
        RETURN Self:f_backgroundBasicColor

    
METHOD setBackgroundBasicColor_1(l_backgroundBasicColor) CLASS SimpleGeographicMap
        Self:f_backgroundBasicColor := l_backgroundBasicColor
    RETURN NIL



