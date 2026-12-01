// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ModifierBaseProcessor INHERIT JObject
   METHOD initFields_ModifierBaseProcessor()
   METHOD jinit_ModifierBaseProcessor_0()
   METHOD updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor)
   METHOD updateAlpha_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha)
ENDCLASS

CREATE CLASS ModifierBaseProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ModifierBaseProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ModifierBaseProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ModifierBaseProcessor_jstatics
    ::f_instance := ModifierBaseProcessor():jinit_ModifierBaseProcessor_0()
   RETURN Self

METHOD initFields_ModifierBaseProcessor() CLASS ModifierBaseProcessor
   ModifierBaseProcessor_jcls()
   RETURN Self

METHOD jinit_ModifierBaseProcessor_0() CLASS ModifierBaseProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_ModifierBaseProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS ModifierBaseProcessor_jstatics
        RETURN ModifierBaseProcessor_jcls():f_instance

    
METHOD updateColor_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_basicColor) CLASS ModifierBaseProcessor
    RETURN NIL

    
METHOD updateAlpha_5(l_imageModifierUtil, l_originalImage, l_imageToShow, l_index, l_alpha) CLASS ModifierBaseProcessor
    RETURN NIL



