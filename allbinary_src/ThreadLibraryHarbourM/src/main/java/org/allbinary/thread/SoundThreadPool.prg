// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS SoundThreadPool INHERIT JObject
   METHOD initFields_SoundThreadPool()
   METHOD jinit_SoundThreadPool_0()
ENDCLASS

CREATE CLASS SoundThreadPool_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SoundThreadPool_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SoundThreadPool_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SoundThreadPool_jstatics
    ::f_instance := ThreadPool():jinit_ThreadPool_3( e"Sound", 1, ThreadPool_jcls():f_NORMAL_PRIORITY )
   RETURN Self

METHOD initFields_SoundThreadPool() CLASS SoundThreadPool
   SoundThreadPool_jcls()
   RETURN Self

METHOD jinit_SoundThreadPool_0() CLASS SoundThreadPool
   ::JObject:jinit_JObject_0()
   ::initFields_SoundThreadPool()
   RETURN Self

    
METHOD getInstance_0() CLASS SoundThreadPool_jstatics
        RETURN SoundThreadPool_jcls():f_instance



