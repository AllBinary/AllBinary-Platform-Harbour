// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS FeatureResourceInitializationUtil INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_FeatureResourceInitializationUtil METHOD jm1()
   MESSAGE jinit_FeatureResourceInitializationUtil_0 METHOD jm2()
   METHOD init_1(l_level)
ENDCLASS

CREATE CLASS FeatureResourceInitializationUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FeatureResourceInitializationUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FeatureResourceInitializationUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FeatureResourceInitializationUtil_jstatics
    ::f_instance := FeatureResourceInitializationUtil():jinit_FeatureResourceInitializationUtil_0()
   RETURN Self

METHOD jm1() CLASS FeatureResourceInitializationUtil
   FeatureResourceInitializationUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS FeatureResourceInitializationUtil
   ::JObject:jinit_JObject_0()
   ::initFields_FeatureResourceInitializationUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS FeatureResourceInitializationUtil_jstatics
        RETURN FeatureResourceInitializationUtil_jcls():f_instance

    
METHOD init_1(l_level) CLASS FeatureResourceInitializationUtil
   LOCAL l_commonStrings, l_featuredResourceFactory
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_commonStrings:f_START, Self, l_commonStrings:f_INIT )
        l_featuredResourceFactory := FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():getInstance_0()
        l_featuredResourceFactory:init_1( l_level )
        FeaturedResourceRelativeRelationshipFactory_jcls():getInstance_0():init_1( l_level )
    RETURN NIL



