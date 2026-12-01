// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS LevelLayersFinder INHERIT JObject
   VAR f_enumerationUtil
   METHOD initFields_LevelLayersFinder()
   METHOD jinit_LevelLayersFinder_0()
   METHOD get_1(l_hashtable)
ENDCLASS

CREATE CLASS LevelLayersFinder_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LevelLayersFinder_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LevelLayersFinder_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LevelLayersFinder_jstatics
    ::f_instance := LevelLayersFinder():jinit_LevelLayersFinder_0()
   RETURN Self

METHOD initFields_LevelLayersFinder() CLASS LevelLayersFinder
   LevelLayersFinder_jcls()
    ::f_enumerationUtil := EnumerationUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_LevelLayersFinder_0() CLASS LevelLayersFinder
   ::JObject:jinit_JObject_0()
   ::initFields_LevelLayersFinder()
   RETURN Self

    
METHOD getInstance_0() CLASS LevelLayersFinder_jstatics
        RETURN LevelLayersFinder_jcls():f_instance

    
METHOD get_1(l_hashtable) CLASS LevelLayersFinder
   LOCAL l_smallIntegerSingletonFactory, l_list, l_enumeration, l_layerHashtableCanBeNull, l_integerCanBeNull, l_cachedIntegerCanBeNull
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory_jcls():getInstance_0()
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_enumeration := l_hashtable:keys_0()
        l_layerHashtableCanBeNull := NIL
        l_integerCanBeNull := NIL
        l_cachedIntegerCanBeNull := NIL
        DO WHILE Self:f_enumerationUtil:hasMoreElements_1( l_enumeration )
            l_layerHashtableCanBeNull := l_hashtable:get_1( Self:f_enumerationUtil:nextElement_1( l_enumeration ) )
            l_integerCanBeNull := l_layerHashtableCanBeNull:get_1( Layer_jcls():f_ID )
            l_cachedIntegerCanBeNull := l_smallIntegerSingletonFactory:getAt_1( l_integerCanBeNull:intValue_0() )
            IF ( ! l_list:contains_1( l_cachedIntegerCanBeNull ) )
                l_list:add_1( l_cachedIntegerCanBeNull )
            ENDIF
        ENDDO
        RETURN l_list



