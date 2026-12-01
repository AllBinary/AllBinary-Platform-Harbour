// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS SensorAction INHERIT JObject
   VAR f_name
   METHOD initFields_SensorAction()
   METHOD jinit_SensorAction_1(l_name)
ENDCLASS

CREATE CLASS SensorAction_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SensorAction_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SensorAction_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SensorAction_jstatics
   RETURN Self

METHOD initFields_SensorAction() CLASS SensorAction
   SensorAction_jcls()
   RETURN Self

    
METHOD jinit_SensorAction_1(l_name) CLASS SensorAction
   ::JObject:jinit_JObject_0()
   ::initFields_SensorAction()
        Self:f_name := l_name
   RETURN Self



