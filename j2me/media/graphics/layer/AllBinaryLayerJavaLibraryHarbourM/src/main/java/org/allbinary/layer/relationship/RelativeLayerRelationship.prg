// Generated Code Do Not Modify
// package org.allbinary.layer.relationship
#include "hbclass.ch"

CREATE CLASS RelativeLayerRelationship INHERIT RelativeRelationship
   VAR f_layer
   METHOD initFields_RelativeLayerRelationship()
   METHOD jinit_RelativeLayerRelationship_3(l_layer, l_point, l_typesAllowedList)
   METHOD getX_0()
   METHOD getY_0()
   METHOD getZ_0()
ENDCLASS

CREATE CLASS RelativeLayerRelationship_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RelativeLayerRelationship_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RelativeLayerRelationship_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RelativeLayerRelationship_jstatics
   RETURN Self

METHOD initFields_RelativeLayerRelationship() CLASS RelativeLayerRelationship
   RelativeLayerRelationship_jcls()
    ::f_layer := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
   RETURN Self

    
METHOD jinit_RelativeLayerRelationship_3(l_layer, l_point, l_typesAllowedList) CLASS RelativeLayerRelationship
        ::RelativeRelationship:jinit_RelativeRelationship_2( l_point, l_typesAllowedList )
        ::initFields_RelativeLayerRelationship()
        Self:f_layer := l_layer
   RETURN Self

    
METHOD getX_0() CLASS RelativeLayerRelationship
        RETURN ( Self:f_layer:getXP_0() + ::RelativeRelationship:getX_0() )

    
METHOD getY_0() CLASS RelativeLayerRelationship
        RETURN ( Self:f_layer:getYP_0() + ::RelativeRelationship:getY_0() )

    
METHOD getZ_0() CLASS RelativeLayerRelationship
        RETURN ( Self:f_layer:getZP_0() + ::RelativeRelationship:getZ_0() )



