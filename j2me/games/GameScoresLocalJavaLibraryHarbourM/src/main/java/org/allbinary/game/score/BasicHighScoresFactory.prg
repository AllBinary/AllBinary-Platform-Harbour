// Generated Code Do Not Modify
// package org.allbinary.game.score
#include "hbclass.ch"

CREATE CLASS BasicHighScoresFactory INHERIT HighScoresBase
   VAR f_logUtil
   VAR f_abeClientInformation
   VAR f_highScoresArray
   VAR f_TOP
   VAR f_SCORES
   VAR f_PERSONAL_HIGH_SCORES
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
    ::f_highScoresArray := JR_NewArray( 1, NIL )
    ::f_TOP := e"Top"
    ::f_SCORES := e"Scores"
    ::f_PERSONAL_HIGH_SCORES := e"Personal Top Scores"
    ::f_FETCH := e"fetchHighScores"
   RETURN Self

    
METHOD jinit_BasicHighScoresFactory_2(l_abeClientInformation, l_softwareInformation) CLASS BasicHighScoresFactory
   ::HighScoresBase:jinit_HighScoresBase_0()
   ::initFields_BasicHighScoresFactory()
        Self:f_abeClientInformation := l_abeClientInformation
   RETURN Self

    
METHOD fetchHighScores_2(l_gameInfo, l_highScoresResultsListener) CLASS BasicHighScoresFactory
        Self:f_logUtil:putF_3( e"Getting Local HighScores", Self, Self:f_FETCH )
        ::fetchHighScoresPreload_3( l_gameInfo, l_highScoresResultsListener, .T. )
    RETURN NIL

    
METHOD fetchHighScoresPreload_3(l_gameInfo, l_highScoresResultsListener, l_preload) CLASS BasicHighScoresFactory
   LOCAL jvcN69724, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_highScoresArray[ 1 ] := RecordStoreHighScores_jcls():getInstance_6( Self:f_abeClientInformation, l_gameInfo, Self:f_TOP, Self:f_PERSONAL_HIGH_SCORES, Self:f_SCORES, ScoreComparator():jinit_ScoreComparator_1( .T. ) )
            l_highScoresResultsListener:setHighScoresArray_1( Self:f_highScoresArray )
        RECOVER USING jvcN69724
            IF ValType( jvcN69724 ) != "C"
                jvcN69724 := JR_Caught( jvcN69724 )
                IF JR_InstanceOf( jvcN69724, "Exception" )
                l_e := jvcN69724
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_FETCH, l_e )
                ELSE
                    Break( jvcN69724 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD createHighScoresHelper_0() CLASS BasicHighScoresFactory
        RETURN HighScoresHelper2():jinit_HighScoresHelper2_0()

    
METHOD loaded_1(l_index2) CLASS BasicHighScoresFactory_jstatics
        IF ( l_index2 >= 0 )
            RETURN .T.
        ENDIF
        RETURN .F.



