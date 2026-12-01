// Generated Code Do Not Modify
// package org.allbinary.gui.dialog
#include "hbclass.ch"

CREATE CLASS ExitCloseListener INHERIT JObject
   METHOD initFields_ExitCloseListener()
   METHOD jifaces()
   METHOD jinit_ExitCloseListener_0()
   METHOD onClose_0()
ENDCLASS

CREATE CLASS ExitCloseListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ExitCloseListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ExitCloseListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ExitCloseListener_jstatics
   RETURN Self

METHOD initFields_ExitCloseListener() CLASS ExitCloseListener
   ExitCloseListener_jcls()
   RETURN Self

METHOD jifaces() CLASS ExitCloseListener
   RETURN " CloseJDialogListenerInterface " + ::JObject:jifaces()

    
METHOD jinit_ExitCloseListener_0() CLASS ExitCloseListener
   ::JObject:jinit_JObject_0()
   ::initFields_ExitCloseListener()
   RETURN Self

    
METHOD onClose_0() CLASS ExitCloseListener
        System_jcls():exit_1( JR_I32( - ( 1 ) ) )
    RETURN NIL



