// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS AnimationCompositePaintable INHERIT InitUpdatePaintable
   VAR f_animationInterface
   MESSAGE initFields_AnimationCompositePaintable METHOD jm1()
   METHOD jinit_AnimationCompositePaintable_1(l_animationInterface)
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS AnimationCompositePaintable_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AnimationCompositePaintable_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AnimationCompositePaintable_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AnimationCompositePaintable_jstatics
   RETURN Self

METHOD jm1() CLASS AnimationCompositePaintable
   AnimationCompositePaintable_jcls()
   RETURN Self

    
METHOD jinit_AnimationCompositePaintable_1(l_animationInterface) CLASS AnimationCompositePaintable
   ::InitUpdatePaintable:jinit_InitUpdatePaintable_0()
   ::initFields_AnimationCompositePaintable()
        Self:f_animationInterface := l_animationInterface
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS AnimationCompositePaintable
        Self:f_animationInterface:paintXY_3( l_graphics, 0, 0 )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS AnimationCompositePaintable
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, 0, 0, 0 )
    RETURN NIL



