// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS MusicService INHERIT BaseMusicService
   METHOD initFields_MusicService()
   METHOD jinit_MusicService_0()
ENDCLASS

CREATE CLASS MusicService_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MusicService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MusicService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MusicService_jstatics
   RETURN Self

METHOD initFields_MusicService() CLASS MusicService
   MusicService_jcls()
   RETURN Self

METHOD jinit_MusicService_0() CLASS MusicService
   ::BaseMusicService:jinit_BaseMusicService_0()
   ::initFields_MusicService()
   RETURN Self



