// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.util
#include "hbclass.ch"

CREATE CLASS TransformTemplateCustomizerUtil INHERIT JObject
   VAR f_logUtil
   VAR f_CUSTOMIZER_NAME
   VAR f_BODY_VIEWNAMEKEY
   VAR f_TITLE_VIEWNAMEKEY
   VAR f_GLOBALS_NEW
   VAR f_GLOBALS_INSERT
   VAR f_GLOBALS_DELETE
   VAR f_GLOBALS_EDIT
   VAR f_GLOBALS_UPDATE
   MESSAGE initFields_TransformTemplateCustomizerUtil METHOD jm1()
   MESSAGE jinit_TransformTemplateCustomizerUtil_0 METHOD jm2()
   METHOD getPageNameHack_2(l_viewName, l_storeName)
ENDCLASS

CREATE CLASS TransformTemplateCustomizerUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformTemplateCustomizerUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformTemplateCustomizerUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformTemplateCustomizerUtil_jstatics
    ::f_instance := TransformTemplateCustomizerUtil():jinit_TransformTemplateCustomizerUtil_0()
   RETURN Self

METHOD jm1() CLASS TransformTemplateCustomizerUtil
   TransformTemplateCustomizerUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformTemplateCustomizerUtil_jstatics
        RETURN TransformTemplateCustomizerUtil_jcls():f_instance

    
METHOD jm2() CLASS TransformTemplateCustomizerUtil
   LOCAL l_commonStrings, l_SPACE
   ::JObject:jinit_JObject_0()
   ::initFields_TransformTemplateCustomizerUtil()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_SPACE := CommonSeps_jcls():getInstance_0():f_SPACE
        Self:f_CUSTOMIZER_NAME := ( l_SPACE + CustomizerTransformInfoData_jcls():f_NAME )
        Self:f_BODY_VIEWNAMEKEY := ( l_SPACE + BodyData_jcls():getInstance_0():f_VIEWNAMEKEY )
        Self:f_TITLE_VIEWNAMEKEY := ( l_SPACE + TitleData_jcls():getInstance_0():f_VIEWNAMEKEY )
        Self:f_GLOBALS_NEW := ( GLOBALS2_jcls():f_NEW + l_SPACE )
        Self:f_GLOBALS_INSERT := ( l_commonStrings:f_INSERT + l_SPACE )
        Self:f_GLOBALS_DELETE := ( l_commonStrings:f_DELETE_6 + l_SPACE )
        Self:f_GLOBALS_EDIT := ( GLOBALS2_jcls():f_EDIT + l_SPACE )
        Self:f_GLOBALS_UPDATE := ( l_commonStrings:f_UPDATE + l_SPACE )
   RETURN Self

    
METHOD getPageNameHack_2(l_viewName, l_storeName) CLASS TransformTemplateCustomizerUtil
   LOCAL l_SPACE, l_ONE_EMPTY_STRING_ARRAY, l_hashMap, l_replace, l_rootViewName
        l_SPACE := CommonSeps_jcls():getInstance_0():f_SPACE
        l_ONE_EMPTY_STRING_ARRAY := StringUtil_jcls():getInstance_0():f_ONE_EMPTY_STRING_ARRAY
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( { ( l_viewName + l_SPACE ) }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { ( l_storeName + l_SPACE ) }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_CUSTOMIZER_NAME }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_BODY_VIEWNAMEKEY }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_TITLE_VIEWNAMEKEY }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_GLOBALS_NEW }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_GLOBALS_INSERT }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_GLOBALS_DELETE }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_GLOBALS_EDIT }, l_ONE_EMPTY_STRING_ARRAY )
        l_hashMap:put_2( { Self:f_GLOBALS_UPDATE }, l_ONE_EMPTY_STRING_ARRAY )
        l_replace := NIL
        l_rootViewName := l_replace:all_1( l_viewName )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"RootViewName for ObjectConfig: " + l_rootViewName ), Self, e"getPageNameHack" )
        ENDIF
        RETURN l_rootViewName



