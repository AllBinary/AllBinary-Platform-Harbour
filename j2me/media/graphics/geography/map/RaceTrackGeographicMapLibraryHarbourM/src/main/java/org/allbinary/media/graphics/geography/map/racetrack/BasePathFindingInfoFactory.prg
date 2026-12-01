// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS BasePathFindingInfoFactory INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_BasePathFindingInfoFactory METHOD jm1()
   METHOD jinit_BasePathFindingInfoFactory_0()
   METHOD init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
   METHOD addStartPathFindingNode_2(l_pathFindingInfo, l_startGeographicMapCellPosition)
   METHOD addEndPathFindingNode_2(l_pathFindingInfo, l_endGeographicMapCellPosition)
   METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_graphArray)
ENDCLASS

CREATE CLASS BasePathFindingInfoFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasePathFindingInfoFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasePathFindingInfoFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasePathFindingInfoFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasePathFindingInfoFactory
   BasePathFindingInfoFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_BasePathFindingInfoFactory_0() CLASS BasePathFindingInfoFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasePathFindingInfoFactory()
   RETURN Self

    
METHOD init_3(l_geographicMapInterface, l_pathFindingInfo, l_mapArray) CLASS BasePathFindingInfoFactory
        
        l_geographicMapInterface:getGeographicMapCellPositionFactory_0():visit_1( BasePathFindingInfoFactory_RaceT_96cdcaa2db():jinit_BasePathFindingInfoFactory_082d23730b( Self, l_geographicMapInterface, l_pathFindingInfo, l_mapArray ) )
    RETURN NIL

    
METHOD addStartPathFindingNode_2(l_pathFindingInfo, l_startGeographicMapCellPosition) CLASS BasePathFindingInfoFactory
        l_pathFindingInfo:addStartPathFindingNode_1( PathFindingNode():jinit_PathFindingNode_2( NullUtil_jcls():getInstance_0():f_NULL_OBJECT, l_startGeographicMapCellPosition ) )
    RETURN NIL

    
METHOD addEndPathFindingNode_2(l_pathFindingInfo, l_endGeographicMapCellPosition) CLASS BasePathFindingInfoFactory
        l_pathFindingInfo:addEndPathFindingNode_1( PathFindingNode():jinit_PathFindingNode_2( NullUtil_jcls():getInstance_0():f_NULL_OBJECT, l_endGeographicMapCellPosition ) )
    RETURN NIL

    
METHOD getInstancePathFindingInfo_2(l_geographicMapInterface, l_graphArray) CLASS BasePathFindingInfoFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )


CREATE CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db INHERIT JObject
   VAR f_startLineId INIT 0
   VAR f_finishLineId INIT 0
   VAR f_pathFindingInfoFactory
   VAR f_geographicMapInterface
   VAR f_pathFindingInfo
   VAR f_mapArray
   MESSAGE initFields_BasePathFindingInfoFa_48caddccaf METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasePathFindingInfoFactory_082d23730b METHOD jm2(l_pathFindingInfoFactory, l_geographicMapInterface, l_pathFindingInfo, l_mapArray)
   METHOD visit_2(l_tiledLayer, l_cellPosition)
ENDCLASS

CREATE CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasePathFindingInfoFactory_RaceT_96cdcaa2db_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasePathFindingInfoFactory_RaceT_96cdcaa2db_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db_jstatics
   RETURN Self

METHOD jm1() CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db
   BasePathFindingInfoFactory_RaceT_96cdcaa2db_jcls()
   RETURN Self

METHOD jifaces() CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db
   RETURN " GeographicMapCellPositionFactoryInitVisitorInterface " + ::JObject:jifaces()

            
METHOD jm2(l_pathFindingInfoFactory, l_geographicMapInterface, l_pathFindingInfo, l_mapArray) CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db
   LOCAL l_raceTrackGeographicMapCellTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasePathFindingInfoFa_48caddccaf()
                Self:f_pathFindingInfoFactory := l_pathFindingInfoFactory
                Self:f_geographicMapInterface := l_geographicMapInterface
                Self:f_pathFindingInfo := l_pathFindingInfo
                Self:f_mapArray := l_mapArray
                l_raceTrackGeographicMapCellTypeFactory := l_geographicMapInterface:getGeographicMapCellTypeFactory_0()
                Self:f_startLineId := l_raceTrackGeographicMapCellTypeFactory:getStartType_0()
                Self:f_finishLineId := l_raceTrackGeographicMapCellTypeFactory:getEndType_0()
   RETURN Self

            
METHOD visit_2(l_tiledLayer, l_cellPosition) CLASS BasePathFindingInfoFactory_RaceT_96cdcaa2db
   LOCAL l_row, l_column, l_cellTypeId, l_geographicCellType, l_raceTrackGeographicMapCellTypeFactory, l_geographicMapCellTypeFactory, jvcN71391, l_e, l_commonSeps
                l_row := l_cellPosition:getRow_0()
                l_column := l_cellPosition:getColumn_0()
                BEGIN SEQUENCE WITH {| e | Break( e ) }
                    l_cellTypeId := Self:f_mapArray[ l_row + 1 ][ l_column + 1 ]
                    l_geographicCellType := Self:f_geographicMapInterface:getCellTypeFromMapCellTypeInt_1( l_cellTypeId )
                    IF ( l_geographicCellType == Self:f_startLineId )
                        Self:f_pathFindingInfoFactory:addStartPathFindingNode_2( Self:f_pathFindingInfo, l_cellPosition )
                    ENDIF
                    IF ( l_geographicCellType == Self:f_finishLineId )
                        IF ( l_geographicCellType == Self:f_startLineId )
                            Self:f_pathFindingInfoFactory:addEndPathFindingNode_2( Self:f_pathFindingInfo, Self:f_geographicMapInterface:getGeographicMapCellPositionFact_21535f59ff():getInstance_7( Self:f_geographicMapInterface, l_cellPosition:getColumn_0(), l_cellPosition:getRow_0(), l_tiledLayer:getColumns_0(), l_tiledLayer:getRows_0(), l_tiledLayer:getCellWidth_0(), l_tiledLayer:getCellHeight_0() ) )
                        ELSE
                            Self:f_pathFindingInfoFactory:addEndPathFindingNode_2( Self:f_pathFindingInfo, l_cellPosition )
                        ENDIF
                    ENDIF
                    l_raceTrackGeographicMapCellTypeFactory := Self:f_geographicMapInterface:getGeographicMapCellTypeFactory_0()
                    l_geographicMapCellTypeFactory := GeographicMapCellTypeFactory_jcls():getInstance_0()
                    IF l_raceTrackGeographicMapCellTypeFactory:isPath_1( l_geographicMapCellTypeFactory:get_1( l_geographicCellType ) )
                        RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():getInstance_0():track_1( l_cellPosition )
                    ELSE
                    ENDIF
                RECOVER USING jvcN71391
                    IF ValType( jvcN71391 ) != "C"
                        jvcN71391 := JR_Caught( jvcN71391 )
                        IF JR_InstanceOf( jvcN71391, "Exception" )
                        l_e := jvcN71391
                    l_commonSeps := CommonSeps_jcls():getInstance_0()
                    Self:f_pathFindingInfoFactory:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( l_commonSeps:f_BRACKET_OPEN ):appendint_1( l_row ):append_1( l_commonSeps:f_BRACKET_CLOSE ):append_1( l_commonSeps:f_BRACKET_OPEN ):appendint_1( l_column ):append_1( e"] in [" ):appendint_1( Len( Self:f_mapArray ) ):append_1( l_commonSeps:f_BRACKET_CLOSE ):append_1( l_commonSeps:f_BRACKET_OPEN ):appendint_1( Len( Self:f_mapArray[ 1 ] ) ):append_1( l_commonSeps:f_BRACKET_CLOSE ):toString_0(), Self, e"visit", l_e )
                    Break( JR_Throwable( l_e ) )
                        ELSE
                            Break( jvcN71391 )
                        ENDIF
                    ENDIF
                END SEQUENCE
            RETURN NIL



