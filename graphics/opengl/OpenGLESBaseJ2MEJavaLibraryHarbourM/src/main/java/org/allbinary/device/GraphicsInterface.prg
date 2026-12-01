// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS GraphicsInterface INHERIT JObject
   METHOD jinit_GraphicsInterface_0()
   METHOD setFontDebug_2(l_font, l_fontDebug)
ENDCLASS

CREATE CLASS GraphicsInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GraphicsInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsInterface_jstatics
   RETURN Self

METHOD jinit_GraphicsInterface_0() CLASS GraphicsInterface
   RETURN Self

    
METHOD setFontDebug_2(l_font, l_fontDebug) CLASS GraphicsInterface
   Break( JR_AbstractMethod( "setFontDebug" ) )
   RETURN NIL



