// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS ViewCompositeInterface INHERIT JObject
   METHOD jinit_ViewCompositeInterface_0()
   METHOD getRootView_0()
   METHOD getView_0()
   METHOD runOnUiThread_1(l_action)
ENDCLASS

CREATE CLASS ViewCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewCompositeInterface_jstatics
   RETURN Self

METHOD jinit_ViewCompositeInterface_0() CLASS ViewCompositeInterface
   RETURN Self

    
METHOD getRootView_0() CLASS ViewCompositeInterface
   Break( JR_AbstractMethod( "getRootView" ) )
   RETURN NIL

    
METHOD getView_0() CLASS ViewCompositeInterface
   Break( JR_AbstractMethod( "getView" ) )
   RETURN NIL

    
METHOD runOnUiThread_1(l_action) CLASS ViewCompositeInterface
   Break( JR_AbstractMethod( "runOnUiThread" ) )
   RETURN NIL



