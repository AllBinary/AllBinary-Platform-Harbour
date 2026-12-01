// Generated Code Do Not Modify
// package org.allbinary.media.audio
#include "hbclass.ch"

CREATE CLASS SoundStrings INHERIT JObject
   VAR f_STOP_ALL
   VAR f_CLOSE_ALL
   VAR f_SOUND
   VAR f_INIT_SOUND
   VAR f_STOPPING_SOUND
   VAR f_CLOSING_SOUND
   METHOD initFields_SoundStrings()
   METHOD jinit_SoundStrings_0()
ENDCLASS

CREATE CLASS SoundStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SoundStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SoundStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SoundStrings_jstatics
    ::f_instance := SoundStrings():jinit_SoundStrings_0()
   RETURN Self

METHOD initFields_SoundStrings() CLASS SoundStrings
   SoundStrings_jcls()
    ::f_STOP_ALL := e"stopAll"
    ::f_CLOSE_ALL := e"closeAll"
    ::f_SOUND := e" Sound: "
    ::f_INIT_SOUND := e"Initializing Sound: "
    ::f_STOPPING_SOUND := e"Stopping Sound: "
    ::f_CLOSING_SOUND := e"Closing Sound: "
   RETURN Self

METHOD jinit_SoundStrings_0() CLASS SoundStrings
   ::JObject:jinit_JObject_0()
   ::initFields_SoundStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS SoundStrings_jstatics
        RETURN SoundStrings_jcls():f_instance



