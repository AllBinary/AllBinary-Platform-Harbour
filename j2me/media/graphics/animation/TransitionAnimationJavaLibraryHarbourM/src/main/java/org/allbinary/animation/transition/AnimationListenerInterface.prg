// Generated Code Do Not Modify
// package org.allbinary.animation.transition
#include "hbclass.ch"

CREATE CLASS AnimationListenerInterface INHERIT JObject
   METHOD jinit_AnimationListenerInterface_0()
   METHOD onPlatformAnimationStart_0()
   METHOD onPlatformAnimationEnd_0()
   METHOD onPlatformAnimationRepeat_0()
ENDCLASS

CREATE CLASS AnimationListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationListenerInterface_jstatics
   RETURN Self

METHOD jinit_AnimationListenerInterface_0() CLASS AnimationListenerInterface
   RETURN Self

    
METHOD onPlatformAnimationStart_0() CLASS AnimationListenerInterface
   Break( JR_AbstractMethod( "onPlatformAnimationStart" ) )
   RETURN NIL

    
METHOD onPlatformAnimationEnd_0() CLASS AnimationListenerInterface
   Break( JR_AbstractMethod( "onPlatformAnimationEnd" ) )
   RETURN NIL

    
METHOD onPlatformAnimationRepeat_0() CLASS AnimationListenerInterface
   Break( JR_AbstractMethod( "onPlatformAnimationRepeat" ) )
   RETURN NIL



