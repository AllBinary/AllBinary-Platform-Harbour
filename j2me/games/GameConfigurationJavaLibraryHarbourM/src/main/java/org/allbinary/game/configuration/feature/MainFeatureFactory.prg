// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS MainFeatureFactory INHERIT JObject
   VAR f_FULL_SCREEN
   VAR f_TITLE_BAR
   VAR f_STATIC
   VAR f_LOAD_ONDEMAND
   VAR f_LOAD_ALL
   METHOD initFields_MainFeatureFactory()
   METHOD jinit_MainFeatureFactory_0()
ENDCLASS

CREATE CLASS MainFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MainFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MainFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MainFeatureFactory_jstatics
    ::f_instance := MainFeatureFactory():jinit_MainFeatureFactory_0()
   RETURN Self

METHOD initFields_MainFeatureFactory() CLASS MainFeatureFactory
   MainFeatureFactory_jcls()
    ::f_FULL_SCREEN := Feature():jinit_Feature_1( e"Full Screen" )
    ::f_TITLE_BAR := Feature():jinit_Feature_1( e"Title Bar" )
    ::f_STATIC := Feature():jinit_Feature_1( e"Static Dependent Feature" )
    ::f_LOAD_ONDEMAND := Feature():jinit_Feature_1( e"Load OnDemand" )
    ::f_LOAD_ALL := Feature():jinit_Feature_1( e"Load All" )
   RETURN Self

METHOD jinit_MainFeatureFactory_0() CLASS MainFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MainFeatureFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS MainFeatureFactory_jstatics
        RETURN MainFeatureFactory_jcls():f_instance



