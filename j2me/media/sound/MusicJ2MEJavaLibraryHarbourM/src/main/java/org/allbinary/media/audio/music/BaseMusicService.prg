// Generated Code Do Not Modify
// package org.allbinary.media.audio.music
#include "hbclass.ch"

CREATE CLASS BaseMusicService INHERIT JObject
   METHOD initFields_BaseMusicService()
   METHOD jinit_BaseMusicService_0()
ENDCLASS

CREATE CLASS BaseMusicService_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseMusicService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseMusicService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseMusicService_jstatics
   RETURN Self

METHOD initFields_BaseMusicService() CLASS BaseMusicService
   BaseMusicService_jcls()
   RETURN Self

METHOD jinit_BaseMusicService_0() CLASS BaseMusicService
   ::JObject:jinit_JObject_0()
   ::initFields_BaseMusicService()
   RETURN Self



