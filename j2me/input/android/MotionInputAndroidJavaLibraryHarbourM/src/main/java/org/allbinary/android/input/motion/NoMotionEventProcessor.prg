// Generated Code Do Not Modify
// package org.allbinary.android.input.motion
#include "hbclass.ch"

CREATE CLASS NoMotionEventProcessor INHERIT MotionEventProcessor
   METHOD initFields_NoMotionEventProcessor()
   METHOD jinit_NoMotionEventProcessor_0()
ENDCLASS

CREATE CLASS NoMotionEventProcessor_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NoMotionEventProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoMotionEventProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoMotionEventProcessor_jstatics
    ::f_SINGLETON := MotionEventProcessor():jinit_MotionEventProcessor_0()
   RETURN Self

METHOD initFields_NoMotionEventProcessor() CLASS NoMotionEventProcessor
   NoMotionEventProcessor_jcls()
   RETURN Self

METHOD jinit_NoMotionEventProcessor_0() CLASS NoMotionEventProcessor
   ::MotionEventProcessor:jinit_MotionEventProcessor_0()
   ::initFields_NoMotionEventProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS NoMotionEventProcessor_jstatics
        RETURN NoMotionEventProcessor_jcls():f_SINGLETON



