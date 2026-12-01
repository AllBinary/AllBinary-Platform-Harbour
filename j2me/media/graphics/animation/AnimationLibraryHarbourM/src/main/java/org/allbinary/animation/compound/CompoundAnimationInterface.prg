// Generated Code Do Not Modify
// package org.allbinary.animation.compound
#include "hbclass.ch"

CREATE CLASS CompoundAnimationInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CompoundAnimationInterface_0()
   METHOD nextAnimation_0()
   METHOD previousAnimation_0()
   METHOD setAnimation_1(l_index)
   METHOD getCurrentAnimation_0()
ENDCLASS

CREATE CLASS CompoundAnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundAnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundAnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundAnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CompoundAnimationInterface
   RETURN " AnimationInterface " + ::JObject:jifaces()

METHOD jinit_CompoundAnimationInterface_0() CLASS CompoundAnimationInterface
   RETURN Self

    
METHOD nextAnimation_0() CLASS CompoundAnimationInterface
   Break( JR_AbstractMethod( "nextAnimation" ) )
   RETURN NIL

    
METHOD previousAnimation_0() CLASS CompoundAnimationInterface
   Break( JR_AbstractMethod( "previousAnimation" ) )
   RETURN NIL

    
METHOD setAnimation_1(l_index) CLASS CompoundAnimationInterface
   Break( JR_AbstractMethod( "setAnimation" ) )
   RETURN NIL

    
METHOD getCurrentAnimation_0() CLASS CompoundAnimationInterface
   Break( JR_AbstractMethod( "getCurrentAnimation" ) )
   RETURN NIL



