// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS NullRunnable INHERIT ARunnable
   METHOD initFields_NullRunnable()
   METHOD jinit_NullRunnable_0()
ENDCLASS

CREATE CLASS NullRunnable_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NullRunnable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullRunnable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullRunnable_jstatics
    ::f_instance := NullRunnable():jinit_NullRunnable_0()
   RETURN Self

METHOD initFields_NullRunnable() CLASS NullRunnable
   NullRunnable_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS NullRunnable_jstatics
        RETURN NullRunnable_jcls():f_instance

    
METHOD jinit_NullRunnable_0() CLASS NullRunnable
   ::ARunnable:jinit_ARunnable_0()
   ::initFields_NullRunnable()
   RETURN Self



