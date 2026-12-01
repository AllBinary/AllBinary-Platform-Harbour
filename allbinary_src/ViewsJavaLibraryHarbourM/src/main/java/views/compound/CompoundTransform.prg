// Generated Code Do Not Modify
// package views.compound
#include "hbclass.ch"

CREATE CLASS CompoundTransform INHERIT AbTransformer
   VAR f_logUtil
   VAR f_abeClientInformation
   METHOD initFields_CompoundTransform()
   METHOD jinit_CompoundTransform_1(l_transformInfoInterface)
ENDCLASS

CREATE CLASS CompoundTransform_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompoundTransform_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompoundTransform_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompoundTransform_jstatics
   RETURN Self

METHOD initFields_CompoundTransform() CLASS CompoundTransform
   CompoundTransform_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_abeClientInformation := ServiceClientInformationInterfaceFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_CompoundTransform_1(l_transformInfoInterface) CLASS CompoundTransform
   LOCAL l_objectConfig, l_templateInputStream
        ::AbTransformer:jinit_AbTransformer_1( l_transformInfoInterface )
        ::initFields_CompoundTransform()
        ::setURIResolver_1( StoreUriResolver():jinit_StoreUriResolver_2( ::getTransformInfoInterface_0(), ::getURIResolver_0() ) )
        l_objectConfig := CompoundContextTransformInfoObjectConfig():jinit_CompoundContextTransformIn_025bc83275( Self:f_abeClientInformation, ::getTransformInfoInterface_0(), ::getTransformInfoInterface_0():getObjectConfigInterface_0():toXmlDoc_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"\nObjectConfig: \n" + l_objectConfig:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        l_templateInputStream := l_objectConfig:createInputStream_0()
        ::setInputStream_1( l_templateInputStream )
   RETURN Self



