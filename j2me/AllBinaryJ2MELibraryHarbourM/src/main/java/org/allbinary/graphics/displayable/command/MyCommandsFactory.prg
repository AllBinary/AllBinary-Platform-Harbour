// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.command
#include "hbclass.ch"

CREATE CLASS MyCommandsFactory INHERIT JObject
   VAR f_NO_COMMAND
   VAR f_GAUGE_CHANGE
   VAR f_SET_DISPLAYABLE
   VAR f_PAUSE_COMMAND
   VAR f_RESUME_COMMAND
   METHOD initFields_MyCommandsFactory()
   METHOD jinit_MyCommandsFactory_0()
ENDCLASS

CREATE CLASS MyCommandsFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MyCommandsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyCommandsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyCommandsFactory_jstatics
    ::f_instance := MyCommandsFactory():jinit_MyCommandsFactory_0()
   RETURN Self

METHOD initFields_MyCommandsFactory() CLASS MyCommandsFactory
   MyCommandsFactory_jcls()
    ::f_NO_COMMAND := Command():jinit_Command_4( StringUtil_jcls():getInstance_0():f_EMPTY_STRING, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, JR_I32( - ( 1 ) ), JR_I32( - ( 1 ) ) )
    ::f_GAUGE_CHANGE := Command():jinit_Command_4( e"GAUGE_CHANGE", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_ITEM, 1 )
    ::f_SET_DISPLAYABLE := Command():jinit_Command_4( e"Display", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 2 )
    ::f_PAUSE_COMMAND := Command():jinit_Command_4( e"Pause", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 0 )
    ::f_RESUME_COMMAND := Command():jinit_Command_4( e"Resume", StringUtil_jcls():getInstance_0():f_EMPTY_STRING, Command_jcls():f_SCREEN, 0 )
   RETURN Self

    
METHOD getInstance_0() CLASS MyCommandsFactory_jstatics
        RETURN MyCommandsFactory_jcls():f_instance

    
METHOD jinit_MyCommandsFactory_0() CLASS MyCommandsFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MyCommandsFactory()
   RETURN Self



