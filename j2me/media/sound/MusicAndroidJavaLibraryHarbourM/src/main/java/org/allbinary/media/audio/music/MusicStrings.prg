// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS MusicStrings INHERIT JObject
   VAR f_SONG_EXTRA
   VAR f_LEFT_VOLUME
   VAR f_RIGHT_VOLUME
   METHOD initFields_MusicStrings()
   METHOD jinit_MusicStrings_0()
ENDCLASS

CREATE CLASS MusicStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MusicStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MusicStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MusicStrings_jstatics
    ::f_instance := MusicStrings():jinit_MusicStrings_0()
   RETURN Self

METHOD initFields_MusicStrings() CLASS MusicStrings
   MusicStrings_jcls()
    ::f_SONG_EXTRA := e"SONG"
    ::f_LEFT_VOLUME := e"LEFT_VOLUME"
    ::f_RIGHT_VOLUME := e"RIGHT_VOLUME"
   RETURN Self

METHOD jinit_MusicStrings_0() CLASS MusicStrings
   ::JObject:jinit_JObject_0()
   ::initFields_MusicStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS MusicStrings_jstatics
        RETURN MusicStrings_jcls():f_instance



