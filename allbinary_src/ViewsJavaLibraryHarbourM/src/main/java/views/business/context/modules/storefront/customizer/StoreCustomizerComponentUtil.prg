// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer
#include "hbclass.ch"

CREATE CLASS StoreCustomizerComponentUtil INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_StoreCustomizerComponentUtil METHOD jm1()
   MESSAGE jinit_StoreCustomizerComponentUtil_0 METHOD jm2()
   METHOD generate_2(l_abeClientInformation, l_transformInfoInterface)
   METHOD generate_3(l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModifiedVector)
ENDCLASS

CREATE CLASS StoreCustomizerComponentUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreCustomizerComponentUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreCustomizerComponentUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreCustomizerComponentUtil_jstatics
    ::f_instance := StoreCustomizerComponentUtil():jinit_StoreCustomizerComponentUtil_0()
   RETURN Self

METHOD jm1() CLASS StoreCustomizerComponentUtil
   StoreCustomizerComponentUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreCustomizerComponentUtil_jstatics
        RETURN StoreCustomizerComponentUtil_jcls():f_instance

    
METHOD jm2() CLASS StoreCustomizerComponentUtil
   ::JObject:jinit_JObject_0()
   ::initFields_StoreCustomizerComponentUtil()
   RETURN Self

    
METHOD generate_2(l_abeClientInformation, l_transformInfoInterface) CLASS StoreCustomizerComponentUtil
   LOCAL l_customizerUtil, l_allCustomizedViews, l_size, l_index, jvforN70563, l_nextTransformInfoInterface, l_allViewsToBeModified
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Generating Modified Views For: " + l_transformInfoInterface:getName_0() ), Self, e"generateModifiedViews()" )
        ENDIF
        l_customizerUtil := CustomizerUtil_jcls():getInstance_0()
        l_allCustomizedViews := l_customizerUtil:getTransformInfoObjectConfigGrou_73ead2d6bb( l_transformInfoInterface )
        l_size := l_allCustomizedViews:size_0()
        l_index := 0
        jvforN70563 := .T.
        DO WHILE IIF( jvforN70563, ( jvforN70563 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextTransformInfoInterface := l_allCustomizedViews:get_1( l_index )
            l_allViewsToBeModified := l_customizerUtil:getTransformInfoObjectConfigComp_03fb84e99d( l_transformInfoInterface, l_nextTransformInfoInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"View or component that was modified by a Customizer: " + l_nextTransformInfoInterface:getName_0() ), Self, e"generateModifiedViews()" )
            ENDIF
            ::generate_3( l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModified )
        ENDDO
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD generate_3(l_abeClientInformation, l_transformInfoInterface, l_allViewsToBeModifiedVector) CLASS StoreCustomizerComponentUtil
   LOCAL l_customizerUtil, l_size, l_index, jvforN71141, l_nextTransformInfoInterface, l_specifiedTransformInfoInterface
        l_customizerUtil := CustomizerUtil_jcls():getInstance_0()
        l_size := l_allViewsToBeModifiedVector:size_0()
        l_index := 0
        jvforN71141 := .T.
        DO WHILE IIF( jvforN71141, ( jvforN71141 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextTransformInfoInterface := l_allViewsToBeModifiedVector:get_1( l_index )
            l_specifiedTransformInfoInterface := l_customizerUtil:getTransformInfoInterfaceToCustomize_2( l_transformInfoInterface, l_nextTransformInfoInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Retrieved: " + l_specifiedTransformInfoInterface:getName_0() ), Self, e"generateModifiedViews()" )
            ENDIF
            TransformGeneratorUtil_jcls():getInstance_0():generate_3( l_abeClientInformation, l_nextTransformInfoInterface, l_specifiedTransformInfoInterface )
        ENDDO
    RETURN NIL



