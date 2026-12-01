// Generated Code Do Not Modify
// package org.allbinary.view
#include "hbclass.ch"

CREATE CLASS AllBinaryMidletViewInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AllBinaryMidletViewInterface_0 METHOD jm1()
   METHOD onResume_0()
   METHOD onPause_0()
   METHOD onDestroy_0()
ENDCLASS

CREATE CLASS AllBinaryMidletViewInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryMidletViewInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryMidletViewInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryMidletViewInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AllBinaryMidletViewInterface
   RETURN " MidletCompositeInterface EmulatorViewInterface DemoGameMidletEventListener GameInitializedListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AllBinaryMidletViewInterface
   RETURN Self

    
METHOD onResume_0() CLASS AllBinaryMidletViewInterface
   Break( JR_AbstractMethod( "onResume" ) )
   RETURN NIL

    
METHOD onPause_0() CLASS AllBinaryMidletViewInterface
   Break( JR_AbstractMethod( "onPause" ) )
   RETURN NIL

    
METHOD onDestroy_0() CLASS AllBinaryMidletViewInterface
   Break( JR_AbstractMethod( "onDestroy" ) )
   RETURN NIL



