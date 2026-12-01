// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS AnimationInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_AnimationInterface_0()
   METHOD nextFrame_0()
   METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS AnimationInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AnimationInterface
   RETURN " LocationPaintableInterface " + ::JObject:jifaces()

METHOD jinit_AnimationInterface_0() CLASS AnimationInterface
   RETURN Self

    
METHOD nextFrame_0() CLASS AnimationInterface
   Break( JR_AbstractMethod( "nextFrame" ) )
   RETURN NIL

    
METHOD paintThreedXYZ_4(l_graphics, l_x, l_y, l_z) CLASS AnimationInterface
   Break( JR_AbstractMethod( "paintThreedXYZ" ) )
   RETURN NIL



