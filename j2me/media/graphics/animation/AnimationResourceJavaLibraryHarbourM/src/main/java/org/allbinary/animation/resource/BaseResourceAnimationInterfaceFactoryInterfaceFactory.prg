// Generated Code Do Not Modify
// package org.allbinary.animation.resource
#include "hbclass.ch"

CREATE CLASS BaseResourceAnimationInterfaceFa_be522256c2 INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_hashtable
   VAR f_rectangleHashtable
   VAR f_rectangleArrayOfArraysHashtable
   VAR f_name
   VAR f_initialized INIT .F.
   MESSAGE initFields_BaseResourceAnimation_2f561c2196 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BaseResourceAnimationInter_34f2e8dcf2 METHOD jm2(l_name, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable)
   METHOD getName_0()
   METHOD init_1(l_level)
   METHOD initImageCache_2(l_imageCache, l_level)
   METHOD add_2(l_resource, l_animationInterfaceFactoryInterface)
   MESSAGE getBasicAnimationInterfaceFactoryInstance_1 METHOD jm3(l_resource)
   METHOD getRectangle_1(l_resource)
   METHOD addRectangle_2(l_resource, l_rectangle)
   MESSAGE getRectangleArrayOfArrays_1 METHOD jm4(l_resource)
   MESSAGE addRectangleArrayOfArrays_2 METHOD jm5(l_resource, l_rectangleArrayOfArrays)
   METHOD isFeature_0()
   METHOD isLoadingLevel_1(l_level)
   METHOD toString_0()
   METHOD getHashtable_0()
   MESSAGE getRectangleHashtable_0 METHOD jm6()
   MESSAGE getRectangleArrayOfArraysHashtable_0 METHOD jm7()
   METHOD setInitialized_1(l_initialized)
   METHOD isInitialized_0()
ENDCLASS

CREATE CLASS BaseResourceAnimationInterfaceFa_be522256c2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BaseResourceAnimationInterfaceFa_be522256c2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseResourceAnimationInterfaceFa_be522256c2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseResourceAnimationInterfaceFa_be522256c2_jstatics
   RETURN Self

METHOD jm1() CLASS BaseResourceAnimationInterfaceFa_be522256c2
   BaseResourceAnimationInterfaceFa_be522256c2_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BaseResourceAnimationInterfaceFa_be522256c2
   RETURN " FeatureResourceAnimationInterfaceFactoryInterface " + ::JObject:jifaces()

    
METHOD jm2(l_name, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable) CLASS BaseResourceAnimationInterfaceFa_be522256c2
   ::JObject:jinit_JObject_0()
   ::initFields_BaseResourceAnimation_2f561c2196()
        Self:f_hashtable := l_hashtable
        Self:f_rectangleHashtable := l_rectangleHashtable
        Self:f_rectangleArrayOfArraysHashtable := l_rectangleArrayHashtable
        Self:f_name := l_name
   RETURN Self

    
METHOD getName_0() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN Self:f_name

    
METHOD init_1(l_level) CLASS BaseResourceAnimationInterfaceFa_be522256c2
   LOCAL l_commonStrings
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"Available List of Animations: " ):append_1( Self:f_hashtable:toString_0() ):toString_0(), Self, l_commonStrings:f_INIT )
        ::setInitialized_1( .T. )
    RETURN NIL

    
METHOD initImageCache_2(l_imageCache, l_level) CLASS BaseResourceAnimationInterfaceFa_be522256c2
    RETURN NIL

    
METHOD add_2(l_resource, l_animationInterfaceFactoryInterface) CLASS BaseResourceAnimationInterfaceFa_be522256c2
        IF Self:f_hashtable:containsKey_1( l_resource )
            Break( JR_Throwable( Exception():jinit_Exception_1( StringMaker():jinit_StringMaker_0():append_1( e"Resource Already Created: " ):append_1( l_resource ):toString_0() ) ) )
        ENDIF
        Self:f_hashtable:put_2( l_resource, l_animationInterfaceFactoryInterface )
    RETURN NIL

    
METHOD jm3(l_resource) CLASS BaseResourceAnimationInterfaceFa_be522256c2
   LOCAL l_basicAnimationInterfaceFactory_dd2c046440
        l_basicAnimationInterfaceFactory_dd2c046440 := Self:f_hashtable:get_1( l_resource )
        IF ( l_basicAnimationInterfaceFactory_dd2c046440 == NIL )
            RETURN NullAnimationFactory_jcls():f_NULL_NOT_FOR_USE_ANIMATION_FACTORY
        ENDIF
        RETURN l_basicAnimationInterfaceFactory_dd2c046440

    
METHOD getRectangle_1(l_resource) CLASS BaseResourceAnimationInterfaceFa_be522256c2
   LOCAL l_rectangleCanBeNull
        l_rectangleCanBeNull := Self:f_rectangleHashtable:get_1( l_resource )
        IF ( l_rectangleCanBeNull == NIL )
            RETURN RectangleFactory_jcls():f_SINGLETON
        ENDIF
        RETURN l_rectangleCanBeNull

    
METHOD addRectangle_2(l_resource, l_rectangle) CLASS BaseResourceAnimationInterfaceFa_be522256c2
        Self:f_rectangleHashtable:put_2( l_resource, l_rectangle )
    RETURN NIL

    
METHOD jm4(l_resource) CLASS BaseResourceAnimationInterfaceFa_be522256c2
   LOCAL l_valueCanBeNull, l_rectangleArrayOfArrays
        l_valueCanBeNull := Self:f_rectangleArrayOfArraysHashtable:get_1( l_resource )
        IF ( l_valueCanBeNull != NIL )
            l_rectangleArrayOfArrays := l_valueCanBeNull
            RETURN l_rectangleArrayOfArrays
        ELSE
            RETURN RectangleFactory_jcls():f_ARRAY_OF_ARRAYS
        ENDIF
    RETURN NIL

    
METHOD jm5(l_resource, l_rectangleArrayOfArrays) CLASS BaseResourceAnimationInterfaceFa_be522256c2
        Self:f_rectangleArrayOfArraysHashtable:put_2( l_resource, l_rectangleArrayOfArrays )
    RETURN NIL

    
METHOD isFeature_0() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN .F.

    
METHOD isLoadingLevel_1(l_level) CLASS BaseResourceAnimationInterfaceFa_be522256c2
   LOCAL l_resourceLoadingLevelFactory
        l_resourceLoadingLevelFactory := ResourceLoadingLevelFactory_jcls():getInstance_0()
        IF ( l_level == l_resourceLoadingLevelFactory:f_LOAD_ALL:getLevel_0() )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD toString_0() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN StringMaker():jinit_StringMaker_0():append_1( JR_GetClass( Self ):getName_0() ):append_1( CommonSeps_jcls():getInstance_0():f_SEMICOLON ):append_1( CommonSeps_jcls():getInstance_0():f_SPACE ):append_1( Self:f_name ):toString_0()

    
METHOD getHashtable_0() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN Self:f_hashtable

    
METHOD jm6() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN Self:f_rectangleHashtable

    
METHOD jm7() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN Self:f_rectangleArrayOfArraysHashtable

    
METHOD setInitialized_1(l_initialized) CLASS BaseResourceAnimationInterfaceFa_be522256c2
        Self:f_initialized := l_initialized
    RETURN NIL

    
METHOD isInitialized_0() CLASS BaseResourceAnimationInterfaceFa_be522256c2
        RETURN Self:f_initialized



