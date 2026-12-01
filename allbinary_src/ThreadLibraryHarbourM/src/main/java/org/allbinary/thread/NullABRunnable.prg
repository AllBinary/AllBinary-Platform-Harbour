// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS NullABRunnable INHERIT ABRunnable
   METHOD initFields_NullABRunnable()
   METHOD jinit_NullABRunnable_0()
   METHOD isRunning_0()
ENDCLASS

CREATE CLASS NullABRunnable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullABRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullABRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullABRunnable_jstatics
    ::f_instance := NullABRunnable():jinit_NullABRunnable_0()
   RETURN Self

METHOD initFields_NullABRunnable() CLASS NullABRunnable
   NullABRunnable_jcls()
   RETURN Self

METHOD jinit_NullABRunnable_0() CLASS NullABRunnable
   ::ABRunnable:jinit_ABRunnable_0()
   ::initFields_NullABRunnable()
   RETURN Self

    
METHOD getInstance_0() CLASS NullABRunnable_jstatics
        RETURN NullABRunnable_jcls():f_instance

    
METHOD isRunning_0() CLASS NullABRunnable
        RETURN .F.



