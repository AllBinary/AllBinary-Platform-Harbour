// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS NullProgressActivity INHERIT JObject
   METHOD initFields_NullProgressActivity()
   METHOD jifaces()
   METHOD jinit_NullProgressActivity_0()
   METHOD runOnUiThread_1(l_action)
   METHOD onDismissTitleProgressBar_0()
   METHOD onShowTitleProgressBar_2(l_value, l_indeterminate)
   METHOD onTitleProgressBarSetProgress_1(l_value)
ENDCLASS

CREATE CLASS NullProgressActivity_jstatics
   VAR f_NULL_PROGRESS_ACTIVITY
   METHOD jclinit()
ENDCLASS

FUNCTION NullProgressActivity_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullProgressActivity_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullProgressActivity_jstatics
    ::f_NULL_PROGRESS_ACTIVITY := NullProgressActivity():jinit_NullProgressActivity_0()
   RETURN Self

METHOD initFields_NullProgressActivity() CLASS NullProgressActivity
   NullProgressActivity_jcls()
   RETURN Self

METHOD jifaces() CLASS NullProgressActivity
   RETURN " ProgressActivityInterface " + ::JObject:jifaces()

METHOD jinit_NullProgressActivity_0() CLASS NullProgressActivity
   ::JObject:jinit_JObject_0()
   ::initFields_NullProgressActivity()
   RETURN Self

    
METHOD runOnUiThread_1(l_action) CLASS NullProgressActivity
    RETURN NIL

    
METHOD onDismissTitleProgressBar_0() CLASS NullProgressActivity
    RETURN NIL

    
METHOD onShowTitleProgressBar_2(l_value, l_indeterminate) CLASS NullProgressActivity
    RETURN NIL

    
METHOD onTitleProgressBarSetProgress_1(l_value) CLASS NullProgressActivity
    RETURN NIL



