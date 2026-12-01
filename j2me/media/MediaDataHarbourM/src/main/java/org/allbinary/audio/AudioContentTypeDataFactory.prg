// Generated Code Do Not Modify
// package org.allbinary.audio
#include "hbclass.ch"

CREATE CLASS AudioContentTypeDataFactory INHERIT JObject
   VAR f_MIME_AUDIO_TONE
   VAR f_MIME_AUDIO_AMR
   VAR f_MIME_AUDIO_AMR_WB
   VAR f_MIME_AUDIO_WAV
   VAR f_MIME_AUDIO_MIDI
   VAR f_MIME_AUDIO_SP_MIDI
   MESSAGE initFields_AudioContentTypeDataFactory METHOD jm1()
   METHOD jinit_AudioContentTypeDataFactory_0()
ENDCLASS

CREATE CLASS AudioContentTypeDataFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AudioContentTypeDataFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AudioContentTypeDataFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AudioContentTypeDataFactory_jstatics
    ::f_instance := AudioContentTypeDataFactory():jinit_AudioContentTypeDataFactory_0()
   RETURN Self

METHOD jm1() CLASS AudioContentTypeDataFactory
   AudioContentTypeDataFactory_jcls()
    ::f_MIME_AUDIO_TONE := AudioContentTypeData():jinit_AudioContentTypeData_1( e"audio/x-tone-seq" )
    ::f_MIME_AUDIO_AMR := AudioContentTypeData():jinit_AudioContentTypeData_1( e"audio/amr" )
    ::f_MIME_AUDIO_AMR_WB := AudioContentTypeData():jinit_AudioContentTypeData_1( e"audio/amr-wb" )
    ::f_MIME_AUDIO_WAV := AudioContentTypeData():jinit_AudioContentTypeData_1( e"audio/x-wav" )
    ::f_MIME_AUDIO_MIDI := AudioContentTypeData():jinit_AudioContentTypeData_1( e"audio/midi" )
    ::f_MIME_AUDIO_SP_MIDI := AudioContentTypeData():jinit_AudioContentTypeData_1( e"audio/sp-midi" )
   RETURN Self

    
METHOD getInstance_0() CLASS AudioContentTypeDataFactory_jstatics
        RETURN AudioContentTypeDataFactory_jcls():f_instance

    
METHOD jinit_AudioContentTypeDataFactory_0() CLASS AudioContentTypeDataFactory
   ::JObject:jinit_JObject_0()
   ::initFields_AudioContentTypeDataFactory()
   RETURN Self



