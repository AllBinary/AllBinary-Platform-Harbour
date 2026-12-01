// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS SelectAdvancedRTSLayerVisitorFactory INHERIT JObject
   MESSAGE initFields_SelectAdvancedRTSLaye_c1cd19254b METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_SelectAdvancedRTSLayerVisitorFactory_0 METHOD jm2()
   METHOD create_1(l_selectedRTSLayersPlayerGameInput)
ENDCLASS

CREATE CLASS SelectAdvancedRTSLayerVisitorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SelectAdvancedRTSLayerVisitorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SelectAdvancedRTSLayerVisitorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SelectAdvancedRTSLayerVisitorFactory_jstatics
    ::f_instance := SelectAdvancedRTSLayerVisitorFactory():jinit_SelectAdvancedRTSLayerVisitorFactory_0()
   RETURN Self

METHOD jm1() CLASS SelectAdvancedRTSLayerVisitorFactory
   SelectAdvancedRTSLayerVisitorFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS SelectAdvancedRTSLayerVisitorFactory
   RETURN " SelectRTSLayerVisitorFactoryInterface " + ::JObject:jifaces()

    
METHOD getInstance_0() CLASS SelectAdvancedRTSLayerVisitorFactory_jstatics
        RETURN SelectAdvancedRTSLayerVisitorFactory_jcls():f_instance

    
METHOD jm2() CLASS SelectAdvancedRTSLayerVisitorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SelectAdvancedRTSLaye_c1cd19254b()
   RETURN Self

    
METHOD create_1(l_selectedRTSLayersPlayerGameInput) CLASS SelectAdvancedRTSLayerVisitorFactory
        RETURN SelectAdvancedRTSLayerVisitor():jinit_SelectAdvancedRTSLayerVisitor_1( l_selectedRTSLayersPlayerGameInput )



