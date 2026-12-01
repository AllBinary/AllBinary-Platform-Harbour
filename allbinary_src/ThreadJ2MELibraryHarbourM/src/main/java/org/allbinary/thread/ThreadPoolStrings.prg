// Generated Code Do Not Modify
// package org.allbinary.thread
#include "hbclass.ch"

CREATE CLASS ThreadPoolStrings INHERIT JObject
   VAR f_ADD_TASK
   VAR f_START_TASK
   VAR f_COMPLETE_TASK
   METHOD initFields_ThreadPoolStrings()
   METHOD jinit_ThreadPoolStrings_0()
ENDCLASS

CREATE CLASS ThreadPoolStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ThreadPoolStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThreadPoolStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThreadPoolStrings_jstatics
    ::f_instance := ThreadPoolStrings():jinit_ThreadPoolStrings_0()
   RETURN Self

METHOD initFields_ThreadPoolStrings() CLASS ThreadPoolStrings
   ThreadPoolStrings_jcls()
    ::f_ADD_TASK := e"addTask"
    ::f_START_TASK := e"Started Task: "
    ::f_COMPLETE_TASK := e"Completed Task: "
   RETURN Self

METHOD jinit_ThreadPoolStrings_0() CLASS ThreadPoolStrings
   ::JObject:jinit_JObject_0()
   ::initFields_ThreadPoolStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS ThreadPoolStrings_jstatics
        RETURN ThreadPoolStrings_jcls():f_instance



