// Generated Code Do Not Modify
// package org.allbinary.animation
#include "hbclass.ch"

CREATE CLASS FeaturedAnimationInterfaceFactor_df43ec86f3 INHERIT FeaturedResourceFactory
   MESSAGE initFields_FeaturedAnimationInte_bfa884dbc7 METHOD jm1()
   MESSAGE jinit_FeaturedAnimationInterface_dd7bce7a5f METHOD jm2()
   METHOD getRectangle_1(l_resource)
   METHOD getRectangleXY_3(l_resource, l_x, l_y)
   METHOD getProcedural_1(l_resource)
   METHOD get_1(l_resource)
   MESSAGE getBasicAnimationInterfaceFactoryInstance_1 METHOD jm3(l_resource)
ENDCLASS

CREATE CLASS FeaturedAnimationInterfaceFactor_df43ec86f3_jstatics
   VAR f_INSTANCE
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION FeaturedAnimationInterfaceFactor_df43ec86f3_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FeaturedAnimationInterfaceFactor_df43ec86f3_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FeaturedAnimationInterfaceFactor_df43ec86f3_jstatics
    ::f_INSTANCE := FeaturedAnimationInterfaceFactor_df43ec86f3():jinit_FeaturedAnimationInterface_dd7bce7a5f()
   RETURN Self

METHOD jm1() CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
   FeaturedAnimationInterfaceFactor_df43ec86f3_jcls()
   RETURN Self

    
METHOD jm2() CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
   ::FeaturedResourceFactory:jinit_FeaturedResourceFactory_0()
   ::initFields_FeaturedAnimationInte_bfa884dbc7()
   RETURN Self

    
METHOD jm1() CLASS FeaturedAnimationInterfaceFactor_df43ec86f3_jstatics
        RETURN FeaturedAnimationInterfaceFactor_df43ec86f3_jcls():f_INSTANCE

    
METHOD getRectangle_1(l_resource) CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
        RETURN ::getRectangleXY_3( l_resource, 0, 0 )

    
METHOD getRectangleXY_3(l_resource, l_x, l_y) CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
   LOCAL l_pointFactory, l_list, l_scale, l_size, l_index, jvforN69189, l_featureInterface, l_rectangle
        l_pointFactory := PointFactory_jcls():getInstance_0()
        l_list := ::getList_0()
        l_scale := GameConfigurationCentral_jcls():getInstance_0():f_SCALE:getValue_0():intValue_0()
        l_size := ::getList_0():size_0()
        l_index := 0
        jvforN69189 := .T.
        DO WHILE IIF( jvforN69189, ( jvforN69189 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_featureInterface := l_list:f_objectArray[ l_index + 1 ]
            IF l_featureInterface:isFeature_0()
                l_rectangle := l_featureInterface:getRectangle_1( l_resource )
                IF ( ! JR_Eq( l_rectangle, RectangleFactory_jcls():f_SINGLETON ) )
                    RETURN Rectangle():jinit_Rectangle_3( l_pointFactory:createXY_2( l_x, l_y ), (hb_bitShift( (JR_I32( l_rectangle:getWidth_0() * l_scale )), - hb_bitAnd( 1, 31 ) )), (hb_bitShift( (JR_I32( l_rectangle:getHeight_0() * l_scale )), - hb_bitAnd( 1, 31 ) )) )
                ENDIF
            ENDIF
        ENDDO
        Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"No rectangle available for current feature selection or Resource: " ):append_1( l_resource ):toString_0() ) ) )

    
METHOD getProcedural_1(l_resource) CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
        RETURN ::getBasicAnimationInterfaceFactoryInstance_1( l_resource )

    
METHOD get_1(l_resource) CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
        RETURN ::getBasicAnimationInterfaceFactoryInstance_1( l_resource )

    
METHOD jm3(l_resource) CLASS FeaturedAnimationInterfaceFactor_df43ec86f3
   LOCAL l_list, l_resourceTypeAvailableList, l_size, l_featureInterface, l_animationInterfaceFactoryInterface, l_index, jvforN70184, l_NO_ANIMATION_AVAILABLE_FROM, l_FOR_FACTORIES, l_FOR_RESOURCE, l_HAS_KEY, l_RESOURCES_LABEL, l_stringBuffer, l_size2, jvforN71429, jvforN71670, jvforN70548, l_result
        l_list := ::getList_0()
        l_resourceTypeAvailableList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := ::getList_0():size_0()
        l_featureInterface := NIL
        l_animationInterfaceFactoryInterface := NIL
        l_index := 0
        jvforN70184 := .T.
        DO WHILE IIF( jvforN70184, ( jvforN70184 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_featureInterface := l_list:f_objectArray[ l_index + 1 ]
            IF l_featureInterface:isFeature_0()
                l_resourceTypeAvailableList:add_1( l_featureInterface )
                l_animationInterfaceFactoryInterface := l_featureInterface:getBasicAnimationInterfaceFactoryInstance_1( l_resource )
                IF ( ! JR_Eq( l_animationInterfaceFactoryInterface, NullAnimationFactory_jcls():f_NULL_NOT_FOR_USE_ANIMATION_FACTORY ) )
                    RETURN l_animationInterfaceFactoryInterface
                ENDIF
            ENDIF
        ENDDO
        IF ( l_resourceTypeAvailableList:size_0() > 0 )
            l_NO_ANIMATION_AVAILABLE_FROM := e"No animation available from: "
            l_FOR_FACTORIES := e" factories: "
            l_FOR_RESOURCE := e" for Resource: "
            l_HAS_KEY := e" has: "
            l_RESOURCES_LABEL := e" resources "
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( l_NO_ANIMATION_AVAILABLE_FROM )
            l_stringBuffer:appendint_1( l_resourceTypeAvailableList:size_0() )
            l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_FORWARD_SLASH )
            l_stringBuffer:appendint_1( l_size )
            l_stringBuffer:append_1( l_FOR_FACTORIES )
            l_size2 := l_resourceTypeAvailableList:size_0()
            l_index := 0
            jvforN71429 := .T.
            DO WHILE IIF( jvforN71429, ( jvforN71429 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
                l_stringBuffer:append_1( l_resourceTypeAvailableList:get_1( l_index ):toString_0() )
                l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_COMMA_SEP )
            ENDDO
            l_stringBuffer:append_1( l_FOR_RESOURCE )
            l_stringBuffer:append_1( l_resource )
            l_index := 0
            jvforN71670 := .T.
            DO WHILE IIF( jvforN71670, ( jvforN71670 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_NEW_LINE )
                l_featureInterface := l_list:f_objectArray[ l_index + 1 ]
                IF l_featureInterface:isFeature_0()
                    l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( l_featureInterface ) )
                    l_stringBuffer:append_1( l_HAS_KEY )
                    l_stringBuffer:appendint_1( l_featureInterface:getHashtable_0():size_0() )
                    l_stringBuffer:append_1( l_RESOURCES_LABEL )
                ENDIF
            ENDDO
            Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:toString_0() ) ) )
        ELSE
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_index := 0
            jvforN70548 := .T.
            DO WHILE IIF( jvforN70548, ( jvforN70548 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_featureInterface := l_list:f_objectArray[ l_index + 1 ]
                l_stringBuffer:append_1( l_featureInterface:toString_0() )
                l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_SPACE )
            ENDDO
            l_result := l_stringBuffer:toString_0()
            l_stringBuffer:delete_2( 0, l_stringBuffer:length_0() )
            Break( JR_Throwable( Exception():jinit_Exception_1( l_stringBuffer:append_1( e"No feature resource type available for Resource: " ):append_1( l_resource ):append_1( e" Resource Factories Available: " ):append_1( l_result ):toString_0() ) ) )
        ENDIF
    RETURN NIL



