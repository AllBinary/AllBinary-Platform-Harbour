// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.game
#include "hbclass.ch"

CREATE CLASS GraphicsAnalysisUtil INHERIT JObject
   METHOD initFields_GraphicsAnalysisUtil()
   METHOD jinit_GraphicsAnalysisUtil_0()
ENDCLASS

CREATE CLASS GraphicsAnalysisUtil_jstatics
   VAR f_MAX INIT 122
   METHOD jclinit()
   METHOD getNominator_4(l_bufferedImage, l_min_x, l_max_x, l_y)
ENDCLASS

FUNCTION GraphicsAnalysisUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicsAnalysisUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicsAnalysisUtil_jstatics
   RETURN Self

METHOD initFields_GraphicsAnalysisUtil() CLASS GraphicsAnalysisUtil
   GraphicsAnalysisUtil_jcls()
   RETURN Self

    
METHOD jinit_GraphicsAnalysisUtil_0() CLASS GraphicsAnalysisUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GraphicsAnalysisUtil()
   RETURN Self

    
METHOD getNominator_4(l_bufferedImage, l_min_x, l_max_x, l_y) CLASS GraphicsAnalysisUtil_jstatics
   LOCAL l_index, jvforN67181, l_colorInteger, l_automaticCacheInterface, l_colorCacheable, l_color
        l_index := l_max_x:intValue_0()
        jvforN67181 := .T.
        DO WHILE IIF( jvforN67181, ( jvforN67181 := .F., .T. ), ( l_index := JR_I32( l_index - 1 ), .T. ) ) .AND. ( ( l_index > l_min_x:intValue_0() ) )
            l_colorInteger := Integer_jcls():valueOf_1( l_bufferedImage:getRGB_2( l_index, l_y:intValue_0() ) )
            l_automaticCacheInterface := ColorCacheFactory_jcls():getInstance_0()
            l_colorCacheable := l_automaticCacheInterface:get_1( l_colorInteger )
            l_color := l_colorCacheable:getColor_0()
            IF ( ( ( l_color:getRed_0() < GraphicsAnalysisUtil_jcls():f_MAX ) .AND. ( l_color:getGreen_0() < GraphicsAnalysisUtil_jcls():f_MAX ) ) .AND. ( l_color:getBlue_0() < GraphicsAnalysisUtil_jcls():f_MAX ) )
            ELSE
                RETURN JR_D( JR_I32( l_index - l_min_x:intValue_0() ) )
            ENDIF
        ENDDO
        RETURN 0.0



