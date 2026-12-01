// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.pathfinding
#include "hbclass.ch"

CREATE CLASS GeographicMapCellPathHistoryInfo INHERIT JObject
   VAR f_previousGeographicMapCellPosition
   VAR f_previousOnPathGeographicMapCellPosition
   VAR f_nextUnvisitedOnPathGeographicM_577cf9002c
   VAR f_nextOnPathGeographicMapCellPosition
   VAR f_nextChosenOnPathGeographicMapCellPosition
   MESSAGE initFields_GeographicMapCellPathHistoryInfo METHOD jm1()
   MESSAGE jinit_GeographicMapCellPathHistoryInfo_0 METHOD jm2()
   MESSAGE getPreviousGeographicMapCellPosition_0 METHOD jm3()
   MESSAGE setPreviousGeographicMapCellPosition_1 METHOD jm4(l_previousGeographicMapCellPosition)
   MESSAGE getPreviousOnPathGeographicMapCellPosition_0 METHOD jm5()
   MESSAGE setPreviousOnPathGeographicMapCellPosition_1 METHOD jm6(l_previousOnPathGeographicMapCellPosition)
   MESSAGE getNextUnvisitedOnPathGeographic_67a3fe2db0 METHOD jm7()
   MESSAGE setNextUnvisitedOnPathGeographic_579e7165bd METHOD jm8(l_nextUnvisitedOnPathGeographicM_fdd5c651e6)
   MESSAGE getNextOnPathGeographicMapCellPosition_0 METHOD jm9()
   MESSAGE setNextOnPathGeographicMapCellPosition_1 METHOD jm10(l_nextOnPathGeographicMapCellPosition)
   MESSAGE getNextChosenOnPathGeographicMap_b394325547 METHOD jm11()
   MESSAGE setNextChosenOnPathGeographicMap_0045ccf8bc METHOD jm12(l_nextChosenOnPathGeographicMapCellPosition)
ENDCLASS

CREATE CLASS GeographicMapCellPathHistoryInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GeographicMapCellPathHistoryInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GeographicMapCellPathHistoryInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GeographicMapCellPathHistoryInfo_jstatics
   RETURN Self

METHOD jm1() CLASS GeographicMapCellPathHistoryInfo
   GeographicMapCellPathHistoryInfo_jcls()
    ::f_previousGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_previousOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_nextUnvisitedOnPathGeographicM_577cf9002c := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_nextOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_nextChosenOnPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
   RETURN Self

METHOD jm2() CLASS GeographicMapCellPathHistoryInfo
   ::JObject:jinit_JObject_0()
   ::initFields_GeographicMapCellPathHistoryInfo()
   RETURN Self

    
METHOD jm3() CLASS GeographicMapCellPathHistoryInfo
        RETURN Self:f_previousGeographicMapCellPosition

    
METHOD jm4(l_previousGeographicMapCellPosition) CLASS GeographicMapCellPathHistoryInfo
        Self:f_previousGeographicMapCellPosition := l_previousGeographicMapCellPosition
    RETURN NIL

    
METHOD jm5() CLASS GeographicMapCellPathHistoryInfo
        RETURN Self:f_previousOnPathGeographicMapCellPosition

    
METHOD jm6(l_previousOnPathGeographicMapCellPosition) CLASS GeographicMapCellPathHistoryInfo
        Self:f_previousOnPathGeographicMapCellPosition := l_previousOnPathGeographicMapCellPosition
    RETURN NIL

    
METHOD jm7() CLASS GeographicMapCellPathHistoryInfo
        RETURN Self:f_nextUnvisitedOnPathGeographicM_577cf9002c

    
METHOD jm8(l_nextUnvisitedOnPathGeographicM_fdd5c651e6) CLASS GeographicMapCellPathHistoryInfo
        Self:f_nextUnvisitedOnPathGeographicM_577cf9002c := l_nextUnvisitedOnPathGeographicM_fdd5c651e6
    RETURN NIL

    
METHOD jm9() CLASS GeographicMapCellPathHistoryInfo
        RETURN Self:f_nextOnPathGeographicMapCellPosition

    
METHOD jm10(l_nextOnPathGeographicMapCellPosition) CLASS GeographicMapCellPathHistoryInfo
        Self:f_nextOnPathGeographicMapCellPosition := l_nextOnPathGeographicMapCellPosition
    RETURN NIL

    
METHOD jm11() CLASS GeographicMapCellPathHistoryInfo
        RETURN Self:f_nextChosenOnPathGeographicMapCellPosition

    
METHOD jm12(l_nextChosenOnPathGeographicMapCellPosition) CLASS GeographicMapCellPathHistoryInfo
        Self:f_nextChosenOnPathGeographicMapCellPosition := l_nextChosenOnPathGeographicMapCellPosition
    RETURN NIL



