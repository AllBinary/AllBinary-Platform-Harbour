// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS GameFeatureChoiceGroups INHERIT JObject
   VAR f_hashtable
   METHOD initFields_GameFeatureChoiceGroups()
   METHOD jinit_GameFeatureChoiceGroups_0()
   METHOD get_0()
   METHOD add_2(l_name, l_list)
ENDCLASS

CREATE CLASS GameFeatureChoiceGroups_jstatics
   VAR f_gameFeatureChoiceGroupsExclusive
   VAR f_gameFeatureChoiceGroupsMultiple
   METHOD jclinit()
   METHOD getExclusiveInstance_0()
   METHOD getMultipleInstance_0()
ENDCLASS

FUNCTION GameFeatureChoiceGroups_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameFeatureChoiceGroups_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameFeatureChoiceGroups_jstatics
    ::f_gameFeatureChoiceGroupsExclusive := GameFeatureChoiceGroups():jinit_GameFeatureChoiceGroups_0()
    ::f_gameFeatureChoiceGroupsMultiple := GameFeatureChoiceGroups():jinit_GameFeatureChoiceGroups_0()
   RETURN Self

METHOD initFields_GameFeatureChoiceGroups() CLASS GameFeatureChoiceGroups
   GameFeatureChoiceGroups_jcls()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD jinit_GameFeatureChoiceGroups_0() CLASS GameFeatureChoiceGroups
   ::JObject:jinit_JObject_0()
   ::initFields_GameFeatureChoiceGroups()
   RETURN Self

    
METHOD getExclusiveInstance_0() CLASS GameFeatureChoiceGroups_jstatics
        RETURN GameFeatureChoiceGroups_jcls():f_gameFeatureChoiceGroupsExclusive

    
METHOD getMultipleInstance_0() CLASS GameFeatureChoiceGroups_jstatics
        RETURN GameFeatureChoiceGroups_jcls():f_gameFeatureChoiceGroupsMultiple

    
METHOD get_0() CLASS GameFeatureChoiceGroups
        RETURN Self:f_hashtable

    
METHOD add_2(l_name, l_list) CLASS GameFeatureChoiceGroups
        Self:f_hashtable:put_2( l_name, l_list )
    RETURN NIL



