// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGeographicMap INHERIT BaseRaceTrackGeographicMap
   VAR f_customMapGenerator
   METHOD initFields_RaceTrackGeographicMap()
   METHOD jinit_RaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory)
   METHOD getCustomMapGenerator_0()
   METHOD isValid_1(l_geographicMapCellPosition)
ENDCLASS

CREATE CLASS RaceTrackGeographicMap_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackGeographicMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGeographicMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGeographicMap_jstatics
   RETURN Self

METHOD initFields_RaceTrackGeographicMap() CLASS RaceTrackGeographicMap
   RaceTrackGeographicMap_jcls()
   RETURN Self

    
METHOD jinit_RaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory, l_customMapGeneratorBaseFactory) CLASS RaceTrackGeographicMap
        ::BaseRaceTrackGeographicMap:jinit_BaseRaceTrackGeographicMap_7( l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface:getInstance_2( l_raceTrackInfo, l_raceTrackData ), BasicGeographicMapFactory():jinit_BasicGeographicMapFactory_0():getInstance_5( l_raceTrackInfo, l_raceTrackData, l_tiledLayerFactoryInterface, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellTypeFactory ), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory )
        ::initFields_RaceTrackGeographicMap()
        Self:f_customMapGenerator := l_customMapGeneratorBaseFactory:create_1( Self )
   RETURN Self

    
METHOD getCustomMapGenerator_0() CLASS RaceTrackGeographicMap
        RETURN Self:f_customMapGenerator

    
METHOD isValid_1(l_geographicMapCellPosition) CLASS RaceTrackGeographicMap
   LOCAL l_customMapArray, l_stringBuffer
        l_customMapArray := Self:f_customMapGenerator:getCustomMapArray_0()
        IF ( l_geographicMapCellPosition:getColumn_0() >= Len( l_customMapArray[ 1 ] ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Column: " )
            l_stringBuffer:appendint_1( l_geographicMapCellPosition:getColumn_0() )
            l_stringBuffer:append_1( e" not in: " )
            l_stringBuffer:appendint_1( Len( l_customMapArray[ 1 ] ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
            IF ( l_geographicMapCellPosition:getColumn_0() == Len( l_customMapArray[ 1 ] ) )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ELSEIF ( l_geographicMapCellPosition:getRow_0() > Len( l_customMapArray ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Row: " )
            l_stringBuffer:appendint_1( l_geographicMapCellPosition:getRow_0() )
            l_stringBuffer:append_1( e" not in: " )
            l_stringBuffer:appendint_1( Len( l_customMapArray ) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_IS_VALID )
            IF ( l_geographicMapCellPosition:getRow_0() == Len( l_customMapArray ) )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ENDIF
        RETURN .T.



