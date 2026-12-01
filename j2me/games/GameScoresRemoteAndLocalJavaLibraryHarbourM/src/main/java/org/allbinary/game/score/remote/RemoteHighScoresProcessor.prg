// Generated Code Do Not Modify
// package org.allbinary.game.score.remote
#include "hbclass.ch"

CREATE CLASS RemoteHighScoresProcessor INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_noCrypt
   METHOD initFields_RemoteHighScoresProcessor()
   METHOD jifaces()
   METHOD jinit_RemoteHighScoresProcessor_0()
   METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_gameInfo)
ENDCLASS

CREATE CLASS RemoteHighScoresProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RemoteHighScoresProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RemoteHighScoresProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RemoteHighScoresProcessor_jstatics
   RETURN Self

METHOD initFields_RemoteHighScoresProcessor() CLASS RemoteHighScoresProcessor
   RemoteHighScoresProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_noCrypt := NoCrypt():jinit_NoCrypt_0()
   RETURN Self

METHOD jifaces() CLASS RemoteHighScoresProcessor
   RETURN " RemoteHighScoresProcessorInterface " + ::JObject:jifaces()

    
METHOD jinit_RemoteHighScoresProcessor_0() CLASS RemoteHighScoresProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_RemoteHighScoresProcessor()
   RETURN Self

    
METHOD process_3(l_remoteHighScores, l_abeClientInformation, l_gameInfo) CLASS RemoteHighScoresProcessor
   LOCAL l_gameInfoData, l_hashtable, l_displayInfoSingleton, l_resultHashtable
        Self:f_logUtil:putF_3( e"Begin Remote HighScores Retrieval", Self, Self:f_commonStrings:f_PROCESS )
        l_gameInfoData := GameInfoData_jcls():getInstance_0()
        l_hashtable := l_abeClientInformation:toHashtable_0()
        HashtableUtil_jcls():getInstance_0():putAll_2( l_gameInfo:toHashtable_0(), l_hashtable )
        l_hashtable:put_2( l_gameInfoData:f_SOFTWARE_INFORMATION, l_remoteHighScores:getSoftwareInformation_0():toString_0() )
        l_hashtable:put_2( l_remoteHighScores:f_ASCENDING_9, l_remoteHighScores:getAscending_0():toString_0() )
        l_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
        l_hashtable:put_2( l_displayInfoSingleton:f_ORIENTATION, BooleanFactory_jcls():getInstance_0():toStringb_1( l_displayInfoSingleton:isPortrait_0() ) )
        l_hashtable:put_2( RemoteHighScoresData_jcls():getInstance_0():f_GAME_CONFIGURATION, GameConfigurationCentral_jcls():getInstance_0():toString_0() )
        IF XmlRpcAbeClient_jcls():f_isOnline
            l_resultHashtable := XmlRpcRemoteHighScoresClient():jinit_XmlRpcRemoteHighScoresClient_3( l_abeClientInformation, e"highscoresservicessl.php", e"HighScoresService.process" ):get_2( l_hashtable, Self:f_noCrypt )
            l_remoteHighScores:update_1( l_resultHashtable )
        ENDIF
    RETURN NIL



