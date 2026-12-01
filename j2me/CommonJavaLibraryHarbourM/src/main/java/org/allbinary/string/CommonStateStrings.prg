// Generated Code Do Not Modify
// package org.allbinary.string
#include "hbclass.ch"

CREATE CLASS CommonStateStrings INHERIT JObject
   VAR f_CONTEXT
   VAR f_FINISH
   VAR f_CREATE
   VAR f_START
   VAR f_RESTART
   VAR f_RESUME
   VAR f_PAUSE
   VAR f_STOP
   VAR f_DESTROY
   VAR f_BIND
   VAR f_ON_SAVE_INSTANCE_STATE
   VAR f_ON_START_COMMAND
   METHOD initFields_CommonStateStrings()
   METHOD jinit_CommonStateStrings_0()
ENDCLASS

CREATE CLASS CommonStateStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonStateStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonStateStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonStateStrings_jstatics
    ::f_instance := CommonStateStrings():jinit_CommonStateStrings_0()
   RETURN Self

METHOD initFields_CommonStateStrings() CLASS CommonStateStrings
   CommonStateStrings_jcls()
    ::f_CONTEXT := e"Context: "
    ::f_FINISH := e"finish"
    ::f_CREATE := e"onCreate"
    ::f_START := e"onStart"
    ::f_RESTART := e"onRestart"
    ::f_RESUME := e"onResume"
    ::f_PAUSE := e"onPause"
    ::f_STOP := e"onStop"
    ::f_DESTROY := e"onDestroy"
    ::f_BIND := e"onBind"
    ::f_ON_SAVE_INSTANCE_STATE := e"onSaveInstanceState"
    ::f_ON_START_COMMAND := e"onStartCommand"
   RETURN Self

METHOD jinit_CommonStateStrings_0() CLASS CommonStateStrings
   ::JObject:jinit_JObject_0()
   ::initFields_CommonStateStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonStateStrings_jstatics
        RETURN CommonStateStrings_jcls():f_instance



