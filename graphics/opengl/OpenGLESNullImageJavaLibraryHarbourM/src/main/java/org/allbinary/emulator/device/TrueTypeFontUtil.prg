// Generated Code Do Not Modify
// package org.allbinary.emulator.device
#include "hbclass.ch"

CREATE CLASS TrueTypeFontUtil INHERIT TrueTypeFontUtilBase
   VAR f_fontImage
   METHOD initFields_TrueTypeFontUtil()
   METHOD jinit_TrueTypeFontUtil_0()
   METHOD getAsTextureSize_1(l_textureSize)
   METHOD getCellSize_1(l_cellSize)
   METHOD getFontBitmap_4(l_filename, l_fontSize, l_cellSize, l_basicColor)
   METHOD saveFontAtlasAsFile_0()
   METHOD getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor)
   METHOD getFontWidths_2(l_filename, l_fontSize)
ENDCLASS

CREATE CLASS TrueTypeFontUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrueTypeFontUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrueTypeFontUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrueTypeFontUtil_jstatics
    ::f_instance := TrueTypeFontUtil():jinit_TrueTypeFontUtil_0()
   RETURN Self

METHOD initFields_TrueTypeFontUtil() CLASS TrueTypeFontUtil
   TrueTypeFontUtil_jcls()
    ::f_fontImage := OpenGLESImage_jcls():f_NULL_OPENGL_IMAGE
   RETURN Self

    
METHOD getInstance_0() CLASS TrueTypeFontUtil_jstatics
        RETURN TrueTypeFontUtil_jcls():f_instance

    
METHOD jinit_TrueTypeFontUtil_0() CLASS TrueTypeFontUtil
        ::TrueTypeFontUtilBase:jinit_TrueTypeFontUtilBase_1( 1 )
        ::initFields_TrueTypeFontUtil()
   RETURN Self

    
METHOD getAsTextureSize_1(l_textureSize) CLASS TrueTypeFontUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCellSize_1(l_cellSize) CLASS TrueTypeFontUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getFontBitmap_4(l_filename, l_fontSize, l_cellSize, l_basicColor) CLASS TrueTypeFontUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD saveFontAtlasAsFile_0() CLASS TrueTypeFontUtil
    RETURN NIL

    
METHOD getFontBitmapGL_4(l_gl, l_filename, l_cellSize, l_basicColor) CLASS TrueTypeFontUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getFontWidths_2(l_filename, l_fontSize) CLASS TrueTypeFontUtil
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



