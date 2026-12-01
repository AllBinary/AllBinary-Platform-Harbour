// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS NullAudioFormat INHERIT JObject
   METHOD initFields_NullAudioFormat()
   METHOD jinit_NullAudioFormat_0()
ENDCLASS

CREATE CLASS NullAudioFormat_jstatics
   VAR f_NULL_AUDIO_FORMAT
   METHOD jclinit()
ENDCLASS

FUNCTION NullAudioFormat_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullAudioFormat_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullAudioFormat_jstatics
    ::f_NULL_AUDIO_FORMAT := AudioFormat():jinit_AudioFormat_7( AudioFormat_jcls():f_Encoding:f_PCM_UNSIGNED, JR_F32( 0.0 ), 0, 0, 0, JR_F32( 0.0 ), .F. )
   RETURN Self

METHOD initFields_NullAudioFormat() CLASS NullAudioFormat
   NullAudioFormat_jcls()
   RETURN Self

METHOD jinit_NullAudioFormat_0() CLASS NullAudioFormat
   ::JObject:jinit_JObject_0()
   ::initFields_NullAudioFormat()
   RETURN Self



