// Generated Code Do Not Modify
// package org.allbinary.image
#include "hbclass.ch"

CREATE CLASS ChoiceGroupImageUtil INHERIT JObject
   METHOD initFields_ChoiceGroupImageUtil()
   METHOD jinit_ChoiceGroupImageUtil_0()
   METHOD init_0()
   METHOD update_1_GL(l_gl)
   METHOD update_1_Graphics(l_graphics)
   METHOD update_1(a1)
ENDCLASS

CREATE CLASS ChoiceGroupImageUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ChoiceGroupImageUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ChoiceGroupImageUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ChoiceGroupImageUtil_jstatics
    ::f_instance := ChoiceGroupImageUtil():jinit_ChoiceGroupImageUtil_0()
   RETURN Self

METHOD initFields_ChoiceGroupImageUtil() CLASS ChoiceGroupImageUtil
   ChoiceGroupImageUtil_jcls()
   RETURN Self

METHOD jinit_ChoiceGroupImageUtil_0() CLASS ChoiceGroupImageUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ChoiceGroupImageUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ChoiceGroupImageUtil_jstatics
        RETURN ChoiceGroupImageUtil_jcls():f_instance

    
METHOD init_0() CLASS ChoiceGroupImageUtil
   LOCAL l_features, l_choiceGroupFactory, l_imageArray, l_preResourceImageUtil, l_size, l_index, jvforN71881
        l_features := Features_jcls():getInstance_0()
        l_choiceGroupFactory := ChoiceGroupImageFactory_jcls():getInstance_0()
        l_imageArray := l_choiceGroupFactory:getImageArray_0()
        IF l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            l_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
            l_size := Len( l_imageArray )
            l_index := 0
            jvforN71881 := .T.
            DO WHILE IIF( jvforN71881, ( jvforN71881 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_imageArray[ l_index + 1 ] := l_preResourceImageUtil:encapsulate_1( l_imageArray[ l_index + 1 ] )
            ENDDO
            l_choiceGroupFactory:init_1( l_imageArray )
        ENDIF
    RETURN NIL

    
METHOD update_1_GL(l_gl) CLASS ChoiceGroupImageUtil
   LOCAL l_features, l_choiceGroupFactory, l_imageArray, l_preResourceImageUtil, l_size, l_index, jvforN72385
        l_features := Features_jcls():getInstance_0()
        l_choiceGroupFactory := ChoiceGroupImageFactory_jcls():getInstance_0()
        l_imageArray := l_choiceGroupFactory:getImageArray_0()
        IF l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            l_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
            l_size := Len( l_imageArray )
            l_index := 0
            jvforN72385 := .T.
            DO WHILE IIF( jvforN72385, ( jvforN72385 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_preResourceImageUtil:updateGL_2( l_gl, l_imageArray[ l_index + 1 ] )
            ENDDO
        ENDIF
        l_choiceGroupFactory:init_1( l_imageArray )
    RETURN NIL

    
METHOD update_1_Graphics(l_graphics) CLASS ChoiceGroupImageUtil
   LOCAL l_features, l_choiceGroupFactory, l_imageArray, l_preResourceImageUtil, l_size, l_index, jvforN72892
        l_features := Features_jcls():getInstance_0()
        l_choiceGroupFactory := ChoiceGroupImageFactory_jcls():getInstance_0()
        l_imageArray := l_choiceGroupFactory:getImageArray_0()
        IF l_features:isDefault_1( OpenGLFeatureFactory_jcls():getInstance_0():f_OPENGL )
            l_preResourceImageUtil := PreResourceImageUtil_jcls():getInstance_0()
            l_size := Len( l_imageArray )
            l_index := 0
            jvforN72892 := .T.
            DO WHILE IIF( jvforN72892, ( jvforN72892 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_preResourceImageUtil:update_2( l_graphics, l_imageArray[ l_index + 1 ] )
            ENDDO
        ENDIF
        l_choiceGroupFactory:init_1( l_imageArray )
    RETURN NIL


METHOD update_1(a1) CLASS ChoiceGroupImageUtil
    IF JR_IsA(a1, "Graphics")
        RETURN ::update_1_Graphics(a1)
    ENDIF
    RETURN ::update_1_GL(a1)


