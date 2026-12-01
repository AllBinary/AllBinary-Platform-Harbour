// Generated Code Do Not Modify
// package org.allbinary.game.configuration.feature
#include "hbclass.ch"

CREATE CLASS InputFeatureFactory INHERIT JObject
   VAR f_REMOVE_DUPLICATE_KEY_PRESSES
   VAR f_INPUT_MAPPING
   VAR f_MULTI_KEY_PRESS
   VAR f_SINGLE_KEY_REPEAT_PRESS
   VAR f_SINGLE_KEY_PRESS
   METHOD initFields_InputFeatureFactory()
   METHOD jinit_InputFeatureFactory_0()
   METHOD isSingleKeyProcessing_0()
ENDCLASS

CREATE CLASS InputFeatureFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputFeatureFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputFeatureFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputFeatureFactory_jstatics
    ::f_instance := InputFeatureFactory():jinit_InputFeatureFactory_0()
   RETURN Self

METHOD initFields_InputFeatureFactory() CLASS InputFeatureFactory
   InputFeatureFactory_jcls()
    ::f_REMOVE_DUPLICATE_KEY_PRESSES := InputFeature():jinit_InputFeature_1( e"Remove Duplicate Key Presses" )
    ::f_INPUT_MAPPING := InputFeature():jinit_InputFeature_1( e"Input Mapping" )
    ::f_MULTI_KEY_PRESS := InputFeature():jinit_InputFeature_1( e"Multi Key Press" )
    ::f_SINGLE_KEY_REPEAT_PRESS := InputFeature():jinit_InputFeature_1( e"Single Key Repeat Press" )
    ::f_SINGLE_KEY_PRESS := InputFeature():jinit_InputFeature_1( e"Single Key Press" )
   RETURN Self

    
METHOD getInstance_0() CLASS InputFeatureFactory_jstatics
        RETURN InputFeatureFactory_jcls():f_instance

    
METHOD jinit_InputFeatureFactory_0() CLASS InputFeatureFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputFeatureFactory()
   RETURN Self

    
METHOD isSingleKeyProcessing_0() CLASS InputFeatureFactory
   LOCAL l_features
        l_features := Features_jcls():getInstance_0()
        IF ( l_features:isFeature_1( Self:f_SINGLE_KEY_REPEAT_PRESS ) .OR. l_features:isFeature_1( Self:f_SINGLE_KEY_PRESS ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL



