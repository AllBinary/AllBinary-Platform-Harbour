// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.generic.configuration.profile
#include "hbclass.ch"

CREATE CLASS GenericProfileDataWorkerType INHERIT JObject
   VAR f_name
   MESSAGE initFields_GenericProfileDataWorkerType METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_GenericProfileDataWorkerType_1 METHOD jm2(l_name)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD toXmlNode_1(l_document)
   METHOD toString_0()
ENDCLASS

CREATE CLASS GenericProfileDataWorkerType_jstatics
   VAR f_hashMap
   VAR f_SAVED_CAPTURE
   VAR f_SCREEN_CAPTURE
   VAR f_COMPARISON
   VAR f_MOTION
   METHOD jclinit()
   METHOD getInstance_1(l_node)
ENDCLASS

FUNCTION GenericProfileDataWorkerType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericProfileDataWorkerType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericProfileDataWorkerType_jstatics
    ::f_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
    ::f_SAVED_CAPTURE := SavedCaptureGenericProfileDataWorkerType_jcls():f_SAVED_CAPTURE
    ::f_SCREEN_CAPTURE := GenericProfileDataWorkerType():jinit_GenericProfileDataWorkerType_1( ( e"Screen " + InputImageType_jcls():f_CAPTURE:getName_0() ) )
    ::f_COMPARISON := GenericProfileDataWorkerType():jinit_GenericProfileDataWorkerType_1( InputImageType_jcls():f_COMPARISON:getName_0() )
    ::f_MOTION := GenericProfileDataWorkerType():jinit_GenericProfileDataWorkerType_1( InputImageType_jcls():f_MOTION:getName_0() )
   RETURN Self

METHOD jm1() CLASS GenericProfileDataWorkerType
   GenericProfileDataWorkerType_jcls()
   RETURN Self

METHOD jifaces() CLASS GenericProfileDataWorkerType
   RETURN " GenericProfileDataWorkerTypeInterface " + ::JObject:jifaces()

    
METHOD jm2(l_name) CLASS GenericProfileDataWorkerType
   ::JObject:jinit_JObject_0()
   ::initFields_GenericProfileDataWorkerType()
        ::setName_1( l_name )
        GenericProfileDataWorkerType_jcls():f_hashMap:put_2( ::getName_0(), Self )
   RETURN Self

    
METHOD getName_0() CLASS GenericProfileDataWorkerType
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS GenericProfileDataWorkerType
        Self:f_name := l_name
    RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS GenericProfileDataWorkerType
   LOCAL l_node
        l_node := ModDomHelper_jcls():createTextNode_3( l_document, GenericProfileDataWorkerData_jcls():f_NAME, Self:f_name )
        RETURN l_node

    
METHOD toString_0() CLASS GenericProfileDataWorkerType
        RETURN ( e"GenericProfileDataWorkerType: " + ::getName_0() )

    
METHOD getInstance_1(l_node) CLASS GenericProfileDataWorkerType_jstatics
   LOCAL l_name
        l_name := DomNodeHelper_jcls():getTextNodeValue_1( l_node )
        RETURN GenericProfileDataWorkerType_jcls():f_hashMap:get_1( l_name )



