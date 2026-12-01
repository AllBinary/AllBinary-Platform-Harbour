// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS ProgressActivityInterface INHERIT JObject
   METHOD jinit_ProgressActivityInterface_0()
   METHOD runOnUiThread_1(l_action)
   METHOD onDismissTitleProgressBar_0()
   METHOD onShowTitleProgressBar_2(l_value, l_indeterminate)
   METHOD onTitleProgressBarSetProgress_1(l_value)
ENDCLASS

CREATE CLASS ProgressActivityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressActivityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressActivityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressActivityInterface_jstatics
   RETURN Self

METHOD jinit_ProgressActivityInterface_0() CLASS ProgressActivityInterface
   RETURN Self

    
METHOD runOnUiThread_1(l_action) CLASS ProgressActivityInterface
   Break( JR_AbstractMethod( "runOnUiThread" ) )
   RETURN NIL

    
METHOD onDismissTitleProgressBar_0() CLASS ProgressActivityInterface
   Break( JR_AbstractMethod( "onDismissTitleProgressBar" ) )
   RETURN NIL

    
METHOD onShowTitleProgressBar_2(l_value, l_indeterminate) CLASS ProgressActivityInterface
   Break( JR_AbstractMethod( "onShowTitleProgressBar" ) )
   RETURN NIL

    
METHOD onTitleProgressBarSetProgress_1(l_value) CLASS ProgressActivityInterface
   Break( JR_AbstractMethod( "onTitleProgressBarSetProgress" ) )
   RETURN NIL



