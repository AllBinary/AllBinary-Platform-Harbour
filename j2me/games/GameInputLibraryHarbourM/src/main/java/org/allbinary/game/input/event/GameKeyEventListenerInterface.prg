// Generated Code Do Not Modify
// package org.allbinary.game.input.event
#include "hbclass.ch"

CREATE CLASS GameKeyEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_GameKeyEventListenerInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS GameKeyEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameKeyEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameKeyEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameKeyEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS GameKeyEventListenerInterface
   RETURN " DownGameKeyEventListenerInterface UpGameKeyEventListenerInterface PressGameKeyEventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS GameKeyEventListenerInterface
   RETURN Self



