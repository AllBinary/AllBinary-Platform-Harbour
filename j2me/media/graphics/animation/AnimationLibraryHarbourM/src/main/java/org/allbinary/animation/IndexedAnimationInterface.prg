// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS IndexedAnimationInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_IndexedAnimationInterface_0()
   METHOD reset_0()
   METHOD setFrame_1(l_index)
   METHOD getFrame_0()
ENDCLASS

CREATE CLASS IndexedAnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION IndexedAnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IndexedAnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IndexedAnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS IndexedAnimationInterface
   RETURN " SequentialAnimationInterface " + ::JObject:jifaces()

METHOD jinit_IndexedAnimationInterface_0() CLASS IndexedAnimationInterface
   RETURN Self

    
METHOD reset_0() CLASS IndexedAnimationInterface
   Break( JR_AbstractMethod( "reset" ) )
   RETURN NIL

    
METHOD setFrame_1(l_index) CLASS IndexedAnimationInterface
   Break( JR_AbstractMethod( "setFrame" ) )
   RETURN NIL

    
METHOD getFrame_0() CLASS IndexedAnimationInterface
   Break( JR_AbstractMethod( "getFrame" ) )
   RETURN NIL



