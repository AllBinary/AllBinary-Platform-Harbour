// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresSubmissionProcessor INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_noCrypt
   MESSAGE initFields_RemoteHighScoresSubmi_34a6ad4c4c METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_RemoteHighScoresSubmissionProcessor_0 METHOD jm2()
   METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_highScore)
ENDCLASS

CREATE CLASS RemoteHighScoresSubmissionProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoteHighScoresSubmissionProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresSubmissionProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresSubmissionProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS RemoteHighScoresSubmissionProcessor
   RemoteHighScoresSubmissionProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_noCrypt := NoCrypt():jinit_NoCrypt_0()
   RETURN Self

METHOD jifaces() CLASS RemoteHighScoresSubmissionProcessor
   RETURN " RemoteHighScoresSubmissionProcessorInterface " + ::JObject:jifaces()

    
METHOD jm2() CLASS RemoteHighScoresSubmissionProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteHighScoresSubmi_34a6ad4c4c()
   RETURN Self

    
METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_highScore) CLASS RemoteHighScoresSubmissionProcessor
   LOCAL l_gameInfoData, l_hashtable, l_displayInfoSingleton, l_resultHashtable, jvcN71001, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( e"Begin Remote HighScores Submission", Self, Self:f_commonStrings:f_PROCESS )
            l_gameInfoData := GameInfoData_jcls():getInstance_0()
            l_hashtable := l_abeClientInformation:toHashtable_0()
            HashtableUtil_jcls():getInstance_0():putAll_2( l_highScore:getGameInfo_0():toHashtable_0(), l_hashtable )
            l_hashtable:put_2( RemoteHighScoresData_jcls():getInstance_0():f_CUSTOMER_USER_NAME, e"None" )
            l_hashtable:put_2( RemoteHighScoresData_jcls():getInstance_0():f_DISPLAY_NAME, l_highScore:getName_0() )
            l_hashtable:put_2( l_gameInfoData:f_SOFTWARE_INFORMATION, l_remoteHighScores:getSoftwareInformation_0():toString_0() )
            l_hashtable:put_2( l_remoteHighScores:f_ASCENDING_9, l_remoteHighScores:getAscending_0():toString_0() )
            l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
            l_hashtable:put_2( l_displayInfoSingleton:f_ORIENTATION, BooleanFactory_jcls():getInstance_0():toStringb_1( l_displayInfoSingleton:isPortrait_0() ) )
            l_hashtable:put_2( RemoteHighScoresData_jcls():getInstance_0():f_GAME_CONFIGURATION, GameConfigurationCentral_jcls():getInstance_0():toString_0() )
            l_hashtable:put_2( RemoteHighScoresData_jcls():getInstance_0():f_SCORE, Long_jcls():toString_1( l_highScore:getScore_0() ) )
            IF XmlRpcAbeClient_jcls():f_isOnline
                l_resultHashtable := XmlRpcRemoteHighScoresClient():jinit_XmlRpcRemoteHighScoresClient_3( l_abeClientInformation, e"highscoresubmissionservicessl.php", e"HighScoreSubmissionService.process" ):get_2( l_hashtable, Self:f_noCrypt )
                l_remoteHighScores:update_1( l_resultHashtable )
            ENDIF
        RECOVER USING jvcN71001
            IF ValType( jvcN71001 ) != "C"
                jvcN71001 := JR_Caught( jvcN71001 )
                IF JR_InstanceOf( jvcN71001, "Exception" )
                l_e := jvcN71001
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
                ELSE
                    Break( jvcN71001 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



