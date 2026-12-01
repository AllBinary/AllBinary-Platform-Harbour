// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS NoDragVelocityBehavior INHERIT VelocityBehaviorBase
   METHOD initFields_NoDragVelocityBehavior()
   METHOD jinit_NoDragVelocityBehavior_0()
ENDCLASS

CREATE CLASS NoDragVelocityBehavior_jstatics
   VAR f_instance
   METHOD jclinit()
ENDCLASS

FUNCTION NoDragVelocityBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoDragVelocityBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoDragVelocityBehavior_jstatics
    ::f_instance := NoDragVelocityBehavior():jinit_NoDragVelocityBehavior_0()
   RETURN Self

METHOD initFields_NoDragVelocityBehavior() CLASS NoDragVelocityBehavior
   NoDragVelocityBehavior_jcls()
   RETURN Self

METHOD jinit_NoDragVelocityBehavior_0() CLASS NoDragVelocityBehavior
   ::VelocityBehaviorBase:jinit_VelocityBehaviorBase_0()
   ::initFields_NoDragVelocityBehavior()
   RETURN Self



