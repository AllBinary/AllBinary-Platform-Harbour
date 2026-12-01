// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS BaseRaceTrackGeographicMap INHERIT BasicGeographicMap
   VAR f_logUtil
   VAR f_raceTrackInfo
   VAR f_raceTrackData
   VAR f_miniGeographicMap
   MESSAGE initFields_BaseRaceTrackGeographicMap METHOD jm1()
   METHOD jifaces()
   METHOD jinit_BaseRaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayer, l_miniGeographicMap, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory)
   METHOD getRaceTrackInfo_0()
   METHOD setRaceTrackInfo_1(l_aRaceTrackInfo)
   METHOD setMiniBasicGeographicMap_1(l_miniBasicGeographicMap)
   METHOD getMiniBasicGeographicMap_0()
   METHOD getRaceTrackData_0()
   METHOD setRaceTrackData_1(l_raceTrackData)
   METHOD getId_0()
   METHOD getName_0()
   METHOD reset_0()
   METHOD getAllBinaryTiledLayer_0()
   METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId)
   METHOD getCellTypeAt_1(l_cellPosition)
   METHOD getForegroundBasicColor_0()
   METHOD getBackgroundBasicColor_0()
ENDCLASS

CREATE CLASS BaseRaceTrackGeographicMap_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseRaceTrackGeographicMap_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseRaceTrackGeographicMap_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseRaceTrackGeographicMap_jstatics
   RETURN Self

METHOD jm1() CLASS BaseRaceTrackGeographicMap
   BaseRaceTrackGeographicMap_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BaseRaceTrackGeographicMap
   RETURN " RaceTrackGeographicMapInterface " + ::BasicGeographicMap:jifaces()

    
METHOD jinit_BaseRaceTrackGeographicMap_7(l_raceTrackInfo, l_raceTrackData, l_tiledLayer, l_miniGeographicMap, l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory) CLASS BaseRaceTrackGeographicMap
   LOCAL l_miniTiledLayer, l_error, l_commonStrings
        ::BasicGeographicMap:jinit_BasicGeographicMap_9( l_raceTrackInfo:getId_0(), l_raceTrackInfo:getName_0(), l_raceTrackData:getCellTypeIdToGeographicMapCellTypeArray_0(), l_tiledLayer, l_raceTrackInfo:getForegroundBasicColor_0(), l_raceTrackInfo:getBackgroundBasicColor_0(), l_geographicMapCellPositionFactoryInterface, l_geographicMapCellPositionBaseFactory, l_geographicMapCellTypeFactory )
        ::initFields_BaseRaceTrackGeographicMap()
        Self:f_raceTrackInfo := l_raceTrackInfo
        Self:f_raceTrackData := l_raceTrackData
        Self:f_miniGeographicMap := l_miniGeographicMap
        l_miniTiledLayer := Self:f_miniGeographicMap:getAllBinaryTiledLayer_0()
        IF ( l_miniTiledLayer:getColumns_0() != ::getGeographicMapCellPositionFactory_0():getColumns_0() )
            l_error := StringMaker():jinit_StringMaker_0():append_1( e"RaceTrackMap has incorrect Mini Map columns: " ):appendint_1( l_miniTiledLayer:getColumns_0() ):append_1( e" != " ):appendint_1( ::getGeographicMapCellPositionFactory_0():getColumns_0() ):toString_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR )
            Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )
        ENDIF
        IF ( l_miniTiledLayer:getRows_0() != ::getGeographicMapCellPositionFactory_0():getRows_0() )
            l_error := e"RaceTrackMap has incorrect Mini Map rows"
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:putF_3( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_CONSTRUCTOR )
            Break( JR_Throwable( Exception():jinit_Exception_1( l_error ) ) )
        ENDIF
   RETURN Self

    
METHOD getRaceTrackInfo_0() CLASS BaseRaceTrackGeographicMap
        RETURN Self:f_raceTrackInfo

    
METHOD setRaceTrackInfo_1(l_aRaceTrackInfo) CLASS BaseRaceTrackGeographicMap
        Self:f_raceTrackInfo := l_aRaceTrackInfo
    RETURN NIL

    
METHOD setMiniBasicGeographicMap_1(l_miniBasicGeographicMap) CLASS BaseRaceTrackGeographicMap
        Self:f_miniGeographicMap := l_miniBasicGeographicMap
    RETURN NIL

    
METHOD getMiniBasicGeographicMap_0() CLASS BaseRaceTrackGeographicMap
        RETURN Self:f_miniGeographicMap

    
METHOD getRaceTrackData_0() CLASS BaseRaceTrackGeographicMap
        RETURN Self:f_raceTrackData

    
METHOD setRaceTrackData_1(l_raceTrackData) CLASS BaseRaceTrackGeographicMap
        Self:f_raceTrackData := l_raceTrackData
    RETURN NIL

    
METHOD getId_0() CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getId_0()

    
METHOD getName_0() CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getName_0()

    
METHOD reset_0() CLASS BaseRaceTrackGeographicMap
        ::BasicGeographicMap:reset_0()
    RETURN NIL

    
METHOD getAllBinaryTiledLayer_0() CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getAllBinaryTiledLayer_0()

    
METHOD getCellTypeFromMapCellTypeInt_1(l_cellTypeId) CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getCellTypeFromMapCellTypeInt_1( l_cellTypeId )

    
METHOD getCellTypeAt_1(l_cellPosition) CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getCellTypeAt_1( l_cellPosition )

    
METHOD getForegroundBasicColor_0() CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getForegroundBasicColor_0()

    
METHOD getBackgroundBasicColor_0() CLASS BaseRaceTrackGeographicMap
        RETURN ::BasicGeographicMap:getBackgroundBasicColor_0()



