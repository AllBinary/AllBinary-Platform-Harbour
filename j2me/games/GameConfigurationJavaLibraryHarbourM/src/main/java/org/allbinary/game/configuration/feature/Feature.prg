// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS Feature INHERIT JObject
   VAR f_name
   METHOD initFields_Feature()
   METHOD jinit_Feature_1(l_name)
   METHOD toString_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS Feature_jstatics
   VAR f_hashtable
   METHOD jclinit()
   METHOD getInstance_1(l_name)
   METHOD add_2(l_name, l_gameFeature)
ENDCLASS

FUNCTION Feature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Feature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Feature_jstatics
    ::f_hashtable := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

METHOD initFields_Feature() CLASS Feature
   Feature_jcls()
   RETURN Self

    
METHOD jinit_Feature_1(l_name) CLASS Feature
   ::JObject:jinit_JObject_0()
   ::initFields_Feature()
        Self:f_name := l_name
        Feature_jcls():add_2( l_name, Self )
        ChangedGameFeatureListener_jcls():getInstance_0():add_1( Self )
   RETURN Self

    
METHOD getInstance_1(l_name) CLASS Feature_jstatics
        RETURN Feature_jcls():f_hashtable:get_1( l_name )

    
METHOD add_2(l_name, l_gameFeature) CLASS Feature_jstatics
        Feature_jcls():f_hashtable:put_2( l_name, l_gameFeature )
    RETURN NIL

    
METHOD toString_0() CLASS Feature
        RETURN ::getName_0()

    
METHOD getName_0() CLASS Feature
        RETURN Self:f_name



