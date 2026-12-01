// Generated Code Do Not Modify
// package org.allbinary.gui.dialog
#include "hbclass.ch"

CREATE CLASS FileJDialogListenerInterface INHERIT JObject
   MESSAGE jinit_FileJDialogListenerInterface_0 METHOD jm1()
   METHOD onFiles_1(l_files)
ENDCLASS

CREATE CLASS FileJDialogListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FileJDialogListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileJDialogListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileJDialogListenerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS FileJDialogListenerInterface
   RETURN Self

    
METHOD onFiles_1(l_files) CLASS FileJDialogListenerInterface
   Break( JR_AbstractMethod( "onFiles" ) )
   RETURN NIL



