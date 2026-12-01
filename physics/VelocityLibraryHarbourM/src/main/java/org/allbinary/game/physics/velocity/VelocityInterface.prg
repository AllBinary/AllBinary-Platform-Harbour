// Generated Code Do Not Modify
// package org.allbinary.game.physics.velocity
#include "hbclass.ch"

CREATE CLASS VelocityInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_VelocityInterface_0()
   METHOD getMaxForwardVelocity_0()
   METHOD getMaxReverseVelocity_0()
   METHOD limitMaxXYForwardVelocity_0()
   METHOD limitMaxXYReverseVelocity_0()
   METHOD limitXYToForwardAndReverseMaxVelocity_0()
   METHOD limitMaxXYVelocity_1(l_maxVelocity)
   METHOD setMaxForwardVelocity_1(l_maxForwardVelocity)
   METHOD setMaxReverseVelocity_1(l_maxReverseVelocity)
ENDCLASS

CREATE CLASS VelocityInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VelocityInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VelocityInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VelocityInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS VelocityInterface
   RETURN " BasicVelocityInterface " + ::JObject:jifaces()

METHOD jinit_VelocityInterface_0() CLASS VelocityInterface
   RETURN Self

    
METHOD getMaxForwardVelocity_0() CLASS VelocityInterface
   Break( JR_AbstractMethod( "getMaxForwardVelocity" ) )
   RETURN NIL

    
METHOD getMaxReverseVelocity_0() CLASS VelocityInterface
   Break( JR_AbstractMethod( "getMaxReverseVelocity" ) )
   RETURN NIL

    
METHOD limitMaxXYForwardVelocity_0() CLASS VelocityInterface
   Break( JR_AbstractMethod( "limitMaxXYForwardVelocity" ) )
   RETURN NIL

    
METHOD limitMaxXYReverseVelocity_0() CLASS VelocityInterface
   Break( JR_AbstractMethod( "limitMaxXYReverseVelocity" ) )
   RETURN NIL

    
METHOD limitXYToForwardAndReverseMaxVelocity_0() CLASS VelocityInterface
   Break( JR_AbstractMethod( "limitXYToForwardAndReverseMaxVelocity" ) )
   RETURN NIL

    
METHOD limitMaxXYVelocity_1(l_maxVelocity) CLASS VelocityInterface
   Break( JR_AbstractMethod( "limitMaxXYVelocity" ) )
   RETURN NIL

    
METHOD setMaxForwardVelocity_1(l_maxForwardVelocity) CLASS VelocityInterface
   Break( JR_AbstractMethod( "setMaxForwardVelocity" ) )
   RETURN NIL

    
METHOD setMaxReverseVelocity_1(l_maxReverseVelocity) CLASS VelocityInterface
   Break( JR_AbstractMethod( "setMaxReverseVelocity" ) )
   RETURN NIL



