// Generated Code Do Not Modify
// package org.allbinary.gui.dialog
#include "hbclass.ch"

CREATE CLASS HashMapJDialogListenerInterface INHERIT JObject
   MESSAGE jinit_HashMapJDialogListenerInterface_0 METHOD jm1()
   METHOD onHashMap_1(l_hashMap)
ENDCLASS

CREATE CLASS HashMapJDialogListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HashMapJDialogListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HashMapJDialogListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HashMapJDialogListenerInterface_jstatics
   RETURN Self

METHOD jm1() CLASS HashMapJDialogListenerInterface
   RETURN Self

    
METHOD onHashMap_1(l_hashMap) CLASS HashMapJDialogListenerInterface
   Break( JR_AbstractMethod( "onHashMap" ) )
   RETURN NIL



