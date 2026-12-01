// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS ResourceRelativeRelationshipFactoryInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ResourceRelativeRelationsh_1f54b8891c METHOD jm1()
   MESSAGE getResourceRelativeRelationshipList_1 METHOD jm2(l_resource)
   MESSAGE addResourceRelativeRelationship_2 METHOD jm3(l_resource, l_relativeRelationship)
ENDCLASS

CREATE CLASS ResourceRelativeRelationshipFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResourceRelativeRelationshipFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceRelativeRelationshipFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceRelativeRelationshipFactoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ResourceRelativeRelationshipFactoryInterface
   RETURN " GameFeatureControlledInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ResourceRelativeRelationshipFactoryInterface
   RETURN Self

    
METHOD jm2(l_resource) CLASS ResourceRelativeRelationshipFactoryInterface
   Break( JR_AbstractMethod( "getResourceRelativeRelationshipList" ) )
   RETURN NIL

    
METHOD jm3(l_resource, l_relativeRelationship) CLASS ResourceRelativeRelationshipFactoryInterface
   Break( JR_AbstractMethod( "addResourceRelativeRelationship" ) )
   RETURN NIL



