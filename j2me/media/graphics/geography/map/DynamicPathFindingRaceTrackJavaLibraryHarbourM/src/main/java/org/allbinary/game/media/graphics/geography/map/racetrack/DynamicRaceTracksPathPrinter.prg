// Generated Code Do Not Modify
// package org.allbinary.game.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS DynamicRaceTracksPathPrinter INHERIT RaceTracksPathPrinter
   VAR f_logUtil
   MESSAGE initFields_DynamicRaceTracksPathPrinter METHOD jm1()
   MESSAGE jinit_DynamicRaceTracksPathPrinter_0 METHOD jm2()
   METHOD printAllPaths_3(l_raceTrackGeographicMapInterfac_2274cf3945, l_pathFindingInfo, l_size)
ENDCLASS

CREATE CLASS DynamicRaceTracksPathPrinter_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DynamicRaceTracksPathPrinter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DynamicRaceTracksPathPrinter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DynamicRaceTracksPathPrinter_jstatics
   RETURN Self

METHOD jm1() CLASS DynamicRaceTracksPathPrinter
   DynamicRaceTracksPathPrinter_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS DynamicRaceTracksPathPrinter
   ::RaceTracksPathPrinter:jinit_RaceTracksPathPrinter_0()
   ::initFields_DynamicRaceTracksPathPrinter()
   RETURN Self

    
METHOD printAllPaths_3(l_raceTrackGeographicMapInterfac_2274cf3945, l_pathFindingInfo, l_size) CLASS DynamicRaceTracksPathPrinter
   LOCAL l_index, jvforN70589, l_geographicMapInterface, l_list, jvcN70581, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_index := 0
            jvforN70589 := .T.
            DO WHILE IIF( jvforN70589, ( jvforN70589 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_geographicMapInterface := l_raceTrackGeographicMapInterfac_2274cf3945:getTrackInstance_1( SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( l_index ) )
                l_list := PathGenerator_jcls():getInstance_0():createList_4( l_geographicMapInterface, RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():getInstance_0(), l_pathFindingInfo, 10 )
                System_jcls():f_out:println_1( ( e"Track " + JR_Str( l_index ) ) )
                ::printPaths_1( l_list )
            ENDDO
        RECOVER USING jvcN70581
            IF ValType( jvcN70581 ) != "C"
                jvcN70581 := JR_Caught( jvcN70581 )
                IF JR_InstanceOf( jvcN70581, "Exception" )
                l_e := jvcN70581
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN70581 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



