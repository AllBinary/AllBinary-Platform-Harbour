// Generated Code Do Not Modify
// package org.allbinary.animation.image
#include "hbclass.ch"

CREATE CLASS ScaleProcessor INHERIT ScaleBaseProcessor
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_imageScaleUtil
   METHOD initFields_ScaleProcessor()
   METHOD jinit_ScaleProcessor_0()
   METHOD update_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY)
ENDCLASS

CREATE CLASS ScaleProcessor_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScaleProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScaleProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScaleProcessor_jstatics
    ::f_instanceC := ScaleProcessor():jinit_ScaleProcessor_0()
   RETURN Self

METHOD initFields_ScaleProcessor() CLASS ScaleProcessor
   ScaleProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_imageScaleUtil := ImageScaleUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ScaleProcessor_0() CLASS ScaleProcessor
   ::ScaleBaseProcessor:jinit_ScaleBaseProcessor_0()
   ::initFields_ScaleProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS ScaleProcessor_jstatics
        RETURN ScaleProcessor_jcls():f_instanceC

    
METHOD update_8(l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY) CLASS ScaleProcessor
   LOCAL jvcN72488, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_imageScaleUtil:scale2_8( l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY )
        RECOVER USING jvcN72488
            IF ValType( jvcN72488 ) != "C"
                jvcN72488 := JR_Caught( jvcN72488 )
                IF JR_InstanceOf( jvcN72488, "Exception" )
                l_e := jvcN72488
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_UPDATE, l_e )
                ELSE
                    Break( jvcN72488 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



