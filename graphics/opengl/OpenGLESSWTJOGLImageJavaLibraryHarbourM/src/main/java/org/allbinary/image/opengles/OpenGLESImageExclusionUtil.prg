// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESImageExclusionUtil INHERIT JObject
   VAR f_EXCLUSION
   VAR f_list
   MESSAGE initFields_OpenGLESImageExclusionUtil METHOD jm1()
   METHOD jinit_OpenGLESImageExclusionUtil_0()
   METHOD isCustomScaling_1(l_image)
ENDCLASS

CREATE CLASS OpenGLESImageExclusionUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OpenGLESImageExclusionUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESImageExclusionUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESImageExclusionUtil_jstatics
    ::f_instance := OpenGLESImageExclusionUtil():jinit_OpenGLESImageExclusionUtil_0()
   RETURN Self

METHOD jm1() CLASS OpenGLESImageExclusionUtil
   OpenGLESImageExclusionUtil_jcls()
    ::f_EXCLUSION := e"font"
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD getInstance_0() CLASS OpenGLESImageExclusionUtil_jstatics
        RETURN OpenGLESImageExclusionUtil_jcls():f_instance

    
METHOD jinit_OpenGLESImageExclusionUtil_0() CLASS OpenGLESImageExclusionUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OpenGLESImageExclusionUtil()
   RETURN Self

    
METHOD isCustomScaling_1(l_image) CLASS OpenGLESImageExclusionUtil
   LOCAL l_imageName, l_isNormalScaling, l_size, l_name, l_index, jvforN70741
        l_imageName := l_image:getName_0()
        l_isNormalScaling := ( ( Self:f_list:size_0() == 0 ) .OR. l_imageName:startsWith_1( Self:f_EXCLUSION ) )
        IF l_isNormalScaling
            RETURN .F.
        ELSE
            l_size := Self:f_list:size_0()
            l_name := NIL
            l_index := 0
            jvforN70741 := .T.
            DO WHILE IIF( jvforN70741, ( jvforN70741 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_name := Self:f_list:get_1( l_index )
                IF l_imageName:startsWith_1( l_name )
                    l_isNormalScaling := .T.
                ENDIF
            ENDDO
        ENDIF
        IF l_isNormalScaling
            RETURN .F.
        ELSE
            RETURN .T.
        ENDIF
    RETURN NIL



