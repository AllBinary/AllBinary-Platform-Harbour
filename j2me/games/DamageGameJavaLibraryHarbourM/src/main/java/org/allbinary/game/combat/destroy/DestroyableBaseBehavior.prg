// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy
#include "hbclass.ch"

CREATE CLASS DestroyableBaseBehavior INHERIT JObject
   METHOD initFields_DestroyableBaseBehavior()
   METHOD jifaces()
   METHOD jinit_DestroyableBaseBehavior_0()
   METHOD getName_0()
   METHOD isDestroyed_0()
   METHOD setDestroyed_1(l_destroyed)
ENDCLASS

CREATE CLASS DestroyableBaseBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DestroyableBaseBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyableBaseBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyableBaseBehavior_jstatics
    ::f_instance := DestroyableBaseBehavior():jinit_DestroyableBaseBehavior_0()
   RETURN Self

METHOD initFields_DestroyableBaseBehavior() CLASS DestroyableBaseBehavior
   DestroyableBaseBehavior_jcls()
   RETURN Self

METHOD jifaces() CLASS DestroyableBaseBehavior
   RETURN " DestroyableInterface " + ::JObject:jifaces()

METHOD jinit_DestroyableBaseBehavior_0() CLASS DestroyableBaseBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_DestroyableBaseBehavior()
   RETURN Self

    
METHOD getInstance_0() CLASS DestroyableBaseBehavior_jstatics
        RETURN DestroyableBaseBehavior_jcls():f_instance

    
METHOD getName_0() CLASS DestroyableBaseBehavior
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD isDestroyed_0() CLASS DestroyableBaseBehavior
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD setDestroyed_1(l_destroyed) CLASS DestroyableBaseBehavior
    RETURN NIL



