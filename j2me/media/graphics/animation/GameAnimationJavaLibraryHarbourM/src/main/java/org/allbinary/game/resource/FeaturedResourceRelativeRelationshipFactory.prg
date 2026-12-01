// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS FeaturedResourceRelativeRelationshipFactory INHERIT FeaturedResourceFactory
   VAR f_basicArrayListUtil
   MESSAGE initFields_FeaturedResourceRelat_be035423f9 METHOD jm1()
   MESSAGE jinit_FeaturedResourceRelativeRe_93c0b5c751 METHOD jm2()
   MESSAGE getRelativeRelationshipList_2 METHOD jm3(l_resource, l_layer)
   METHOD duplicate_2(l_list, l_layer)
ENDCLASS

CREATE CLASS FeaturedResourceRelativeRelationshipFactory_jstatics
   VAR f_INSTANCE
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION FeaturedResourceRelativeRelationshipFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FeaturedResourceRelativeRelationshipFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FeaturedResourceRelativeRelationshipFactory_jstatics
    ::f_INSTANCE := FeaturedResourceRelativeRelationshipFactory():jinit_FeaturedResourceRelativeRe_93c0b5c751()
   RETURN Self

METHOD jm1() CLASS FeaturedResourceRelativeRelationshipFactory
   FeaturedResourceRelativeRelationshipFactory_jcls()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS FeaturedResourceRelativeRelationshipFactory
   ::FeaturedResourceFactory:jinit_FeaturedResourceFactory_0()
   ::initFields_FeaturedResourceRelat_be035423f9()
   RETURN Self

    
METHOD jm1() CLASS FeaturedResourceRelativeRelationshipFactory_jstatics
        RETURN FeaturedResourceRelativeRelationshipFactory_jcls():f_INSTANCE

    
METHOD jm3(l_resource, l_layer) CLASS FeaturedResourceRelativeRelationshipFactory
   LOCAL l_featureReleaseList, l_size, l_index, jvforN69850, l_featureInterface, l_list
        l_featureReleaseList := ::getList_0()
        l_size := ::getList_0():size_0()
        l_index := 0
        jvforN69850 := .T.
        DO WHILE IIF( jvforN69850, ( jvforN69850 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_featureInterface := l_featureReleaseList:f_objectArray[ l_index + 1 ]
            IF l_featureInterface:isFeature_0()
                l_list := l_featureInterface:getResourceRelativeRelationshipList_1( l_resource )
                IF ( ! JR_Eq( l_list, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
                    RETURN ::duplicate_2( l_list, l_layer )
                ENDIF
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"Not available for current feature selection or Resource: " ):append_1( l_resource ):toString_0() ) ) )

    
METHOD duplicate_2(l_list, l_layer) CLASS FeaturedResourceRelativeRelationshipFactory
   LOCAL l_pointFactory, l_newList, l_size, l_index, jvforN70443, l_relativeRelationship
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_newList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_list:size_0()
        l_index := 0
        jvforN70443 := .T.
        DO WHILE IIF( jvforN70443, ( jvforN70443 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_relativeRelationship := l_list:f_objectArray[ l_index + 1 ]
            l_newList:add_1( RelativeLayerRelationship():jinit_RelativeLayerRelationship_3( l_layer, l_pointFactory:createXY_2( l_relativeRelationship:getX_0(), l_relativeRelationship:getY_0() ), BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() ) )
        ENDDO
        RETURN l_newList



