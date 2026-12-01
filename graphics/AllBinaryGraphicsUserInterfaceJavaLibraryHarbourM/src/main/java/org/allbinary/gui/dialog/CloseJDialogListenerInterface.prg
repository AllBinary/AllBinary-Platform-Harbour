// Generated Code Do Not Modify
// package org.allbinary.gui.dialog
#include "hbclass.ch"

CREATE CLASS CloseJDialogListenerInterface INHERIT JObject
   MESSAGE jinit_CloseJDialogListenerInterface_0 METHOD jm1()
   METHOD onClose_0()
ENDCLASS

CREATE CLASS CloseJDialogListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CloseJDialogListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CloseJDialogListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CloseJDialogListenerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CloseJDialogListenerInterface
   RETURN Self

    
METHOD onClose_0() CLASS CloseJDialogListenerInterface
   Break( JR_AbstractMethod( "onClose" ) )
   RETURN NIL



