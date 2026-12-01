// Generated Code Do Not Modify
// package org.allbinary.animation.text
#include "hbclass.ch"

CREATE CLASS TextInterface INHERIT JObject
   METHOD jinit_TextInterface_0()
   METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener)
   METHOD getText_0()
   METHOD setText_1(l_text)
   METHOD getFontHeight_0()
   METHOD getWidth_0()
ENDCLASS

CREATE CLASS TextInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TextInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TextInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TextInterface_jstatics
   RETURN Self

METHOD jinit_TextInterface_0() CLASS TextInterface
   RETURN Self

    
METHOD setTextWithOnMeasure_2(l_text, l_textChangeListener) CLASS TextInterface
   Break( JR_AbstractMethod( "setTextWithOnMeasure" ) )
   RETURN NIL

    
METHOD getText_0() CLASS TextInterface
   Break( JR_AbstractMethod( "getText" ) )
   RETURN NIL

    
METHOD setText_1(l_text) CLASS TextInterface
   Break( JR_AbstractMethod( "setText" ) )
   RETURN NIL

    
METHOD getFontHeight_0() CLASS TextInterface
   Break( JR_AbstractMethod( "getFontHeight" ) )
   RETURN NIL

    
METHOD getWidth_0() CLASS TextInterface
   Break( JR_AbstractMethod( "getWidth" ) )
   RETURN NIL



