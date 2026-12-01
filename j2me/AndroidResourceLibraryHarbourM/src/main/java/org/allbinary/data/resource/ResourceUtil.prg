// Generated Code Do Not Modify
// package org.allbinary.data.resource
#include "hbclass.ch"

CREATE CLASS ResourceUtil INHERIT JObject
   VAR f_logUtil
   VAR f_context
   VAR f_resources
   VAR f_hashMap
   METHOD initFields_ResourceUtil()
   METHOD jinit_ResourceUtil_0()
   METHOD setLoadingPaths_2(l_path, l_ext)
   METHOD getContext_0()
   METHOD setContextFromActivity_1(l_activity)
   METHOD setContext_1(l_aContext)
   METHOD getResourceId_1(l_resource)
   METHOD addResource_2(l_resource, l_value)
   METHOD containsDuplicate_2(l_resource, l_value)
   METHOD setResources_1(l_resources)
   METHOD getResourceAsStream_1(l_resource)
ENDCLASS

CREATE CLASS ResourceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ResourceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceUtil_jstatics
    ::f_instance := ResourceUtil():jinit_ResourceUtil_0()
   RETURN Self

METHOD initFields_ResourceUtil() CLASS ResourceUtil
   ResourceUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_context := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_resources := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashtable_0()
   RETURN Self

    
METHOD getInstance_0() CLASS ResourceUtil_jstatics
        RETURN ResourceUtil_jcls():f_instance

    
METHOD jinit_ResourceUtil_0() CLASS ResourceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ResourceUtil()
   RETURN Self

    
METHOD setLoadingPaths_2(l_path, l_ext) CLASS ResourceUtil
        Self:f_logUtil:putF_3( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED, Self, e"setLoadingPaths" )
    RETURN NIL

    
METHOD getContext_0() CLASS ResourceUtil
        RETURN Self:f_context

    
METHOD setContextFromActivity_1(l_activity) CLASS ResourceUtil
        Self:f_context := l_activity
    RETURN NIL

    
METHOD setContext_1(l_aContext) CLASS ResourceUtil
        Self:f_context := l_aContext
    RETURN NIL

    
METHOD getResourceId_1(l_resource) CLASS ResourceUtil
   LOCAL l_value
        l_value := Self:f_hashMap:get_1( l_resource )
        IF ( ! JR_Eq( DebugFactory_jcls():getInstance_0(), NoDebug_jcls():getInstance_0() ) )
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_resource ):append_1( CommonSeps_jcls():getInstance_0():f_COLON ):append_1( l_value:toString_0() ):toString_0(), Self, e"getResourceId" )
        ENDIF
        RETURN l_value

    
METHOD addResource_2(l_resource, l_value) CLASS ResourceUtil
        IF ( ! JR_Eq( DebugFactory_jcls():getInstance_0(), NoDebug_jcls():getInstance_0() ) )
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( l_resource ):append_1( CommonSeps_jcls():getInstance_0():f_COLON ):append_1( l_value:toString_0() ):toString_0(), Self, e"addResource" )
            IF ::containsDuplicate_2( l_resource, l_value )
                ForcedLogUtil_jcls():log_2( StringMaker():jinit_StringMaker_0():append_1( e"Found Duplicate Resource: " ):append_1( l_resource ):toString_0(), Self )
            ENDIF
        ENDIF
        Self:f_hashMap:put_2( l_resource, l_value )
    RETURN NIL

    
METHOD containsDuplicate_2(l_resource, l_value) CLASS ResourceUtil
   LOCAL l_objectArray, l_index, l_integer
        l_objectArray := HashtableUtil_jcls():getInstance_0():getKeysAsArray_1( Self:f_hashMap )
        l_index := Len( l_objectArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_integer := Self:f_hashMap:get_1( l_objectArray[ l_index + 1 ] )
            IF ( ! JR_Eq( l_resource, l_objectArray[ l_index + 1 ] ) )
                IF ( ! JR_Eq( l_value, l_integer ) )
                    IF ( l_value:intValue_0() == l_integer:intValue_0() )
                        RETURN .T.
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        RETURN .F.

    
METHOD setResources_1(l_resources) CLASS ResourceUtil
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Resource Loader: " ):append_1( JR_GetClass( l_resources ):getName_0() ):toString_0(), Self, e"setResources" )
        Self:f_resources := l_resources
    RETURN NIL

    
METHOD getResourceAsStream_1(l_resource) CLASS ResourceUtil
   LOCAL l_integer, l_id, l_resources, l_inputStream
        l_integer := Self:f_hashMap:get_1( l_resource )
        l_id := l_integer:intValue_0()
        l_resources := (Self:f_resources)
        l_inputStream := l_resources:openRawResource_1( l_id )
        IF ( l_inputStream != NIL )
            RETURN l_inputStream
        ENDIF
        RETURN l_inputStream



