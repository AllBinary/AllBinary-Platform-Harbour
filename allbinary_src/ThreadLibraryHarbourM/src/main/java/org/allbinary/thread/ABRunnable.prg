// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ABRunnable INHERIT JObject
   VAR f_running INIT .F.
   METHOD initFields_ABRunnable()
   METHOD jifaces()
   METHOD jinit_ABRunnable_0()
   METHOD setThread_1(l_thread)
   METHOD isRunning_0()
   METHOD setRunning_1(l_running)
   METHOD run_0()
   METHOD getType_0()
ENDCLASS

CREATE CLASS ABRunnable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ABRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ABRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ABRunnable_jstatics
   RETURN Self

METHOD initFields_ABRunnable() CLASS ABRunnable
   ABRunnable_jcls()
    ::f_running := .F.
   RETURN Self

METHOD jifaces() CLASS ABRunnable
   RETURN " RunnableInterface " + ::JObject:jifaces()

METHOD jinit_ABRunnable_0() CLASS ABRunnable
   ::JObject:jinit_JObject_0()
   ::initFields_ABRunnable()
   RETURN Self

    
METHOD setThread_1(l_thread) CLASS ABRunnable
    RETURN NIL

    
METHOD isRunning_0() CLASS ABRunnable
        RETURN Self:f_running

    
METHOD setRunning_1(l_running) CLASS ABRunnable
        Self:f_running := l_running
    RETURN NIL

    
METHOD run_0() CLASS ABRunnable
    RETURN NIL

    
METHOD getType_0() CLASS ABRunnable
        RETURN JR_I32( - ( 1 ) )



