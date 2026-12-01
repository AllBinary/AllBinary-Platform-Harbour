// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectRTSLayerVisitor INHERIT Visitor
   METHOD initFields_SelectRTSLayerVisitor()
   METHOD jinit_SelectRTSLayerVisitor_0()
ENDCLASS

CREATE CLASS SelectRTSLayerVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SelectRTSLayerVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectRTSLayerVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectRTSLayerVisitor_jstatics
   RETURN Self

METHOD initFields_SelectRTSLayerVisitor() CLASS SelectRTSLayerVisitor
   SelectRTSLayerVisitor_jcls()
   RETURN Self

    
METHOD jinit_SelectRTSLayerVisitor_0() CLASS SelectRTSLayerVisitor
   ::Visitor:jinit_Visitor_0()
   ::initFields_SelectRTSLayerVisitor()
   RETURN Self



