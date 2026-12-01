// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS NullKeyInputViewComposite INHERIT JObject
   METHOD initFields_NullKeyInputViewComposite()
   METHOD jifaces()
   METHOD jinit_NullKeyInputViewComposite_0()
   METHOD setKeyInputView_1(l_keyInputView)
   METHOD getRootView_0()
   METHOD getView_0()
   METHOD runOnUiThread_1(l_action)
ENDCLASS

CREATE CLASS NullKeyInputViewComposite_jstatics
   VAR f_NULL_KEY_INPUT_VIEW_COMPOSITE
   METHOD jclinit()
ENDCLASS

FUNCTION NullKeyInputViewComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullKeyInputViewComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullKeyInputViewComposite_jstatics
    ::f_NULL_KEY_INPUT_VIEW_COMPOSITE := NullKeyInputViewComposite():jinit_NullKeyInputViewComposite_0()
   RETURN Self

METHOD initFields_NullKeyInputViewComposite() CLASS NullKeyInputViewComposite
   NullKeyInputViewComposite_jcls()
   RETURN Self

METHOD jifaces() CLASS NullKeyInputViewComposite
   RETURN " KeyInputViewCompositeInterface " + ::JObject:jifaces()

METHOD jinit_NullKeyInputViewComposite_0() CLASS NullKeyInputViewComposite
   ::JObject:jinit_JObject_0()
   ::initFields_NullKeyInputViewComposite()
   RETURN Self

    
METHOD setKeyInputView_1(l_keyInputView) CLASS NullKeyInputViewComposite
    RETURN NIL

    
METHOD getRootView_0() CLASS NullKeyInputViewComposite
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getView_0() CLASS NullKeyInputViewComposite
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD runOnUiThread_1(l_action) CLASS NullKeyInputViewComposite
    RETURN NIL



