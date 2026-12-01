// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS CellPositionsUtil INHERIT JObject
   VAR f_reusableSingleThreadedSurroundingList
   VAR f_surroundArray
   METHOD initFields_CellPositionsUtil()
   METHOD jinit_CellPositionsUtil_0()
   METHOD getAll_5(l_geographicMapInterface, l_topRightGeographicMapCellPosition, l_columns, l_rows, l_reusableList)
   METHOD getAllSurrounding_3(l_geographicMapInterface, l_occupyList, l_reusableList)
   METHOD getAllSurroundingAt_3(l_geographicMapInterface, l_layerGeographicMapCellPosition, l_reusableSurroundingList)
ENDCLASS

CREATE CLASS CellPositionsUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CellPositionsUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CellPositionsUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CellPositionsUtil_jstatics
    ::f_instance := CellPositionsUtil():jinit_CellPositionsUtil_0()
   RETURN Self

METHOD initFields_CellPositionsUtil() CLASS CellPositionsUtil
   CellPositionsUtil_jcls()
    ::f_reusableSingleThreadedSurroundingList := BasicArrayListS():jinit_BasicArrayListS_1( 8 )
    ::f_surroundArray := { { JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) }, { 0, JR_I32( - ( 1 ) ) }, { 1, JR_I32( - ( 1 ) ) }, { JR_I32( - ( 1 ) ), 1 }, { 0, 1 }, { 1, 1 }, { 1, 0 }, { JR_I32( - ( 1 ) ), 0 } }
   RETURN Self

METHOD jinit_CellPositionsUtil_0() CLASS CellPositionsUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CellPositionsUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS CellPositionsUtil_jstatics
        RETURN CellPositionsUtil_jcls():f_instance

    
METHOD getAll_5(l_geographicMapInterface, l_topRightGeographicMapCellPosition, l_columns, l_rows, l_reusableList) CLASS CellPositionsUtil
   LOCAL l_geographicMapCellPositionFactory, l_lastColumn, l_lastRow, l_rowIndex, jvforN69422, l_columnIndex, jvforN69430, l_geographicMapCellPosition
        l_reusableList:clear_0()
        l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_lastColumn := JR_I32( l_topRightGeographicMapCellPosition:getColumn_0() + l_columns )
        l_lastRow := JR_I32( l_topRightGeographicMapCellPosition:getRow_0() + l_rows )
        IF ( (( ( l_columns > 1 ) .AND. ( l_lastColumn > l_geographicMapInterface:getAllBinaryTiledLayer_0():getColumns_0() ) )) .OR. (( ( l_rows > 1 ) .AND. ( l_lastRow > l_geographicMapInterface:getAllBinaryTiledLayer_0():getRows_0() ) )) )
            RETURN l_reusableList
        ENDIF
        l_rowIndex := 0
        jvforN69422 := .T.
        DO WHILE IIF( jvforN69422, ( jvforN69422 := .F., .T. ), ( l_rowIndex++, .T. ) ) .AND. ( ( l_rowIndex < l_rows ) )
            l_columnIndex := 0
            jvforN69430 := .T.
            DO WHILE IIF( jvforN69430, ( jvforN69430 := .F., .T. ), ( l_columnIndex++, .T. ) ) .AND. ( ( l_columnIndex < l_columns ) )
                l_geographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( JR_I32( l_topRightGeographicMapCellPosition:getColumn_0() + l_columnIndex ), JR_I32( l_topRightGeographicMapCellPosition:getRow_0() + l_rowIndex ) )
                l_reusableList:add_1( l_geographicMapCellPosition )
            ENDDO
        ENDDO
        RETURN l_reusableList

    
METHOD getAllSurrounding_3(l_geographicMapInterface, l_occupyList, l_reusableList) CLASS CellPositionsUtil
   LOCAL l_index, jvforN69963, l_layerGeographicMapCellPosition, l_surroundingGeographicMapCellPositionList, l_index2, jvforN70119, l_geographicMapCellPosition
        l_reusableList:clear_0()
        l_index := JR_I32( l_occupyList:size_0() - 1 )
        jvforN69963 := .T.
        DO WHILE IIF( jvforN69963, ( jvforN69963 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_layerGeographicMapCellPosition := l_occupyList:get_1( l_index )
            l_surroundingGeographicMapCellPositionList := ::getAllSurroundingAt_3( l_geographicMapInterface, l_layerGeographicMapCellPosition, Self:f_reusableSingleThreadedSurroundingList )
            l_index2 := JR_I32( l_surroundingGeographicMapCellPositionList:size_0() - 1 )
            jvforN70119 := .T.
            DO WHILE IIF( jvforN70119, ( jvforN70119 := .F., .T. ), ( l_index2--, .T. ) ) .AND. ( ( l_index2 >= 0 ) )
                l_geographicMapCellPosition := l_surroundingGeographicMapCellPositionList:get_1( l_index2 )
                IF ( ( ! l_reusableList:contains_1( l_geographicMapCellPosition ) ) .AND. ( ! l_occupyList:contains_1( l_geographicMapCellPosition ) ) )
                    l_reusableList:add_1( l_geographicMapCellPosition )
                ENDIF
            ENDDO
        ENDDO
        RETURN l_reusableList

    
METHOD getAllSurroundingAt_3(l_geographicMapInterface, l_layerGeographicMapCellPosition, l_reusableSurroundingList) CLASS CellPositionsUtil
   LOCAL l_geographicMapCellPositionFactory, l_tiledLayer, l_row, l_column, l_index, jvforN70974, l_geographicMapCellPosition
        l_reusableSurroundingList:clear_0()
        l_geographicMapCellPositionFactory := l_geographicMapInterface:getGeographicMapCellPositionFactory_0()
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        l_row := 0
        l_column := 0
        l_index := 0
        jvforN70974 := .T.
        DO WHILE IIF( jvforN70974, ( jvforN70974 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 8 ) )
            l_column := ( l_layerGeographicMapCellPosition:getColumn_0() + Self:f_surroundArray[ l_index + 1 ][ 1 ] )
            l_row := ( l_layerGeographicMapCellPosition:getRow_0() + Self:f_surroundArray[ l_index + 1 ][ 2 ] )
            IF l_tiledLayer:isOnTileLayer_2( l_column, l_row )
                l_geographicMapCellPosition := l_geographicMapCellPositionFactory:getAt_2( l_column, l_row )
                l_reusableSurroundingList:add_1( l_geographicMapCellPosition )
            ENDIF
        ENDDO
        RETURN l_reusableSurroundingList



