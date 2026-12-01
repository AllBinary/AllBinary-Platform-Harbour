// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ChangeColorProcessor INHERIT ModifierBaseProcessor
   METHOD initFields_ChangeColorProcessor()
   METHOD jinit_ChangeColorProcessor_0()
   METHOD updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor)
ENDCLASS

CREATE CLASS ChangeColorProcessor_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ChangeColorProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChangeColorProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChangeColorProcessor_jstatics
    ::f_instanceC := ChangeColorProcessor():jinit_ChangeColorProcessor_0()
   RETURN Self

METHOD initFields_ChangeColorProcessor() CLASS ChangeColorProcessor
   ChangeColorProcessor_jcls()
   RETURN Self

METHOD jinit_ChangeColorProcessor_0() CLASS ChangeColorProcessor
   ::ModifierBaseProcessor:jinit_ModifierBaseProcessor_0()
   ::initFields_ChangeColorProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS ChangeColorProcessor_jstatics
        RETURN ChangeColorProcessor_jcls():f_instanceC

    
METHOD updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor) CLASS ChangeColorProcessor
        l_imageModifierUtil:changeColor_4( l_originalImage, l_imageToShow, l_index, l_basicColor )
    RETURN NIL



