// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS BasicHighScoresFactory INHERIT HighScoresBase
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_softwareInformation
   VAR f_highScoresArray
   VAR f_TOP
   VAR f_SCORES
   VAR f_PERSONAL_HIGH_SCORES
   VAR f_WORLD_TOP_SCORES
   VAR f_FETCH
   METHOD initFields_BasicHighScoresFactory()
   METHOD jinit_BasicHighScoresFactory_2(l_abeClientInformation, l_softwareInformation)
   METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener)
   METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload)
   METHOD createHighScoresHelper_0()
ENDCLASS

CREATE CLASS BasicHighScoresFactory_jstatics
   METHOD jclinit()
   METHOD loaded_1(l_index2)
ENDCLASS

FUNCTION BasicHighScoresFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicHighScoresFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicHighScoresFactory_jstatics
   RETURN Self

METHOD initFields_BasicHighScoresFactory() CLASS BasicHighScoresFactory
   BasicHighScoresFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_highScoresArray := JR_NewArray( 2, NIL )
    ::f_TOP := e"Top"
    ::f_SCORES := e"Scores"
    ::f_PERSONAL_HIGH_SCORES := e"Personal Top Scores"
    ::f_WORLD_TOP_SCORES := e"World Top Scores"
    ::f_FETCH := e"fetchHighScores"
   RETURN Self

    
METHOD jinit_BasicHighScoresFactory_2(l_abeClientInformation, l_softwareInformation) CLASS BasicHighScoresFactory
   ::HighScoresBase:jinit_HighScoresBase_0()
   ::initFields_BasicHighScoresFactory()
        Self:f_abeClientInformation := l_abeClientInformation
        Self:f_softwareInformation := l_softwareInformation
   RETURN Self

    
METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) CLASS BasicHighScoresFactory
        Self:f_logUtil:putF_3( e"Getting Remote/Local HighScores", Self, Self:f_FETCH )
        ::fetchHighScoresPreload_3( l_gameInfo, l_highScoresResultsListener, .T. )
    RETURN NIL

    
METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload) CLASS BasicHighScoresFactory
        SecondaryThreadPool_jcls():getInstance_0():runTask_1( BasicHighScoresFactory_BasicHigh_d72741dcec():jinit_BasicHighScoresFactory_Bas_34ec7b425c( l_gameInfo, l_preload, l_highScoresResultsListener, Self ) )
    RETURN NIL

    
METHOD createHighScoresHelper_0() CLASS BasicHighScoresFactory
        RETURN HighScoresHelper2():jinit_HighScoresHelper2_0()

    
METHOD loaded_1(l_index2) CLASS BasicHighScoresFactory_jstatics
        IF ( l_index2 >= 0 )
            RETURN .T.
        ENDIF
        RETURN .F.


CREATE CLASS BasicHighScoresFactory_BasicHigh_d72741dcec INHERIT ARunnable
   VAR f_gameInfo
   VAR f_preload INIT .F.
   VAR f_highScoresResultsListener
   VAR f_jouter
   MESSAGE initFields_BasicHighScoresFactor_6e8e7b10c0 METHOD jm1()
   MESSAGE jinit_BasicHighScoresFactory_Bas_34ec7b425c METHOD jm2(l_gameInfo, l_preload, l_highScoresResultsListener, l_jouter)
   METHOD run_0()
ENDCLASS

CREATE CLASS BasicHighScoresFactory_BasicHigh_d72741dcec_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicHighScoresFactory_BasicHigh_d72741dcec_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicHighScoresFactory_BasicHigh_d72741dcec_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicHighScoresFactory_BasicHigh_d72741dcec_jstatics
   RETURN Self

METHOD jm1() CLASS BasicHighScoresFactory_BasicHigh_d72741dcec
   BasicHighScoresFactory_BasicHigh_d72741dcec_jcls()
   RETURN Self

        
METHOD jm2(l_gameInfo, l_preload, l_highScoresResultsListener, l_jouter) CLASS BasicHighScoresFactory_BasicHigh_d72741dcec
            ::ARunnable:jinit_ARunnable_0(  )
            ::initFields_BasicHighScoresFactor_6e8e7b10c0()
            Self:f_gameInfo := l_gameInfo
            Self:f_preload := l_preload
            Self:f_highScoresResultsListener := l_highScoresResultsListener
            Self:f_jouter := l_jouter
   RETURN Self

        
METHOD run_0() CLASS BasicHighScoresFactory_BasicHigh_d72741dcec
   LOCAL l_logUtil, l_gameType, l_gameTypeFactory, l_gameInfo2, jvcN71421, l_e
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_logUtil:putF_3( ::f_jouter:f_commonStrings:f_START, Self, ::f_jouter:f_FETCH )
                ::f_jouter:f_highScoresArray[ 1 ] := RecordStoreHighScores_jcls():getInstance_6( ::f_jouter:f_abeClientInformation, ::f_gameInfo, ::f_jouter:f_TOP, ::f_jouter:f_PERSONAL_HIGH_SCORES, ::f_jouter:f_SCORES, ScoreComparator():jinit_ScoreComparator_1( .T. ) )
                l_gameType := ::f_gameInfo:getGameType_0()
                l_gameTypeFactory := GameTypeFactory_jcls():getInstance_0()
                l_gameInfo2 := ::f_gameInfo
                IF ( ( JR_Eq( l_gameType, l_gameTypeFactory:f_SINGLE_PLAYER ) ) .OR. ( JR_Eq( l_gameType, l_gameTypeFactory:f_BOT ) ) )
                    l_gameInfo2 := BasicHighScoresGameInfoFactory_jcls():getInstance_0():f_SINGLE_PLAYER_SERVER
                ELSEIF ( JR_Eq( l_gameType, l_gameTypeFactory:f_MULTI_PLAYER ) )
                    l_gameInfo2 := BasicHighScoresGameInfoFactory_jcls():getInstance_0():f_MULTI_PLAYER_SERVER
                ENDIF
                ::f_jouter:f_highScoresArray[ 2 ] := RemoteHighScores_jcls():getInstancePreload_7( ::f_jouter:f_abeClientInformation, ::f_jouter:f_softwareInformation, l_gameInfo2, ::f_jouter:f_WORLD_TOP_SCORES, ::f_jouter:f_SCORES, BooleanFactory_jcls():getInstance_0():f_FALSE, ::f_preload )
                l_logUtil:putF_3( ::f_jouter:f_commonStrings:f_END, Self, ::f_jouter:f_FETCH )
                LastFetchHighScoresFactory_jcls():getInstance_0():f_highScoresArray := ::f_jouter:f_highScoresArray
                ::f_highScoresResultsListener:setHighScoresArray_1( ::f_jouter:f_highScoresArray )
            RECOVER USING jvcN71421
                IF ValType( jvcN71421 ) != "C"
                    jvcN71421 := JR_Caught( jvcN71421 )
                    IF JR_InstanceOf( jvcN71421, "Exception" )
                    l_e := jvcN71421
                l_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, ::f_jouter:f_FETCH, l_e )
                    ELSE
                        Break( jvcN71421 )
                    ENDIF
                ENDIF
            END SEQUENCE
        RETURN NIL



