// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackInfo INHERIT JObject
   VAR f_id
   VAR f_name
   VAR f_raceTrackFrictionProperties
   VAR f_foregroundBasicColor
   VAR f_backgroundBasicColor
   VAR f_qualifyTime INIT 0
   VAR f_worstContinuePosition INIT 0
   VAR f_totalLaps INIT 0
   METHOD initFields_RaceTrackInfo()
   METHOD jinit_RaceTrackInfo_8(l_id, l_name, l_raceTrackFrictionProperties, l_foregroundBasicColor, l_backgroundBasicColor, l_qualifyTime, l_worstContinuePosition, l_totalLaps)
   METHOD getId_0()
   METHOD setId_1(l_id)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD getQualifyTime_0()
   METHOD setQualifyTime_1(l_qualifyTime)
   METHOD getWorstContinuePosition_0()
   METHOD setWorstContinuePosition_1(l_worstContinuePosition)
   METHOD getTotalLaps_0()
   METHOD setTotalLaps_1(l_totalLaps)
   METHOD getForegroundBasicColor_0()
   METHOD setForegroundBasicColor_1(l_foregroundBasicColor)
   METHOD getBackgroundBasicColor_0()
   METHOD setBackgroundBasicColor_1(l_backgroundBasicColor)
   METHOD getRaceTrackFrictionProperties_0()
   METHOD setRaceTrackFrictionProperties_1(l_raceTrackFrictionProperties)
ENDCLASS

CREATE CLASS RaceTrackInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackInfo_jstatics
   RETURN Self

METHOD initFields_RaceTrackInfo() CLASS RaceTrackInfo
   RaceTrackInfo_jcls()
   RETURN Self

    
METHOD jinit_RaceTrackInfo_8(l_id, l_name, l_raceTrackFrictionProperties, l_foregroundBasicColor, l_backgroundBasicColor, l_qualifyTime, l_worstContinuePosition, l_totalLaps) CLASS RaceTrackInfo
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackInfo()
        Self:f_id := l_id
        Self:f_name := l_name
        Self:f_raceTrackFrictionProperties := l_raceTrackFrictionProperties
        Self:f_backgroundBasicColor := l_backgroundBasicColor
        Self:f_foregroundBasicColor := l_foregroundBasicColor
        Self:f_qualifyTime := l_qualifyTime
        Self:f_worstContinuePosition := l_worstContinuePosition
        Self:f_totalLaps := l_totalLaps
   RETURN Self

    
METHOD getId_0() CLASS RaceTrackInfo
        RETURN Self:f_id

    
METHOD setId_1(l_id) CLASS RaceTrackInfo
        Self:f_id := l_id
    RETURN NIL

    
METHOD getName_0() CLASS RaceTrackInfo
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS RaceTrackInfo
        Self:f_name := l_name
    RETURN NIL

    
METHOD getQualifyTime_0() CLASS RaceTrackInfo
        RETURN Self:f_qualifyTime

    
METHOD setQualifyTime_1(l_qualifyTime) CLASS RaceTrackInfo
        Self:f_qualifyTime := l_qualifyTime
    RETURN NIL

    
METHOD getWorstContinuePosition_0() CLASS RaceTrackInfo
        RETURN Self:f_worstContinuePosition

    
METHOD setWorstContinuePosition_1(l_worstContinuePosition) CLASS RaceTrackInfo
        Self:f_worstContinuePosition := l_worstContinuePosition
    RETURN NIL

    
METHOD getTotalLaps_0() CLASS RaceTrackInfo
        RETURN Self:f_totalLaps

    
METHOD setTotalLaps_1(l_totalLaps) CLASS RaceTrackInfo
        Self:f_totalLaps := l_totalLaps
    RETURN NIL

    
METHOD getForegroundBasicColor_0() CLASS RaceTrackInfo
        RETURN Self:f_foregroundBasicColor

    
METHOD setForegroundBasicColor_1(l_foregroundBasicColor) CLASS RaceTrackInfo
        Self:f_foregroundBasicColor := l_foregroundBasicColor
    RETURN NIL

    
METHOD getBackgroundBasicColor_0() CLASS RaceTrackInfo
        RETURN Self:f_backgroundBasicColor

    
METHOD setBackgroundBasicColor_1(l_backgroundBasicColor) CLASS RaceTrackInfo
        Self:f_backgroundBasicColor := l_backgroundBasicColor
    RETURN NIL

    
METHOD getRaceTrackFrictionProperties_0() CLASS RaceTrackInfo
        RETURN Self:f_raceTrackFrictionProperties

    
METHOD setRaceTrackFrictionProperties_1(l_raceTrackFrictionProperties) CLASS RaceTrackInfo
        Self:f_raceTrackFrictionProperties := l_raceTrackFrictionProperties
    RETURN NIL



