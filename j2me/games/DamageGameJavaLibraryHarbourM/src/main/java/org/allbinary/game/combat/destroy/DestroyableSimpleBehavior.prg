// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy
#include "hbclass.ch"

CREATE CLASS DestroyableSimpleBehavior INHERIT DestroyableBaseBehavior
   VAR f_ownerLayer
   VAR f_destroyed INIT .F.
   METHOD initFields_DestroyableSimpleBehavior()
   METHOD jinit_DestroyableSimpleBehavior_1(l_ownerLayer)
   METHOD isDestroyed_0()
   METHOD setDestroyed_1(l_destroyed)
ENDCLASS

CREATE CLASS DestroyableSimpleBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DestroyableSimpleBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyableSimpleBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyableSimpleBehavior_jstatics
   RETURN Self

METHOD initFields_DestroyableSimpleBehavior() CLASS DestroyableSimpleBehavior
   DestroyableSimpleBehavior_jcls()
    ::f_destroyed := .F.
   RETURN Self

    
METHOD jinit_DestroyableSimpleBehavior_1(l_ownerLayer) CLASS DestroyableSimpleBehavior
   ::DestroyableBaseBehavior:jinit_DestroyableBaseBehavior_0()
   ::initFields_DestroyableSimpleBehavior()
        Self:f_ownerLayer := l_ownerLayer
   RETURN Self

    
METHOD isDestroyed_0() CLASS DestroyableSimpleBehavior
        RETURN Self:f_destroyed

    
METHOD setDestroyed_1(l_destroyed) CLASS DestroyableSimpleBehavior
        Self:f_destroyed := l_destroyed
        IF ::isDestroyed_0()
            DestroyedLayerProcessor_jcls():getInstance_0():add_1( Self:f_ownerLayer )
        ENDIF
    RETURN NIL



