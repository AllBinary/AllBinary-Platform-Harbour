// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS CustomMapGenerator INHERIT CustomMapGeneratorBase
   VAR f_customMapArray
   VAR f_raceTrackGeographicMap
   VAR f_geographicMapCellTypeFactory
   VAR f_dropCellPositionHistory
   METHOD initFields_CustomMapGenerator()
   METHOD jinit_CustomMapGenerator_1(l_raceTrackGeographicMap)
   METHOD copyMapIntoCustomMap_0()
   METHOD getCustomType_3(l_column, l_row, l_currentType)
   METHOD getCustomMapArray_0()
ENDCLASS

CREATE CLASS CustomMapGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomMapGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomMapGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomMapGenerator_jstatics
   RETURN Self

METHOD initFields_CustomMapGenerator() CLASS CustomMapGenerator
   CustomMapGenerator_jcls()
    ::f_dropCellPositionHistory := DropCellPositionHistory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CustomMapGenerator_1(l_raceTrackGeographicMap) CLASS CustomMapGenerator
   LOCAL l_mapArray, l_size2
   ::CustomMapGeneratorBase:jinit_CustomMapGeneratorBase_0()
   ::initFields_CustomMapGenerator()
        Self:f_raceTrackGeographicMap := l_raceTrackGeographicMap
        Self:f_geographicMapCellTypeFactory := Self:f_raceTrackGeographicMap:getGeographicMapCellTypeFactory_0()
        l_mapArray := l_raceTrackGeographicMap:getRaceTrackData_0():getMapArray_0()
        l_size2 := Len( l_mapArray[ 1 ] )
        Self:f_customMapArray := JR_NewArray2( Len( l_mapArray ), l_size2, 0 )
        IF ( ( Len( l_mapArray ) != Len( Self:f_customMapArray ) ) .OR. ( Len( l_mapArray[ 1 ] ) != Len( Self:f_customMapArray[ 1 ] ) ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Array Incorrect" ) ) )
        ENDIF
   RETURN Self

    
METHOD copyMapIntoCustomMap_0() CLASS CustomMapGenerator
   LOCAL l_mapArray, l_startIndex2, l_index, jvforN77443, l_index2, jvforN77451
        l_mapArray := Self:f_raceTrackGeographicMap:getRaceTrackData_0():getMapArray_0()
        l_startIndex2 := JR_I32( Len( l_mapArray[ 1 ] ) - 1 )
        l_index := JR_I32( Len( l_mapArray ) - 1 )
        jvforN77443 := .T.
        DO WHILE IIF( jvforN77443, ( jvforN77443 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_index2 := l_startIndex2
            jvforN77451 := .T.
            DO WHILE IIF( jvforN77451, ( jvforN77451 := .F., .T. ), ( l_index2--, .T. ) ) .AND. ( ( l_index2 >= 0 ) )
                Self:f_customMapArray[ l_index + 1 ][ l_index2 + 1 ] := ::getCustomType_3( l_index2, l_index, l_mapArray[ l_index + 1 ][ l_index2 + 1 ] )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD getCustomType_3(l_column, l_row, l_currentType) CLASS CustomMapGenerator
   LOCAL l_emptyType, l_geographicMapCellPositionFactory, l_cellPosition, l_layer, l_rtsLayer
        l_emptyType := Self:f_geographicMapCellTypeFactory:getEmptyType_0()
        l_geographicMapCellPositionFactory := Self:f_raceTrackGeographicMap:getGeographicMapCellPositionFactory_0()
        l_cellPosition := l_geographicMapCellPositionFactory:getAt_2( l_column, l_row )
        IF Self:f_dropCellPositionHistory:isCellPositionWithDrop_1( l_cellPosition )
            l_layer := Self:f_dropCellPositionHistory:getLayerInterface_1( l_cellPosition )
            IF ( JR_Eq( l_layer, AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER ) )
                RETURN l_emptyType
            ENDIF
            l_rtsLayer := l_layer
            IF ( ! (( l_rtsLayer:getType_0() == WaypointLayer_jcls():getStaticType_0() )) )
                RETURN l_emptyType
            ENDIF
        ENDIF
        RETURN l_currentType

    
METHOD getCustomMapArray_0() CLASS CustomMapGenerator
        RETURN Self:f_customMapArray



