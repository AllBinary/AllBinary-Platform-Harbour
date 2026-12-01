// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS SetColorProcessor INHERIT ModifierBaseProcessor
   METHOD initFields_SetColorProcessor()
   METHOD jinit_SetColorProcessor_0()
   METHOD updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor)
ENDCLASS

CREATE CLASS SetColorProcessor_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SetColorProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SetColorProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SetColorProcessor_jstatics
    ::f_instanceC := SetColorProcessor():jinit_SetColorProcessor_0()
   RETURN Self

METHOD initFields_SetColorProcessor() CLASS SetColorProcessor
   SetColorProcessor_jcls()
   RETURN Self

METHOD jinit_SetColorProcessor_0() CLASS SetColorProcessor
   ::ModifierBaseProcessor:jinit_ModifierBaseProcessor_0()
   ::initFields_SetColorProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS SetColorProcessor_jstatics
        RETURN SetColorProcessor_jcls():f_instanceC

    
METHOD updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor) CLASS SetColorProcessor
        l_imageModifierUtil:setColor_4( l_originalImage, l_imageToShow, l_index, l_basicColor )
    RETURN NIL



