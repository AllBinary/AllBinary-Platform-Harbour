// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS MusicManagerFactory INHERIT JObject
   METHOD initFields_MusicManagerFactory()
   METHOD jinit_MusicManagerFactory_0()
ENDCLASS

CREATE CLASS MusicManagerFactory_jstatics
   METHOD jclinit()
   METHOD createMusicManager_1(l_soundList)
ENDCLASS

FUNCTION MusicManagerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MusicManagerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MusicManagerFactory_jstatics
   RETURN Self

METHOD initFields_MusicManagerFactory() CLASS MusicManagerFactory
   MusicManagerFactory_jcls()
   RETURN Self

METHOD jinit_MusicManagerFactory_0() CLASS MusicManagerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MusicManagerFactory()
   RETURN Self

    
METHOD createMusicManager_1(l_soundList) CLASS MusicManagerFactory_jstatics
        RETURN MusicManager():jinit_MusicManager_2( JR_ClassOf( "MusicService" ), l_soundList )



