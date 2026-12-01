// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectRTSLayerVisitorFactory INHERIT JObject
   MESSAGE initFields_SelectRTSLayerVisitorFactory METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SelectRTSLayerVisitorFactory_0 METHOD jm2()
   METHOD create_1(l_selectedRTSLayersPlayerGameInput)
ENDCLASS

CREATE CLASS SelectRTSLayerVisitorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SelectRTSLayerVisitorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectRTSLayerVisitorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectRTSLayerVisitorFactory_jstatics
    ::f_instance := SelectRTSLayerVisitorFactory():jinit_SelectRTSLayerVisitorFactory_0()
   RETURN Self

METHOD jm1() CLASS SelectRTSLayerVisitorFactory
   SelectRTSLayerVisitorFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SelectRTSLayerVisitorFactory
   RETURN " SelectRTSLayerVisitorFactoryInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS SelectRTSLayerVisitorFactory_jstatics
        RETURN SelectRTSLayerVisitorFactory_jcls():f_instance

    
METHOD jm2() CLASS SelectRTSLayerVisitorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SelectRTSLayerVisitorFactory()
   RETURN Self

    
METHOD create_1(l_selectedRTSLayersPlayerGameInput) CLASS SelectRTSLayerVisitorFactory
        RETURN SelectRTSLayerVisitor():jinit_SelectRTSLayerVisitor_0()



