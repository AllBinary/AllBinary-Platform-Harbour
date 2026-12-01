// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS MediaPlayerUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_MediaPlayerUtil()
   METHOD jinit_MediaPlayerUtil_0()
   METHOD waitForMediaPlayer_1(l_mediaPlayer)
ENDCLASS

CREATE CLASS MediaPlayerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MediaPlayerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaPlayerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaPlayerUtil_jstatics
    ::f_instance := MediaPlayerUtil():jinit_MediaPlayerUtil_0()
   RETURN Self

METHOD initFields_MediaPlayerUtil() CLASS MediaPlayerUtil
   MediaPlayerUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_MediaPlayerUtil_0() CLASS MediaPlayerUtil
   ::JObject:jinit_JObject_0()
   ::initFields_MediaPlayerUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS MediaPlayerUtil_jstatics
        RETURN MediaPlayerUtil_jcls():f_instance

    
METHOD waitForMediaPlayer_1(l_mediaPlayer) CLASS MediaPlayerUtil
   LOCAL l_MESSAGE, l_METHOD_NAME, l_index
        l_MESSAGE := e"Not Stopped Waiting"
        l_METHOD_NAME := e"wait"
        l_index := 0
        DO WHILE ( l_mediaPlayer:isPlaying_0() .AND. ( l_index < 50 ) )
            Self:f_logUtil:putF_3( l_MESSAGE, Self, l_METHOD_NAME )
            JThread_jcls():sleep_1( 100 )
            l_index++
        ENDDO
    RETURN NIL



