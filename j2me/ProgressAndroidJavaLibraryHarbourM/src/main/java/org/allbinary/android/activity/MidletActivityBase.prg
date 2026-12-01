// Generated Code Do Not Modify
// package org.allbinary.android.activity
#include "hbclass.ch"

CREATE CLASS MidletActivityBase INHERIT Activity
   METHOD initFields_MidletActivityBase()
   METHOD jifaces()
   METHOD jinit_MidletActivityBase_0()
   METHOD onGameFeatureChange_1(l_gameFeatureEvent)
   METHOD onEvent_1(l_eventObject)
   METHOD onGameInitialized_1(l_gameInitializedEvent)
   METHOD onSetProgress_2(l_value, l_text)
   METHOD onDismissProgress_1(l_animationSequence)
   METHOD onShowProgress_2(l_indeterminate, l_animationSequence)
   METHOD getRootView_0()
   METHOD getView_0()
   METHOD setKeyInputView_1(l_keyInputView)
   METHOD onGenericMotionEvent_1(l_event)
ENDCLASS

CREATE CLASS MidletActivityBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MidletActivityBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MidletActivityBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MidletActivityBase_jstatics
   RETURN Self

METHOD initFields_MidletActivityBase() CLASS MidletActivityBase
   MidletActivityBase_jcls()
   RETURN Self

METHOD jifaces() CLASS MidletActivityBase
   RETURN " GameFeatureListenerInterface GameInitializedListenerInterface SimpleProgressActivityInterface KeyInputViewCompositeInterface GenericMotionEventVerifyInterface " + ::Activity:jifaces()

METHOD jinit_MidletActivityBase_0() CLASS MidletActivityBase
   ::Activity:jinit_Activity_0()
   ::initFields_MidletActivityBase()
   RETURN Self

    
METHOD onGameFeatureChange_1(l_gameFeatureEvent) CLASS MidletActivityBase
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS MidletActivityBase
    RETURN NIL

    
METHOD onGameInitialized_1(l_gameInitializedEvent) CLASS MidletActivityBase
    RETURN NIL

    
METHOD onSetProgress_2(l_value, l_text) CLASS MidletActivityBase
    RETURN NIL

    
METHOD onDismissProgress_1(l_animationSequence) CLASS MidletActivityBase
    RETURN NIL

    
METHOD onShowProgress_2(l_indeterminate, l_animationSequence) CLASS MidletActivityBase
    RETURN NIL

    
METHOD getRootView_0() CLASS MidletActivityBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getView_0() CLASS MidletActivityBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setKeyInputView_1(l_keyInputView) CLASS MidletActivityBase
    RETURN NIL

    
METHOD onGenericMotionEvent_1(l_event) CLASS MidletActivityBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



