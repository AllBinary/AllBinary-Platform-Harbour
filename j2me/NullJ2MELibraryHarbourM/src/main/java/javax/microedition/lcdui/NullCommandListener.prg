// Generated Code Do Not Modify
// package javax.microedition.lcdui
#include "hbclass.ch"

CREATE CLASS NullCommandListener INHERIT JObject
   METHOD initFields_NullCommandListener()
   METHOD jifaces()
   METHOD jinit_NullCommandListener_0()
   METHOD commandAction_2(l_c, l_d)
ENDCLASS

CREATE CLASS NullCommandListener_jstatics
   VAR f_NULL_COMMAND_LISTENER
   METHOD jclinit()
ENDCLASS

FUNCTION NullCommandListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullCommandListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullCommandListener_jstatics
    ::f_NULL_COMMAND_LISTENER := NullCommandListener():jinit_NullCommandListener_0()
   RETURN Self

METHOD initFields_NullCommandListener() CLASS NullCommandListener
   NullCommandListener_jcls()
   RETURN Self

METHOD jifaces() CLASS NullCommandListener
   RETURN " CommandListener " + ::JObject:jifaces()

METHOD jinit_NullCommandListener_0() CLASS NullCommandListener
   ::JObject:jinit_JObject_0()
   ::initFields_NullCommandListener()
   RETURN Self

    
METHOD commandAction_2(l_c, l_d) CLASS NullCommandListener
    RETURN NIL



