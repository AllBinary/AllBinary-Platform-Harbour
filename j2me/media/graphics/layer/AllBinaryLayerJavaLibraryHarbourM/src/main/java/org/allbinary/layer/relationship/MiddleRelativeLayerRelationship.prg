// Generated Code Do Not Modify
// package org.allbinary.layer.relationship
#include "hbclass.ch"

CREATE CLASS MiddleRelativeLayerRelationship INHERIT RelativeLayerRelationship
   MESSAGE initFields_MiddleRelativeLayerRelationship METHOD jm1()
   MESSAGE jinit_MiddleRelativeLayerRelationship_1 METHOD jm2(l_layer)
ENDCLASS

CREATE CLASS MiddleRelativeLayerRelationship_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MiddleRelativeLayerRelationship_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MiddleRelativeLayerRelationship_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MiddleRelativeLayerRelationship_jstatics
   RETURN Self

METHOD jm1() CLASS MiddleRelativeLayerRelationship
   MiddleRelativeLayerRelationship_jcls()
   RETURN Self

    
METHOD jm2(l_layer) CLASS MiddleRelativeLayerRelationship
        ::RelativeLayerRelationship:jinit_RelativeLayerRelationship_3( l_layer, PointFactory_jcls():getInstance_0():createXY_2( l_layer:getHalfWidth_0(), l_layer:getHalfHeight_0() ), BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() )
        ::initFields_MiddleRelativeLayerRelationship()
   RETURN Self



