// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.screen
#include "hbclass.ch"

CREATE CLASS AboutCommandProcessor INHERIT JObject
   METHOD initFields_AboutCommandProcessor()
   METHOD jinit_AboutCommandProcessor_0()
   METHOD process_3(l_midletCommandListener, l_command, l_canvas)
ENDCLASS

CREATE CLASS AboutCommandProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AboutCommandProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AboutCommandProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AboutCommandProcessor_jstatics
    ::f_instance := AboutCommandProcessor():jinit_AboutCommandProcessor_0()
   RETURN Self

METHOD initFields_AboutCommandProcessor() CLASS AboutCommandProcessor
   AboutCommandProcessor_jcls()
   RETURN Self

METHOD jinit_AboutCommandProcessor_0() CLASS AboutCommandProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_AboutCommandProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS AboutCommandProcessor_jstatics
        RETURN AboutCommandProcessor_jcls():f_instance

    
METHOD process_3(l_midletCommandListener, l_command, l_canvas) CLASS AboutCommandProcessor
        l_midletCommandListener:commandAction_2( l_command, l_canvas )
    RETURN NIL



