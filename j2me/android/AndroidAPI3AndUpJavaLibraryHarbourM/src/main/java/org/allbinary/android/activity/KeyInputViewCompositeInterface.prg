// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS KeyInputViewCompositeInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_KeyInputViewCompositeInterface_0 METHOD jm1()
   METHOD setKeyInputView_1(l_keyInputView)
ENDCLASS

CREATE CLASS KeyInputViewCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyInputViewCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyInputViewCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyInputViewCompositeInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS KeyInputViewCompositeInterface
   RETURN " ViewCompositeInterface " + ::JObject:jifaces()

METHOD jm1() CLASS KeyInputViewCompositeInterface
   RETURN Self

    
METHOD setKeyInputView_1(l_keyInputView) CLASS KeyInputViewCompositeInterface
   Break( JR_AbstractMethod( "setKeyInputView" ) )
   RETURN NIL



