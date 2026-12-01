// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS BasicGeographicMap INHERIT SimpleGeographicMap
   VAR f_mathUtil
   VAR f_geographicMapCellPositionFactory
   VAR f_geographicMapCellPositionFactoryInterface
   VAR f_geographicMapCellTypeFactory
   METHOD initFields_BasicGeographicMap()
   METHOD jifaces()
   METHOD jinit_BasicGeographicMap_9(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory)
   METHOD getCellPosition_2(l_direction, l_oldGeographicMapCellPosition)
   METHOD getCellPositionNoThrow_2(l_direction, l_oldGeographicMapCellPosition)
   METHOD isOfFourDirections_2(l_oldGeographicMapCellPosition, l_newGeographicMapCellPosition)
   METHOD getCellPositionAtXY_2(l_x, l_y)
   METHOD getCellPositionAtXYNoThrow_2(l_x, l_y)
   METHOD isOnMap_1(l_geographicMapCellPosition)
   METHOD getCellPositionAtNoThrow_5(l_x, l_y, l_x2, l_y2, l_geographicMapCellPositionList)
   METHOD getCellPositionsAt_3(l_layer, l_currentCellPositionArray, l_cellPositionArray)
   METHOD getCellTypeAtXY_2(l_x, l_y)
   METHOD getGeographicMapCellPositionFactory_0()
   METHOD getGeographicMapCellPositionFact_21535f59ff()
   METHOD getGeographicMapCellTypeFactory_0()
   METHOD getId_0()
   METHOD getName_0()
   METHOD reset_0()
   METHOD getAllBinaryTiledLayer_0()
   METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
   METHOD getCellTypeAt_1(l_cellPosition)
   METHOD getForegroundBasicColor_0()
   METHOD getBackgroundBasicColor_0()
ENDCLASS

CREATE CLASS BasicGeographicMap_jstatics
   VAR f_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGeographicMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGeographicMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGeographicMap_jstatics
    ::f_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY := JR_NewArray( 0, NIL )
   RETURN Self

METHOD initFields_BasicGeographicMap() CLASS BasicGeographicMap
   BasicGeographicMap_jcls()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicGeographicMap
   RETURN " GeographicMapInterface " + ::SimpleGeographicMap:jifaces()

    
METHOD jinit_BasicGeographicMap_9(l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory) CLASS BasicGeographicMap
        ::SimpleGeographicMap:jinit_SimpleGeographicMap_6( l_id, l_name, l_cellTypeIdToGeographicMapCellType, l_tiledLayer, l_foregroundBasicColor, l_backgroundBasicColor )
        ::initFields_BasicGeographicMap()
        Self:f_geographicMapCellPositionFactoryInterface := l_geographicMapCellPositionFactoryInterface
        Self:f_geographicMapCellPositionFactory := l_geographicMapCellPositionBaseFactory:getInstance_1( Self )
        Self:f_geographicMapCellTypeFactory := l_geographicMapCellTypeFactory
   RETURN Self

    
METHOD getCellPosition_2(l_direction, l_oldGeographicMapCellPosition) CLASS BasicGeographicMap
   LOCAL jvswN69618, jvsfN69618, jvsdN69618
        jvswN69618 := l_direction
        jvsfN69618 := .F.
        jvsdN69618 := ! ( ( jvswN69618 == 0 ) .OR. ( jvswN69618 == 1 ) .OR. ( jvswN69618 == 2 ) .OR. ( jvswN69618 == 3 ) )
        DO WHILE .T.
        IF jvsfN69618 .OR. ( jvswN69618 == 0 )
            jvsfN69618 := .T.
                RETURN Self:f_geographicMapCellPositionFactory:getAt_2( JR_I32( l_oldGeographicMapCellPosition:getColumn_0() - 1 ), l_oldGeographicMapCellPosition:getRow_0() )
        ENDIF
        IF jvsfN69618 .OR. ( jvswN69618 == 1 )
            jvsfN69618 := .T.
                RETURN Self:f_geographicMapCellPositionFactory:getAt_2( JR_I32( l_oldGeographicMapCellPosition:getColumn_0() + 1 ), l_oldGeographicMapCellPosition:getRow_0() )
        ENDIF
        IF jvsfN69618 .OR. ( jvswN69618 == 2 )
            jvsfN69618 := .T.
                RETURN Self:f_geographicMapCellPositionFactory:getAt_2( l_oldGeographicMapCellPosition:getColumn_0(), JR_I32( l_oldGeographicMapCellPosition:getRow_0() - 1 ) )
        ENDIF
        IF jvsfN69618 .OR. ( jvswN69618 == 3 )
            jvsfN69618 := .T.
                RETURN Self:f_geographicMapCellPositionFactory:getAt_2( l_oldGeographicMapCellPosition:getColumn_0(), JR_I32( l_oldGeographicMapCellPosition:getRow_0() + 1 ) )
        ENDIF
        IF jvsfN69618 .OR. jvsdN69618
            jvsfN69618 := .T.
                Break( JR_Throwable( Exception():jinit_Exception_1( e"Only Four Directions" ) ) )
        ENDIF
        EXIT
        ENDDO
    RETURN NIL

    
METHOD getCellPositionNoThrow_2(l_direction, l_oldGeographicMapCellPosition) CLASS BasicGeographicMap
   LOCAL jvswN70090, jvsfN70090, jvsdN70090
        jvswN70090 := l_direction
        jvsfN70090 := .F.
        jvsdN70090 := ! ( ( jvswN70090 == 0 ) .OR. ( jvswN70090 == 1 ) .OR. ( jvswN70090 == 2 ) .OR. ( jvswN70090 == 3 ) )
        DO WHILE .T.
        IF jvsfN70090 .OR. ( jvswN70090 == 0 )
            jvsfN70090 := .T.
                IF ( JR_I32( l_oldGeographicMapCellPosition:getColumn_0() - 1 ) >= 0 )
                    RETURN Self:f_geographicMapCellPositionFactory:getAt_2( JR_I32( l_oldGeographicMapCellPosition:getColumn_0() - 1 ), l_oldGeographicMapCellPosition:getRow_0() )
                ELSE
                    RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                ENDIF
        ENDIF
        IF jvsfN70090 .OR. ( jvswN70090 == 1 )
            jvsfN70090 := .T.
                IF ( JR_I32( l_oldGeographicMapCellPosition:getColumn_0() + 1 ) < ::getAllBinaryTiledLayer_0():getColumns_0() )
                    RETURN Self:f_geographicMapCellPositionFactory:getAt_2( JR_I32( l_oldGeographicMapCellPosition:getColumn_0() + 1 ), l_oldGeographicMapCellPosition:getRow_0() )
                ELSE
                    RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                ENDIF
        ENDIF
        IF jvsfN70090 .OR. ( jvswN70090 == 2 )
            jvsfN70090 := .T.
                IF ( JR_I32( l_oldGeographicMapCellPosition:getRow_0() - 1 ) >= 0 )
                    RETURN Self:f_geographicMapCellPositionFactory:getAt_2( l_oldGeographicMapCellPosition:getColumn_0(), JR_I32( l_oldGeographicMapCellPosition:getRow_0() - 1 ) )
                ELSE
                    RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                ENDIF
        ENDIF
        IF jvsfN70090 .OR. ( jvswN70090 == 3 )
            jvsfN70090 := .T.
                IF ( JR_I32( l_oldGeographicMapCellPosition:getRow_0() + 1 ) < ::getAllBinaryTiledLayer_0():getRows_0() )
                    RETURN Self:f_geographicMapCellPositionFactory:getAt_2( l_oldGeographicMapCellPosition:getColumn_0(), JR_I32( l_oldGeographicMapCellPosition:getRow_0() + 1 ) )
                ELSE
                    RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                ENDIF
        ENDIF
        IF jvsfN70090 .OR. jvsdN70090
            jvsfN70090 := .T.
                RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ENDIF
        EXIT
        ENDDO
    RETURN NIL

    
METHOD isOfFourDirections_2(l_oldGeographicMapCellPosition, l_newGeographicMapCellPosition) CLASS BasicGeographicMap
   LOCAL l_index, jvforN70873
        l_index := 0
        jvforN70873 := .T.
        DO WHILE IIF( jvforN70873, ( jvforN70873 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < 4 ) )
            IF ( JR_Eq( l_newGeographicMapCellPosition, ::getCellPositionNoThrow_2( l_index, l_oldGeographicMapCellPosition ) ) )
                RETURN .T.
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD getCellPositionAtXY_2(l_x, l_y) CLASS BasicGeographicMap
   LOCAL l_allBinaryTiledLayer, l_i_column, l_i_row
        l_allBinaryTiledLayer := ::getAllBinaryTiledLayer_0()
        l_i_column := Self:f_mathUtil:abs_1( JR_IDiv( l_x, l_allBinaryTiledLayer:getCellHeight_0() ) )
        l_i_row := Self:f_mathUtil:abs_1( JR_IDiv( l_y, l_allBinaryTiledLayer:getCellWidth_0() ) )
        RETURN Self:f_geographicMapCellPositionFactory:getAt_2( l_i_column, l_i_row )

    
METHOD getCellPositionAtXYNoThrow_2(l_x, l_y) CLASS BasicGeographicMap
   LOCAL l_allBinaryTiledLayer, l_i_column, l_i_row, jvrv, jvx := "", jvcN71752, l_e
        l_allBinaryTiledLayer := ::getAllBinaryTiledLayer_0()
        l_i_column := Self:f_mathUtil:abs_1( JR_IDiv( l_x, l_allBinaryTiledLayer:getCellHeight_0() ) )
        l_i_row := Self:f_mathUtil:abs_1( JR_IDiv( l_y, l_allBinaryTiledLayer:getCellWidth_0() ) )
        IF ( ( l_allBinaryTiledLayer:getColumns_0() > l_i_column ) .AND. ( l_allBinaryTiledLayer:getRows_0() > l_i_row ) )
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                jvrv := Self:f_geographicMapCellPositionFactory:getAt_2( l_i_column, l_i_row )
                jvx := "r"
                Break( JR_Esc() )
            RECOVER USING jvcN71752
                IF ValType( jvcN71752 ) != "C"
                    jvcN71752 := JR_Caught( jvcN71752 )
                    IF JR_InstanceOf( jvcN71752, "Exception" )
                    l_e := jvcN71752
                RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    ELSE
                        Break( jvcN71752 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF jvx == "r"
                RETURN jvrv
            ENDIF
        ELSE
            RETURN SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ENDIF
    RETURN NIL

    
METHOD isOnMap_1(l_geographicMapCellPosition) CLASS BasicGeographicMap
   LOCAL l_allBinaryTiledLayer, l_i_column, l_i_row
        l_allBinaryTiledLayer := ::getAllBinaryTiledLayer_0()
        l_i_column := l_geographicMapCellPosition:getColumn_0()
        l_i_row := l_geographicMapCellPosition:getRow_0()
        IF ( ( l_allBinaryTiledLayer:getColumns_0() > l_i_column ) .AND. ( l_allBinaryTiledLayer:getRows_0() > l_i_row ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getCellPositionAtNoThrow_5(l_x, l_y, l_x2, l_y2, l_geographicMapCellPositionList) CLASS BasicGeographicMap
   LOCAL l_allBinaryTiledLayer, l_i_columnMin, l_i_rowMin, l_i_columnMax, l_i_rowMax, l_columnIndex, jvforN72650, l_rowIndex, jvforN72658
        l_geographicMapCellPositionList:clear_0()
        l_allBinaryTiledLayer := ::getAllBinaryTiledLayer_0()
        l_i_columnMin := Self:f_mathUtil:abs_1( JR_IDiv( l_x, l_allBinaryTiledLayer:getCellHeight_0() ) )
        l_i_rowMin := Self:f_mathUtil:abs_1( JR_IDiv( l_y, l_allBinaryTiledLayer:getCellWidth_0() ) )
        l_i_columnMax := JR_I32( Self:f_mathUtil:abs_1( JR_IDiv( l_x2, l_allBinaryTiledLayer:getCellHeight_0() ) ) + 1 )
        l_i_rowMax := JR_I32( Self:f_mathUtil:abs_1( JR_IDiv( l_y2, l_allBinaryTiledLayer:getCellWidth_0() ) ) + 1 )
        l_columnIndex := l_i_columnMin
        jvforN72650 := .T.
        DO WHILE IIF( jvforN72650, ( jvforN72650 := .F., .T. ), ( l_columnIndex++, .T. ) ) .AND. ( ( l_columnIndex < l_i_columnMax ) )
            l_rowIndex := l_i_rowMin
            jvforN72658 := .T.
            DO WHILE IIF( jvforN72658, ( jvforN72658 := .F., .T. ), ( l_rowIndex++, .T. ) ) .AND. ( ( l_rowIndex < l_i_rowMax ) )
                IF ( ( l_allBinaryTiledLayer:getColumns_0() > l_columnIndex ) .AND. ( l_allBinaryTiledLayer:getRows_0() > l_rowIndex ) )
                    l_geographicMapCellPositionList:add_1( Self:f_geographicMapCellPositionFactory:getAt_2( l_columnIndex, l_rowIndex ) )
                ENDIF
            ENDDO
        ENDDO
        RETURN l_geographicMapCellPositionList

    
METHOD getCellPositionsAt_3(l_layer, l_currentCellPositionArray, l_cellPositionArray) CLASS BasicGeographicMap
   LOCAL l_hasChanged, l_size, l_size2, l_xPortion, l_yPortion, l_index, jvforN73373, l_index2, jvforN73381, l_x, l_y
        l_hasChanged := .F.
        l_size := Len( l_cellPositionArray )
        l_size2 := Len( l_cellPositionArray[ 1 ] )
        l_xPortion := JR_IDiv( l_layer:getXP_0(), (JR_I32( l_size - 1 )) )
        l_yPortion := JR_IDiv( l_layer:getYP_0(), (JR_I32( l_size - 1 )) )
        l_index := 0
        jvforN73373 := .T.
        DO WHILE IIF( jvforN73373, ( jvforN73373 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_index2 := 0
            jvforN73381 := .T.
            DO WHILE IIF( jvforN73381, ( jvforN73381 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_x := JR_I32( l_xPortion * l_index )
                l_y := JR_I32( l_yPortion * l_index )
                l_cellPositionArray[ l_index + 1 ][ l_index2 + 1 ] := ::getCellPositionAtXY_2( l_x, l_y )
                IF ( ! JR_Eq( l_currentCellPositionArray[ l_index + 1 ][ l_index2 + 1 ], l_cellPositionArray[ l_index + 1 ][ l_index2 + 1 ] ) )
                    l_hasChanged := .T.
                ENDIF
            ENDDO
        ENDDO
        RETURN l_hasChanged

    
METHOD getCellTypeAtXY_2(l_x, l_y) CLASS BasicGeographicMap
   LOCAL l_cellPosition
        l_cellPosition := ::getCellPositionAtXY_2( l_x, l_y )
        RETURN ::getCellTypeAt_1( l_cellPosition )

    
METHOD getGeographicMapCellPositionFactory_0() CLASS BasicGeographicMap
        RETURN Self:f_geographicMapCellPositionFactory

    
METHOD getGeographicMapCellPositionFact_21535f59ff() CLASS BasicGeographicMap
        RETURN Self:f_geographicMapCellPositionFactoryInterface

    
METHOD getGeographicMapCellTypeFactory_0() CLASS BasicGeographicMap
        RETURN Self:f_geographicMapCellTypeFactory

    
METHOD getId_0() CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getId_0()

    
METHOD getName_0() CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getName_0()

    
METHOD reset_0() CLASS BasicGeographicMap
        ::SimpleGeographicMap:reset_0()
    RETURN NIL

    
METHOD getAllBinaryTiledLayer_0() CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getAllBinaryTiledLayer_0()

    
METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId) CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getCellTypeFromMapCellTypeInt_1( l_cellTypeId )

    
METHOD getCellTypeAt_1(l_cellPosition) CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getCellTypeAt_1( l_cellPosition )

    
METHOD getForegroundBasicColor_0() CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getForegroundBasicColor_0()

    
METHOD getBackgroundBasicColor_0() CLASS BasicGeographicMap
        RETURN ::SimpleGeographicMap:getBackgroundBasicColor_0()



