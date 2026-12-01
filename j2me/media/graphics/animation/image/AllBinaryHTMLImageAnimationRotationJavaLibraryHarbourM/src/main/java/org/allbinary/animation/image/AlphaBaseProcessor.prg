// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS AlphaBaseProcessor INHERIT JObject
   METHOD initFields_AlphaBaseProcessor()
   METHOD jinit_AlphaBaseProcessor_0()
   METHOD setAlpha_4(l_imageModifierUtil, l_originalImage, l_imageToShow, l_alpha)
ENDCLASS

CREATE CLASS AlphaBaseProcessor_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AlphaBaseProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AlphaBaseProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AlphaBaseProcessor_jstatics
    ::f_instance := AlphaBaseProcessor():jinit_AlphaBaseProcessor_0()
   RETURN Self

METHOD initFields_AlphaBaseProcessor() CLASS AlphaBaseProcessor
   AlphaBaseProcessor_jcls()
   RETURN Self

METHOD jinit_AlphaBaseProcessor_0() CLASS AlphaBaseProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_AlphaBaseProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS AlphaBaseProcessor_jstatics
        RETURN AlphaBaseProcessor_jcls():f_instance

    
METHOD setAlpha_4(l_imageModifierUtil, l_originalImage, l_imageToShow, l_alpha) CLASS AlphaBaseProcessor
    RETURN NIL



