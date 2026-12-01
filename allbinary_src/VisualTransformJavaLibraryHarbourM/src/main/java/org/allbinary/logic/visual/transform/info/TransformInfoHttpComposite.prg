// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpComposite INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_transformInfoInterface
   MESSAGE initFields_TransformInfoHttpComposite METHOD jm1()
   METHOD jinit_TransformInfoHttpComposite_1(l_transformInfoInterface)
   METHOD getTransformInfoInterface_0()
   METHOD getWeblisketSession_0()
   METHOD getPageContext_0()
   METHOD getPropertiesHashMap_0()
ENDCLASS

CREATE CLASS TransformInfoHttpComposite_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpComposite_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoHttpComposite
   TransformInfoHttpComposite_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoHttpComposite_1(l_transformInfoInterface) CLASS TransformInfoHttpComposite
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoHttpComposite()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        Self:f_transformInfoInterface := l_transformInfoInterface
   RETURN Self

    
METHOD getTransformInfoInterface_0() CLASS TransformInfoHttpComposite
        RETURN Self:f_transformInfoInterface

    
METHOD getWeblisketSession_0() CLASS TransformInfoHttpComposite
        RETURN WeblisketSession():jinit_WeblisketSession_2( ::getPropertiesHashMap_0(), ::getPageContext_0() )

    
METHOD getPageContext_0() CLASS TransformInfoHttpComposite
        RETURN Self:f_transformInfoInterface:getPageContext_0()

    
METHOD getPropertiesHashMap_0() CLASS TransformInfoHttpComposite
        RETURN Self:f_transformInfoInterface:getPropertiesHashMap_0()



