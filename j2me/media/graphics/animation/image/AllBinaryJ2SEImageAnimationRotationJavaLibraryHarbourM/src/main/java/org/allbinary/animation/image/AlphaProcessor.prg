// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AlphaProcessor INHERIT ModifierBaseProcessor
   METHOD initFields_AlphaProcessor()
   METHOD jinit_AlphaProcessor_0()
   METHOD updateAlpha_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha)
ENDCLASS

CREATE CLASS AlphaProcessor_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AlphaProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlphaProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlphaProcessor_jstatics
    ::f_instanceC := AlphaProcessor():jinit_AlphaProcessor_0()
   RETURN Self

METHOD initFields_AlphaProcessor() CLASS AlphaProcessor
   AlphaProcessor_jcls()
   RETURN Self

METHOD jinit_AlphaProcessor_0() CLASS AlphaProcessor
   ::ModifierBaseProcessor:jinit_ModifierBaseProcessor_0()
   ::initFields_AlphaProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS AlphaProcessor_jstatics
        RETURN AlphaProcessor_jcls():f_instanceC

    
METHOD updateAlpha_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha) CLASS AlphaProcessor
        l_imageModifierUtil:setAlpha_4( l_originalImage, l_imageToShow, l_index, l_alpha )
    RETURN NIL



