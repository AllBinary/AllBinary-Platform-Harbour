// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS KeyInterface INHERIT JObject
   METHOD jinit_KeyInterface_0()
   METHOD keyPressed_1(l_keyCode)
   METHOD keyReleased_1(l_keyCode)
   METHOD keyPressedByDevice_2(l_keyCode, l_deviceId)
   METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId)
ENDCLASS

CREATE CLASS KeyInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION KeyInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := KeyInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS KeyInterface_jstatics
   RETURN Self

METHOD jinit_KeyInterface_0() CLASS KeyInterface
   RETURN Self

    
METHOD keyPressed_1(l_keyCode) CLASS KeyInterface
   Break( JR_AbstractMethod( "keyPressed" ) )
   RETURN NIL

    
METHOD keyReleased_1(l_keyCode) CLASS KeyInterface
   Break( JR_AbstractMethod( "keyReleased" ) )
   RETURN NIL

    
METHOD keyPressedByDevice_2(l_keyCode, l_deviceId) CLASS KeyInterface
   Break( JR_AbstractMethod( "keyPressedByDevice" ) )
   RETURN NIL

    
METHOD keyReleasedByDevice_2(l_keyCode, l_deviceId) CLASS KeyInterface
   Break( JR_AbstractMethod( "keyReleasedByDevice" ) )
   RETURN NIL



