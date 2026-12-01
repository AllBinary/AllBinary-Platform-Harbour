// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPositionTracking INHERIT JObject
   VAR f_currentGeographicMapCellPosition
   VAR f_previousGeographicMapCellPosition
   VAR f_newGeographicMapCellPosition
   VAR f_currentCellType
   MESSAGE initFields_GeographicMapCellPositionTracking METHOD jm1()
   MESSAGE jinit_GeographicMapCellPositionTracking_0 METHOD jm2()
   METHOD getCurrentOverCellType_1(l_geographicMap)
   METHOD updateStart_2(l_gameCanvasInterface, l_layer)
   METHOD updateEnd_0()
   MESSAGE getPreviousGeographicMapCellPosition_0 METHOD jm3()
   MESSAGE getCurrentGeographicMapCellPosition_0 METHOD jm4()
ENDCLASS

CREATE CLASS GeographicMapCellPositionTracking_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPositionTracking_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPositionTracking_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPositionTracking_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPositionTracking
   GeographicMapCellPositionTracking_jcls()
    ::f_currentGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_newGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_currentCellType := GeographicMapCellType_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
   RETURN Self

    
METHOD jm2() CLASS GeographicMapCellPositionTracking
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellPositionTracking()
   RETURN Self

    
METHOD getCurrentOverCellType_1(l_geographicMap) CLASS GeographicMapCellPositionTracking
   LOCAL l_geographicMapCellPosition
        l_geographicMapCellPosition := Self:f_currentGeographicMapCellPosition
        IF ( ! JR_Eq( l_geographicMapCellPosition, Self:f_previousGeographicMapCellPosition ) )
            Self:f_currentCellType := l_geographicMap:getCellTypeAt_1( l_geographicMapCellPosition )
        ENDIF
        RETURN Self:f_currentCellType

    
METHOD updateStart_2(l_gameCanvasInterface, l_layer) CLASS GeographicMapCellPositionTracking
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface
        IF ( ! JR_Eq( l_gameCanvasInterface, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) )
            l_geographicMapCompositeInterface := l_gameCanvasInterface:getLayerManager_0()
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            Self:f_newGeographicMapCellPosition := l_geographicMapInterface:getCellPositionAtXY_2( JR_I32( l_layer:getXP_0() + l_layer:getHalfWidth_0() ), JR_I32( l_layer:getYP_0() + l_layer:getHalfHeight_0() ) )
            IF ( ! JR_Eq( Self:f_newGeographicMapCellPosition, Self:f_currentGeographicMapCellPosition ) )
                Self:f_currentGeographicMapCellPosition := Self:f_newGeographicMapCellPosition
                RETURN .T.
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD updateEnd_0() CLASS GeographicMapCellPositionTracking
        IF ( ! JR_Eq( Self:f_currentGeographicMapCellPosition, Self:f_previousGeographicMapCellPosition ) )
            Self:f_previousGeographicMapCellPosition := Self:f_currentGeographicMapCellPosition
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD jm3() CLASS GeographicMapCellPositionTracking
        RETURN Self:f_previousGeographicMapCellPosition

    
METHOD jm4() CLASS GeographicMapCellPositionTracking
        RETURN Self:f_currentGeographicMapCellPosition



