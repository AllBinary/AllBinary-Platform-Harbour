// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS InGameFeatureChoiceGroups INHERIT JObject
   VAR f_hashtable
   METHOD initFields_InGameFeatureChoiceGroups()
   METHOD jinit_InGameFeatureChoiceGroups_0()
   METHOD get_0()
   METHOD add_2(l_name, l_list)
ENDCLASS

CREATE CLASS InGameFeatureChoiceGroups_jstatics
   VAR f_gameFeatureChoiceGroupsExclusive
   VAR f_gameFeatureChoiceGroupsMultiple
   METHOD jclinit()
   METHOD getExclusiveInstance_0()
   METHOD getMultipleInstance_0()
ENDCLASS

FUNCTION InGameFeatureChoiceGroups_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InGameFeatureChoiceGroups_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InGameFeatureChoiceGroups_jstatics
    ::f_gameFeatureChoiceGroupsExclusive := InGameFeatureChoiceGroups():jinit_InGameFeatureChoiceGroups_0()
    ::f_gameFeatureChoiceGroupsMultiple := InGameFeatureChoiceGroups():jinit_InGameFeatureChoiceGroups_0()
   RETURN Self

METHOD initFields_InGameFeatureChoiceGroups() CLASS InGameFeatureChoiceGroups
   InGameFeatureChoiceGroups_jcls()
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD jinit_InGameFeatureChoiceGroups_0() CLASS InGameFeatureChoiceGroups
   ::JObject:jinit_JObject_0()
   ::initFields_InGameFeatureChoiceGroups()
   RETURN Self

    
METHOD getExclusiveInstance_0() CLASS InGameFeatureChoiceGroups_jstatics
        RETURN InGameFeatureChoiceGroups_jcls():f_gameFeatureChoiceGroupsExclusive

    
METHOD getMultipleInstance_0() CLASS InGameFeatureChoiceGroups_jstatics
        RETURN InGameFeatureChoiceGroups_jcls():f_gameFeatureChoiceGroupsMultiple

    
METHOD get_0() CLASS InGameFeatureChoiceGroups
        RETURN Self:f_hashtable

    
METHOD add_2(l_name, l_list) CLASS InGameFeatureChoiceGroups
        Self:f_hashtable:put_2( l_name, l_list )
    RETURN NIL



