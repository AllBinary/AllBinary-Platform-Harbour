// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS AndroidMediaPlayerWrapperListener INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_androidMediaPlayerWrapper
   VAR f_mOnBufferingUpdateListener
   VAR f_mOnPreparedListener
   VAR f_mOnErrorListener
   VAR f_mOnCompletionListener
   MESSAGE initFields_AndroidMediaPlayerWrapperListener METHOD jm1()
   MESSAGE jinit_AndroidMediaPlayerWrapperListener_1 METHOD jm2(l_androidMediaPlayerWrapper)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListener_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListener
   AndroidMediaPlayerWrapperListener_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_androidMediaPlayerWrapper := AndroidMediaPlayerWrapper_jcls():f_NULL_ANDROID_MEDIA_PLAYER_WRAPPER
    ::f_mOnBufferingUpdateListener := AndroidMediaPlayerWrapperListene_c28b3de0f7():jinit_AndroidMediaPlayerWrapperL_6ca5e02ce4( Self )
    ::f_mOnPreparedListener := AndroidMediaPlayerWrapperListene_65719926f9():jinit_AndroidMediaPlayerWrapperL_d1cd1b2ad0( Self )
    ::f_mOnErrorListener := AndroidMediaPlayerWrapperListene_a4131724f4():jinit_AndroidMediaPlayerWrapperL_9df2609361( Self )
    ::f_mOnCompletionListener := AndroidMediaPlayerWrapperListene_a4cd3b4d98():jinit_AndroidMediaPlayerWrapperL_863c23206f( Self )
   RETURN Self

    
METHOD jm2(l_androidMediaPlayerWrapper) CLASS AndroidMediaPlayerWrapperListener
   LOCAL l_mediaPlayer, jvcN71551, l_e
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidMediaPlayerWrapperListener()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
            Self:f_androidMediaPlayerWrapper := l_androidMediaPlayerWrapper
            l_mediaPlayer := l_androidMediaPlayerWrapper:getMediaPlayer_0()
            l_mediaPlayer:setOnCompletionListener_1( Self:f_mOnCompletionListener )
            l_mediaPlayer:setOnBufferingUpdateListener_1( Self:f_mOnBufferingUpdateListener )
            l_mediaPlayer:setOnPreparedListener_1( Self:f_mOnPreparedListener )
            l_mediaPlayer:setOnErrorListener_1( Self:f_mOnErrorListener )
        RECOVER USING jvcN71551
            IF ValType( jvcN71551 ) != "C"
                jvcN71551 := JR_Caught( jvcN71551 )
                IF JR_InstanceOf( jvcN71551, "Exception" )
                l_e := jvcN71551
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_CONSTRUCTOR, l_e )
                ELSE
                    Break( jvcN71551 )
                ENDIF
            ENDIF
        END SEQUENCE
   RETURN Self


CREATE CLASS AndroidMediaPlayerWrapperListene_56aa8821ee INHERIT JObject
   MESSAGE initFields_AndroidMediaPlayerWra_02dcead99a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_5886373c84 METHOD jm2()
   METHOD onBufferingUpdate_2(l_mediaPlayer, l_i)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_56aa8821ee_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_56aa8821ee_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_56aa8821ee_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_56aa8821ee_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_56aa8821ee
   AndroidMediaPlayerWrapperListene_56aa8821ee_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidMediaPlayerWrapperListene_56aa8821ee
   RETURN " MediaPlayer_OnBufferingUpdateListener " + ::JObject:jifaces()

METHOD jm2() CLASS AndroidMediaPlayerWrapperListene_56aa8821ee
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidMediaPlayerWra_02dcead99a()
   RETURN Self

        
METHOD onBufferingUpdate_2(l_mediaPlayer, l_i) CLASS AndroidMediaPlayerWrapperListene_56aa8821ee
        RETURN NIL


CREATE CLASS AndroidMediaPlayerWrapperListene_059e83fde2 INHERIT JObject
   MESSAGE initFields_AndroidMediaPlayerWra_2081ad4fb6 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_15bc35fe4e METHOD jm2()
   METHOD onPrepared_1(l_mp)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_059e83fde2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_059e83fde2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_059e83fde2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_059e83fde2_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_059e83fde2
   AndroidMediaPlayerWrapperListene_059e83fde2_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidMediaPlayerWrapperListene_059e83fde2
   RETURN " MediaPlayer_OnPreparedListener " + ::JObject:jifaces()

METHOD jm2() CLASS AndroidMediaPlayerWrapperListene_059e83fde2
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidMediaPlayerWra_2081ad4fb6()
   RETURN Self

        
METHOD onPrepared_1(l_mp) CLASS AndroidMediaPlayerWrapperListene_059e83fde2
        RETURN NIL


CREATE CLASS AndroidMediaPlayerWrapperListene_3c22f8deab INHERIT JObject
   MESSAGE initFields_AndroidMediaPlayerWra_7c18c0fd57 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_bd96d78841 METHOD jm2()
   METHOD onError_3(l_mp, l_what, l_extra)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_3c22f8deab_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_3c22f8deab_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_3c22f8deab_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_3c22f8deab_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_3c22f8deab
   AndroidMediaPlayerWrapperListene_3c22f8deab_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidMediaPlayerWrapperListene_3c22f8deab
   RETURN " MediaPlayer_OnErrorListener " + ::JObject:jifaces()

METHOD jm2() CLASS AndroidMediaPlayerWrapperListene_3c22f8deab
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidMediaPlayerWra_7c18c0fd57()
   RETURN Self

        
METHOD onError_3(l_mp, l_what, l_extra) CLASS AndroidMediaPlayerWrapperListene_3c22f8deab
            RETURN .F.


CREATE CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41 INHERIT JObject
   MESSAGE initFields_AndroidMediaPlayerWra_dc28e83b15 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_8acfd7102d METHOD jm2()
   METHOD onCompletion_1(l_mp)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_ed6acc0e41_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_ed6acc0e41_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41
   AndroidMediaPlayerWrapperListene_ed6acc0e41_jcls()
   RETURN Self

METHOD jifaces() CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41
   RETURN " MediaPlayer_OnCompletionListener " + ::JObject:jifaces()

METHOD jm2() CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidMediaPlayerWra_dc28e83b15()
   RETURN Self

        
METHOD onCompletion_1(l_mp) CLASS AndroidMediaPlayerWrapperListene_ed6acc0e41
        RETURN NIL


CREATE CLASS AndroidMediaPlayerWrapperListene_c28b3de0f7 INHERIT AndroidMediaPlayerWrapperListene_56aa8821ee
   VAR f_ON_BUFFERING_UPDATE
   VAR f_androidMediaPlayerWrapperListener
   MESSAGE initFields_AndroidMediaPlayerWra_1d08f96fcb METHOD jm1()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_6ca5e02ce4 METHOD jm2(l_androidMediaPlayerWrapperListener)
   METHOD onBufferingUpdate_2(l_mediaPlayer, l_i)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_c28b3de0f7_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_c28b3de0f7_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_c28b3de0f7_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_c28b3de0f7_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_c28b3de0f7
   AndroidMediaPlayerWrapperListene_c28b3de0f7_jcls()
        ::f_ON_BUFFERING_UPDATE := e"onBufferingUpdate()"
   RETURN Self

        
METHOD jm2(l_androidMediaPlayerWrapperListener) CLASS AndroidMediaPlayerWrapperListene_c28b3de0f7
   ::AndroidMediaPlayerWrapperListene_56aa8821ee:jinit_AndroidMediaPlayerWrapperL_5886373c84()
   ::initFields_AndroidMediaPlayerWra_1d08f96fcb()
            Self:f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
   RETURN Self

        
METHOD onBufferingUpdate_2(l_mediaPlayer, l_i) CLASS AndroidMediaPlayerWrapperListene_c28b3de0f7
   LOCAL l_logUtil
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Update buffer: " ):appendint_1( l_i ):append_1( e"%" ):toString_0(), Self, Self:f_ON_BUFFERING_UPDATE )
            Self:f_androidMediaPlayerWrapperListener:f_androidMediaPlayerWrapper:update_1( PlayerListener_jcls():f_DEVICE_UNAVAILABLE )
        RETURN NIL


CREATE CLASS AndroidMediaPlayerWrapperListene_65719926f9 INHERIT AndroidMediaPlayerWrapperListene_059e83fde2
   VAR f_ON_PREPARE
   VAR f_androidMediaPlayerWrapperListener
   MESSAGE initFields_AndroidMediaPlayerWra_11a3fbdea5 METHOD jm1()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_d1cd1b2ad0 METHOD jm2(l_androidMediaPlayerWrapperListener)
   METHOD onPrepared_1(l_mp)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_65719926f9_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_65719926f9_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_65719926f9_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_65719926f9_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_65719926f9
   AndroidMediaPlayerWrapperListene_65719926f9_jcls()
        ::f_ON_PREPARE := e"onPrepare()"
   RETURN Self

        
METHOD jm2(l_androidMediaPlayerWrapperListener) CLASS AndroidMediaPlayerWrapperListene_65719926f9
   ::AndroidMediaPlayerWrapperListene_059e83fde2:jinit_AndroidMediaPlayerWrapperL_15bc35fe4e()
   ::initFields_AndroidMediaPlayerWra_11a3fbdea5()
            Self:f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
   RETURN Self

        
METHOD onPrepared_1(l_mp) CLASS AndroidMediaPlayerWrapperListene_65719926f9
   LOCAL l_logUtil, l_commonStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:putF_3( l_commonStrings:f_START, Self, Self:f_ON_PREPARE )
            Self:f_androidMediaPlayerWrapperListener:f_androidMediaPlayerWrapper:update_1( PlayerListener_jcls():f_DEVICE_AVAILABLE )
        RETURN NIL


CREATE CLASS AndroidMediaPlayerWrapperListene_a4131724f4 INHERIT AndroidMediaPlayerWrapperListene_3c22f8deab
   VAR f_ON_ERROR
   VAR f_androidMediaPlayerWrapperListener
   MESSAGE initFields_AndroidMediaPlayerWra_dbbadb6cc8 METHOD jm1()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_9df2609361 METHOD jm2(l_androidMediaPlayerWrapperListener)
   METHOD onError_3(l_mp, l_what, l_extra)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_a4131724f4_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_a4131724f4_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_a4131724f4_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_a4131724f4_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_a4131724f4
   AndroidMediaPlayerWrapperListene_a4131724f4_jcls()
        ::f_ON_ERROR := e"onError()"
   RETURN Self

        
METHOD jm2(l_androidMediaPlayerWrapperListener) CLASS AndroidMediaPlayerWrapperListene_a4131724f4
   ::AndroidMediaPlayerWrapperListene_3c22f8deab:jinit_AndroidMediaPlayerWrapperL_bd96d78841()
   ::initFields_AndroidMediaPlayerWra_dbbadb6cc8()
            Self:f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
   RETURN Self

        
METHOD onError_3(l_mp, l_what, l_extra) CLASS AndroidMediaPlayerWrapperListene_a4131724f4
   LOCAL l_logUtil
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( CommonLabels_jcls():getInstance_0():f_START_LABEL ):append_1( e"What: " ):appendint_1( l_what ):append_1( e" Extra: " ):appendint_1( l_extra ):toString_0(), Self, Self:f_ON_ERROR )
            Self:f_androidMediaPlayerWrapperListener:f_androidMediaPlayerWrapper:update_1( PlayerListener_jcls():f_ERROR )
            RETURN .T.


CREATE CLASS AndroidMediaPlayerWrapperListene_a4cd3b4d98 INHERIT AndroidMediaPlayerWrapperListene_ed6acc0e41
   VAR f_ON_COMPLETE
   VAR f_androidMediaPlayerWrapperListener
   MESSAGE initFields_AndroidMediaPlayerWra_0df1ceca44 METHOD jm1()
   MESSAGE jinit_AndroidMediaPlayerWrapperL_863c23206f METHOD jm2(l_androidMediaPlayerWrapperListener)
   METHOD onCompletion_1(l_mp)
ENDCLASS

CREATE CLASS AndroidMediaPlayerWrapperListene_a4cd3b4d98_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidMediaPlayerWrapperListene_a4cd3b4d98_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidMediaPlayerWrapperListene_a4cd3b4d98_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidMediaPlayerWrapperListene_a4cd3b4d98_jstatics
   RETURN Self

METHOD jm1() CLASS AndroidMediaPlayerWrapperListene_a4cd3b4d98
   AndroidMediaPlayerWrapperListene_a4cd3b4d98_jcls()
        ::f_ON_COMPLETE := e"onComplete()"
   RETURN Self

        
METHOD jm2(l_androidMediaPlayerWrapperListener) CLASS AndroidMediaPlayerWrapperListene_a4cd3b4d98
   ::AndroidMediaPlayerWrapperListene_ed6acc0e41:jinit_AndroidMediaPlayerWrapperL_8acfd7102d()
   ::initFields_AndroidMediaPlayerWra_0df1ceca44()
            Self:f_androidMediaPlayerWrapperListener := l_androidMediaPlayerWrapperListener
   RETURN Self

        
METHOD onCompletion_1(l_mp) CLASS AndroidMediaPlayerWrapperListene_a4cd3b4d98
   LOCAL l_logUtil, l_commonStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            l_logUtil:putF_3( l_commonStrings:f_START, Self, Self:f_ON_COMPLETE )
            Self:f_androidMediaPlayerWrapperListener:f_androidMediaPlayerWrapper:update_1( PlayerListener_jcls():f_END_OF_MEDIA )
        RETURN NIL



