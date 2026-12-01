// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScores INHERIT HighScores
   VAR f_logUtil
   VAR f_enumerationUtil
   VAR f_abeClientInformation
   VAR f_softwareInformation
   VAR f_ascending_0
   VAR f_ASCENDING_9
   METHOD initFields_RemoteHighScores()
   METHOD jinit_RemoteHighScores_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_ascending, l_preload)
   METHOD addHighScore_1(l_newHighScore)
   METHOD update_1(l_hashtable)
   METHOD setAscending_1(l_ascending)
   METHOD getAscending_0()
   METHOD getSoftwareInformation_0()
ENDCLASS

CREATE CLASS RemoteHighScores_jstatics
   VAR f_hashTable
   METHOD jclinit()
   METHOD getInstance_6(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending)
   METHOD getInstancePreload_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload)
ENDCLASS

FUNCTION RemoteHighScores_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScores_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScores_jstatics
    ::f_hashTable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD initFields_RemoteHighScores() CLASS RemoteHighScores
   RemoteHighScores_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
    ::f_ASCENDING_9 := e"ASCENDING"
   RETURN Self

    
METHOD jinit_RemoteHighScores_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_ascending, l_preload) CLASS RemoteHighScores
        ::HighScores:jinit_HighScores_3( l_gameInfo:toString_0(), l_heading, l_columnTwoHeading )
        ::initFields_RemoteHighScores()
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_softwareInformation := l_softwareInformation
        ::setAscending_1( l_ascending )
        IF l_preload
            RemoteHighScoresProcessorFactory_jcls():getInstance_0():process_3( Self, Self:f_abeClientInformation, l_gameInfo )
        ENDIF
   RETURN Self

    
METHOD getInstance_6(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending) CLASS RemoteHighScores_jstatics
        RETURN RemoteHighScores_jcls():getInstancePreload_7( l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, .T. )

    
METHOD getInstancePreload_7(l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload) CLASS RemoteHighScores_jstatics
   LOCAL l_logUtil, l_highScores, jvrv, jvx := "", jvcN71484, l_e, l_commonStrings
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_highScores := RemoteHighScores_jcls():f_hashTable:get_1( l_gameInfo )
            IF ( l_highScores == NIL )
                l_highScores := RemoteHighScores():jinit_RemoteHighScores_7( l_abeClientInformation, l_softwareInformation, l_gameInfo, l_heading, l_columnTwoHeading, l_isAscending, l_preload )
                RemoteHighScores_jcls():f_hashTable:put_2( l_gameInfo, l_highScores )
            ENDIF
            jvrv := l_highScores
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71484
            IF ValType( jvcN71484 ) != "C"
                jvcN71484 := JR_Caught( jvcN71484 )
                IF JR_InstanceOf( jvcN71484, "Exception" )
                l_e := jvcN71484
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:put_4( l_commonStrings:f_EXCEPTION, RemoteErrorHighScoresSingletonFactory_jcls():getInstance_0(), l_commonStrings:f_GET_INSTANCE, l_e )
            RETURN RemoteErrorHighScoresSingletonFactory_jcls():getInstance_0()
                ELSE
                    Break( jvcN71484 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD addHighScore_1(l_newHighScore) CLASS RemoteHighScores
        RemoteHighScoresSubmissionProcessorFactory_jcls():getInstance_0():process_3( Self, Self:f_abeClientInformation, l_newHighScore )
    RETURN NIL

    
METHOD update_1(l_hashtable) CLASS RemoteHighScores
   LOCAL l_vector, l_size, l_index, jvforN72825, l_highScoreVector, l_displayName, l_score, l_longScore, l_highScore, l_NEXT_ELEMENT, l_commonStrings, l_enumeration, l_nextElement
        ::getList_0():clear_0()
        l_vector := l_hashtable:get_1( RemoteHighScoresData_jcls():getInstance_0():f_HIGH_SCORES )
        IF ( l_vector != NIL )
            l_size := l_vector:size_0()
            l_index := 0
            jvforN72825 := .T.
            DO WHILE IIF( jvforN72825, ( jvforN72825 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_highScoreVector := l_vector:get_1( l_index )
                l_displayName := l_highScoreVector:get_1( 0 )
                l_score := l_highScoreVector:get_1( 1 )
                l_longScore := Long_jcls():parseLong_1( l_score )
                l_highScore := HighScore():jinit_HighScore_4( JR_I32( - ( 1 ) ), l_displayName, NIL, l_longScore )
                ::getList_0():add_1( l_highScore )
            ENDDO
        ELSE
            l_NEXT_ELEMENT := StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_NEXT ):append_1( e"Element: " ):toString_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_enumeration := l_hashtable:elements_0()
            l_nextElement := NIL
            DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
                l_nextElement := Self:f_enumerationUtil:nextElement_1( l_enumeration )
                Self:f_logUtil:putF_3( ( l_NEXT_ELEMENT + JR_Str( l_nextElement ) ), Self, l_commonStrings:f_PROCESS )
            ENDDO
        ENDIF
    RETURN NIL

    
METHOD setAscending_1(l_ascending) CLASS RemoteHighScores
        Self:f_ascending_0 := l_ascending
    RETURN NIL

    
METHOD getAscending_0() CLASS RemoteHighScores
        RETURN Self:f_ascending_0

    
METHOD getSoftwareInformation_0() CLASS RemoteHighScores
        RETURN Self:f_softwareInformation



