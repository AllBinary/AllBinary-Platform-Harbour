// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS SimpleProgressActivityInterface INHERIT JObject
   MESSAGE jinit_SimpleProgressActivityInterface_0 METHOD jm1()
   METHOD runOnUiThread_1(l_action)
   METHOD onSetProgress_2(l_value, l_text)
   METHOD onDismissProgress_1(l_animationSequence)
   METHOD onShowProgress_2(l_indeterminate, l_animationSequence)
ENDCLASS

CREATE CLASS SimpleProgressActivityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleProgressActivityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleProgressActivityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleProgressActivityInterface_jstatics
   RETURN Self

METHOD jm1() CLASS SimpleProgressActivityInterface
   RETURN Self

    
METHOD runOnUiThread_1(l_action) CLASS SimpleProgressActivityInterface
   Break( JR_AbstractMethod( "runOnUiThread" ) )
   RETURN NIL

    
METHOD onSetProgress_2(l_value, l_text) CLASS SimpleProgressActivityInterface
   Break( JR_AbstractMethod( "onSetProgress" ) )
   RETURN NIL

    
METHOD onDismissProgress_1(l_animationSequence) CLASS SimpleProgressActivityInterface
   Break( JR_AbstractMethod( "onDismissProgress" ) )
   RETURN NIL

    
METHOD onShowProgress_2(l_indeterminate, l_animationSequence) CLASS SimpleProgressActivityInterface
   Break( JR_AbstractMethod( "onShowProgress" ) )
   RETURN NIL



