// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS ResourceRelativeRelationshipFactory INHERIT JObject
   VAR f_basicArrayListUtil
   VAR f_hashtable
   VAR f_initialized INIT .F.
   MESSAGE initFields_ResourceRelativeRelat_02263c7e07 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_ResourceRelativeRelationshipFactory_0 METHOD jm2()
   METHOD init_1(l_level)
   MESSAGE getResourceRelativeRelationshipList_1 METHOD jm3(l_resource)
   MESSAGE addResourceRelativeRelationship_2 METHOD jm4(l_resource, l_hardPoint)
   METHOD isLoadingLevel_1(l_level)
   METHOD isFeature_0()
   METHOD setInitialized_1(l_initialized)
   METHOD isInitialized_0()
ENDCLASS

CREATE CLASS ResourceRelativeRelationshipFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResourceRelativeRelationshipFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceRelativeRelationshipFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceRelativeRelationshipFactory_jstatics
   RETURN Self

METHOD jm1() CLASS ResourceRelativeRelationshipFactory
   ResourceRelativeRelationshipFactory_jcls()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD jifaces() CLASS ResourceRelativeRelationshipFactory
   RETURN " ResourceRelativeRelationshipFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS ResourceRelativeRelationshipFactory
   ::JObject:jinit_JObject_0()
   ::initFields_ResourceRelativeRelat_02263c7e07()
   RETURN Self

    
METHOD init_1(l_level) CLASS ResourceRelativeRelationshipFactory
        ::setInitialized_1( .T. )
    RETURN NIL

    
METHOD jm3(l_resource) CLASS ResourceRelativeRelationshipFactory
   LOCAL l_listCanBeNull
        l_listCanBeNull := Self:f_hashtable:get_1( l_resource )
        IF ( l_listCanBeNull == NIL )
            RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
        ENDIF
        RETURN l_listCanBeNull

    
METHOD jm4(l_resource, l_hardPoint) CLASS ResourceRelativeRelationshipFactory
   LOCAL l_list
        l_list := ::getResourceRelativeRelationshipList_1( l_resource )
        IF ( JR_Eq( l_list, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
            l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        ENDIF
        l_list:add_1( l_hardPoint )
        Self:f_hashtable:put_2( l_resource, l_list )
    RETURN NIL

    
METHOD isLoadingLevel_1(l_level) CLASS ResourceRelativeRelationshipFactory
        RETURN .F.

    
METHOD isFeature_0() CLASS ResourceRelativeRelationshipFactory
        RETURN .F.

    
METHOD setInitialized_1(l_initialized) CLASS ResourceRelativeRelationshipFactory
        Self:f_initialized := l_initialized
    RETURN NIL

    
METHOD isInitialized_0() CLASS ResourceRelativeRelationshipFactory
        RETURN Self:f_initialized



