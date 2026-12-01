// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS DesktopGameInputMapping INHERIT PCGameInputMapping
   METHOD initFields_DesktopGameInputMapping()
   METHOD jinit_DesktopGameInputMapping_0()
   METHOD getDefault_0()
ENDCLASS

CREATE CLASS DesktopGameInputMapping_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DesktopGameInputMapping_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DesktopGameInputMapping_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DesktopGameInputMapping_jstatics
   RETURN Self

METHOD initFields_DesktopGameInputMapping() CLASS DesktopGameInputMapping
   DesktopGameInputMapping_jcls()
   RETURN Self

METHOD jinit_DesktopGameInputMapping_0() CLASS DesktopGameInputMapping
   ::PCGameInputMapping:jinit_PCGameInputMapping_0()
   ::initFields_DesktopGameInputMapping()
   RETURN Self

    
METHOD getDefault_0() CLASS DesktopGameInputMapping
        RETURN DesktopDefaultGameInputMapping():jinit_DesktopDefaultGameInputMapping_0():getInputMapping_0()



