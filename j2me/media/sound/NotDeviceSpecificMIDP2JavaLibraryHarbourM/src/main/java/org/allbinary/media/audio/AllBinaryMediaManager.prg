// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AllBinaryMediaManager INHERIT JObject
   METHOD initFields_AllBinaryMediaManager()
   METHOD jinit_AllBinaryMediaManager_0()
ENDCLASS

CREATE CLASS AllBinaryMediaManager_jstatics
   VAR f_THIS INIT e"AllBinaryMediaManagerNoMIPD2"
   METHOD jclinit()
   METHOD isMuted_0()
   METHOD setMuted_1(l_aMuted)
   METHOD update_0()
   METHOD init_1(l_soundsFactoryInterface)
   METHOD shutdown_1(l_soundsFactoryInterface)
   METHOD createPlayer_1(l_resource)
   METHOD playTone_3(l_frequency, l_time, l_volume)
ENDCLASS

FUNCTION AllBinaryMediaManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryMediaManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryMediaManager_jstatics
   RETURN Self

METHOD initFields_AllBinaryMediaManager() CLASS AllBinaryMediaManager
   AllBinaryMediaManager_jcls()
   RETURN Self

    
METHOD jinit_AllBinaryMediaManager_0() CLASS AllBinaryMediaManager
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryMediaManager()
   RETURN Self

    
METHOD isMuted_0() CLASS AllBinaryMediaManager_jstatics
        RETURN .F.

    
METHOD setMuted_1(l_aMuted) CLASS AllBinaryMediaManager_jstatics
    RETURN NIL

    
METHOD update_0() CLASS AllBinaryMediaManager_jstatics
        RETURN .T.

    
METHOD init_1(l_soundsFactoryInterface) CLASS AllBinaryMediaManager_jstatics
   LOCAL l_logUtil, l_commonString
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonString := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( l_commonString:f_START, AllBinaryMediaManager_jcls():f_THIS, l_commonString:f_INIT )
        ProgressCanvasFactory_jcls():getInstance_0():addNormalPortion_2( 50, e"Media Manager" )
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):init_0()
    RETURN NIL

    
METHOD shutdown_1(l_soundsFactoryInterface) CLASS AllBinaryMediaManager_jstatics
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):stopAll_0()
        Sounds():jinit_Sounds_1( l_soundsFactoryInterface ):closeAll_0()
        TsUtil_jcls():getInstance_0():gc_0()
    RETURN NIL

    
METHOD createPlayer_1(l_resource) CLASS AllBinaryMediaManager_jstatics
   LOCAL l_inputStream
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_SOUND )
            IF ( TsUtil_jcls():getInstance_0():compareTo_2( l_resource, Manager_jcls():f_TONE_DEVICE_LOCATOR ) == 0 )
                RETURN Manager_jcls():createPlayer_1( l_resource )
            ELSE
                l_inputStream := ResourceUtil_jcls():getInstance_0():getResourceAsStream_1( l_resource )
                RETURN MIDPUtil_jcls():getInstance_0():createPlayerFromInputStream_2( l_inputStream, AudioContentTypeDataFactory_jcls():getInstance_0():f_MIME_AUDIO_WAV:getName_0() )
            ENDIF
        ELSE
            RETURN NoPlayer_jcls():f_NO_PLAYER
        ENDIF
    RETURN NIL

    
METHOD playTone_3(l_frequency, l_time, l_volume) CLASS AllBinaryMediaManager_jstatics
        IF Features_jcls():getInstance_0():isFeature_1( GameFeatureFactory_jcls():getInstance_0():f_SOUND )
            Manager_jcls():playTone_3( l_frequency, l_time, l_volume )
        ENDIF
    RETURN NIL



