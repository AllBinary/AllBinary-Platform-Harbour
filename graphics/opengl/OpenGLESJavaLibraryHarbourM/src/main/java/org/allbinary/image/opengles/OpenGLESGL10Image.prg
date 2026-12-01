// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESGL10Image INHERIT OpenGLESImage
   VAR f_textureVertexFloatBuffer
   VAR f_realOpenGLESImageDraw
   VAR f_openGLESImageDraw
   METHOD initFields_OpenGLESGL10Image()
   METHOD jinit_OpenGLESGL10Image_3(l_image, l_bitmapFactory, l_textureFactory)
   METHOD initVertices_0()
   METHOD set_1(l_gl)
   METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS OpenGLESGL10Image_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL10Image_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL10Image_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL10Image_jstatics
   RETURN Self

METHOD initFields_OpenGLESGL10Image() CLASS OpenGLESGL10Image
   OpenGLESGL10Image_jcls()
    ::f_textureVertexFloatBuffer := ByteBuffer_jcls():allocateDirect_1( JR_I32( JR_I32( 4 * 4 ) * 2 ) ):order_1( ByteOrder_jcls():nativeOrder_0() ):asFloatBuffer_0()
    ::f_realOpenGLESImageDraw := OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2():jinit_OpenGLESGL10Image_OpenGLES_42f71b6d09( Self )
    ::f_openGLESImageDraw := OpenGLESImageDraw_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OpenGLESGL10Image_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESGL10Image
        ::OpenGLESImage:jinit_OpenGLESImage_3( l_image, l_bitmapFactory, l_textureFactory )
        ::initFields_OpenGLESGL10Image()
        ::initVertices_0()
   RETURN Self

    
METHOD initVertices_0() CLASS OpenGLESGL10Image
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 0.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 1.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 1.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 1.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 0.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 0.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 1.0 ) )
        Self:f_textureVertexFloatBuffer:put_1( JR_F32( 0.0 ) )
        Self:f_textureVertexFloatBuffer:rewind_0()
    RETURN NIL

    
METHOD set_1(l_gl) CLASS OpenGLESGL10Image
   LOCAL l_gl10
        l_gl10 := l_gl
        IF ::OpenGLESImage:initTexture_1( l_gl10 )
            Self:f_textureFactory:load_6( l_gl10, GL10_jcls():f_GL_TEXTURE_2D, 0, Self, 0, .T. )
            l_gl10:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
            Self:f_openGLESImageDraw := Self:f_realOpenGLESImageDraw
            OpenGLLogUtil_jcls():getInstance_0():logError_2( l_gl10, Self )
        ENDIF
    RETURN NIL

    
METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) CLASS OpenGLESGL10Image
        Self:f_openGLESImageDraw:drawRegion_9( l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z )
    RETURN NIL

    
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESGL10Image
        Self:f_openGLESImageDraw:draw_4( l_gl, l_x, l_y, l_z )
    RETURN NIL


CREATE CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2 INHERIT OpenGLESImageDraw
   VAR f_jouter
   VAR f_glUtil
   VAR f_displayInfoSingleton
   VAR f_textureVertexFloatBuffer
   VAR f_regionTextureRectangleFloatArray
   VAR f_regionTextureVertexFloatBuffer
   VAR f_regionRectangleFloatArray
   VAR f_regionRectangleVertexFloatBuffer
   VAR f_openGLESImageProperties
   MESSAGE initFields_OpenGLESGL10Image_Ope_9ff43bac5e METHOD jm1()
   MESSAGE jinit_OpenGLESGL10Image_OpenGLES_42f71b6d09 METHOD jm2(l_jouter)
   METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2_jstatics
   RETURN Self

METHOD jm1() CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2
   OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2_jcls()
   RETURN Self

        
METHOD jm2(l_jouter) CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2
            ::OpenGLESImageDraw:jinit_OpenGLESImageDraw_0(  )
            ::initFields_OpenGLESGL10Image_Ope_9ff43bac5e()
            Self:f_jouter := l_jouter
            Self:f_glUtil := GLUtil_jcls():getInstance_0()
            Self:f_displayInfoSingleton := DisplayInfoSingleton_jcls():getInstance_0()
            Self:f_textureVertexFloatBuffer := l_jouter:f_textureVertexFloatBuffer
            Self:f_regionTextureRectangleFloatArray := JR_NewArray( 8, 0.0 )
            Self:f_regionTextureVertexFloatBuffer := ByteBuffer_jcls():allocateDirect_1( JR_I32( JR_I32( 4 * 4 ) * 2 ) ):order_1( ByteOrder_jcls():nativeOrder_0() ):asFloatBuffer_0()
            Self:f_regionRectangleFloatArray := { JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ) }
            Self:f_regionRectangleVertexFloatBuffer := ByteBuffer_jcls():allocateDirect_1( JR_I32( JR_I32( 4 * 4 ) * 3 ) ):order_1( ByteOrder_jcls():nativeOrder_0() ):asFloatBuffer_0()
            Self:f_openGLESImageProperties := l_jouter:f_openGLESImageProperties
   RETURN Self

        
METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2
   LOCAL l_imageWidth, l_imageHeight, l_u_center, l_v_center, l_imageProcessor
            l_imageWidth := ::f_jouter:getWidth_0()
            l_imageHeight := ::f_jouter:getHeight_0()
            Self:f_regionRectangleFloatArray[ 8 ] := JR_F32( l_viewHeight )
            Self:f_regionRectangleFloatArray[ 2 ] := JR_F32( Self:f_regionRectangleFloatArray[ 8 ] - l_height )
            Self:f_regionRectangleFloatArray[ 4 ] := l_width
            Self:f_regionRectangleFloatArray[ 5 ] := Self:f_regionRectangleFloatArray[ 2 ]
            Self:f_regionRectangleFloatArray[ 10 ] := Self:f_regionRectangleFloatArray[ 4 ]
            Self:f_regionRectangleFloatArray[ 11 ] := Self:f_regionRectangleFloatArray[ 8 ]
            Self:f_regionTextureRectangleFloatArray[ 1 ] := JR_F32( JR_FDiv( l_x_src, JR_F32( l_imageWidth ) ) )
            Self:f_regionTextureRectangleFloatArray[ 2 ] := JR_F32( JR_FDiv( (JR_F32( l_y_src + l_height )), JR_F32( l_imageHeight ) ) )
            Self:f_regionTextureRectangleFloatArray[ 3 ] := JR_F32( JR_FDiv( (JR_F32( l_x_src + l_width )), JR_F32( l_imageWidth ) ) )
            Self:f_regionTextureRectangleFloatArray[ 4 ] := Self:f_regionTextureRectangleFloatArray[ 2 ]
            Self:f_regionTextureRectangleFloatArray[ 5 ] := Self:f_regionTextureRectangleFloatArray[ 1 ]
            Self:f_regionTextureRectangleFloatArray[ 6 ] := JR_F32( JR_FDiv( l_y_src, JR_F32( l_imageHeight ) ) )
            Self:f_regionTextureRectangleFloatArray[ 7 ] := Self:f_regionTextureRectangleFloatArray[ 3 ]
            Self:f_regionTextureRectangleFloatArray[ 8 ] := Self:f_regionTextureRectangleFloatArray[ 6 ]
            l_u_center := JR_F32( JR_FDiv( (JR_F32( Self:f_regionTextureRectangleFloatArray[ 1 ] + Self:f_regionTextureRectangleFloatArray[ 3 ] )), JR_F32( 2.0 ) ) )
            l_v_center := JR_F32( JR_FDiv( (JR_F32( Self:f_regionTextureRectangleFloatArray[ 6 ] + Self:f_regionTextureRectangleFloatArray[ 2 ] )), JR_F32( 2.0 ) ) )
            Self:f_glUtil:rotateUVs_4( Self:f_regionTextureRectangleFloatArray, JR_F32( JR_I32( - ( Self:f_openGLESImageProperties:f_angle ) ) ), l_u_center, l_v_center )
            l_gl:glPushMatrix_0()
            l_imageProcessor := ::f_jouter:f_imageProcessor
            ::f_jouter:f_openGLESImageTranslate:translate_4( l_gl, ::f_jouter, JR_F32( l_x ), JR_F32( JR_I32( - ( l_y ) ) ) )
            l_imageProcessor:scale_3( l_gl, Self:f_openGLESImageProperties:f_scaleX, Self:f_openGLESImageProperties:f_scaleY )
            l_imageProcessor:colorMask_5( l_gl, Self:f_openGLESImageProperties:f_redf, Self:f_openGLESImageProperties:f_greenf, Self:f_openGLESImageProperties:f_bluef, Self:f_openGLESImageProperties:f_alphaf )
            ::f_jouter:f_openGLESImageTranslate:translate2_2( l_gl, ::f_jouter )
            Self:f_regionRectangleVertexFloatBuffer:put_1( Self:f_regionRectangleFloatArray )
            Self:f_glUtil:position_2( Self:f_regionRectangleVertexFloatBuffer, 0 )
            l_gl:glVertexPointer_4( 3, GL10_jcls():f_GL_FLOAT, 0, Self:f_regionRectangleVertexFloatBuffer )
            l_gl:glEnableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
            l_gl:glEnable_1( GL10_jcls():f_GL_TEXTURE_2D )
            l_gl:glBindTexture_2( GL10_jcls():f_GL_TEXTURE_2D, Self:f_openGLESImageProperties:f_textureID )
            l_gl:glEnableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
            Self:f_regionTextureVertexFloatBuffer:put_1( Self:f_regionTextureRectangleFloatArray )
            Self:f_glUtil:position_2( Self:f_regionTextureVertexFloatBuffer, 0 )
            l_gl:glTexCoordPointer_4( 2, GL10_jcls():f_GL_FLOAT, 0, Self:f_regionTextureVertexFloatBuffer )
            l_gl:glDrawArrays_3( GL10_jcls():f_GL_TRIANGLE_STRIP, 0, 4 )
            l_gl:glDisableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
            l_gl:glDisableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
            l_gl:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
            l_gl:glPopMatrix_0()
        RETURN NIL

        
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESGL10Image_OpenGLESGL10Im_5e723ac3b2
   LOCAL l_width, l_height, l_imageProcessor
            l_width := ::f_jouter:getWidth_0()
            l_height := ::f_jouter:getHeight_0()
            Self:f_regionRectangleFloatArray[ 8 ] := JR_F32( Self:f_displayInfoSingleton:getLastHeight_0() )
            Self:f_regionRectangleFloatArray[ 2 ] := JR_F32( Self:f_regionRectangleFloatArray[ 8 ] - JR_F32( l_height ) )
            Self:f_regionRectangleFloatArray[ 4 ] := JR_F32( l_width )
            Self:f_regionRectangleFloatArray[ 5 ] := Self:f_regionRectangleFloatArray[ 2 ]
            Self:f_regionRectangleFloatArray[ 10 ] := Self:f_regionRectangleFloatArray[ 4 ]
            Self:f_regionRectangleFloatArray[ 11 ] := Self:f_regionRectangleFloatArray[ 8 ]
            Self:f_regionTextureRectangleFloatArray[ 1 ] := JR_F32( 0.0 )
            Self:f_regionTextureRectangleFloatArray[ 2 ] := JR_F32( 1.0 )
            Self:f_regionTextureRectangleFloatArray[ 3 ] := JR_F32( 1.0 )
            Self:f_regionTextureRectangleFloatArray[ 4 ] := JR_F32( 1.0 )
            Self:f_regionTextureRectangleFloatArray[ 5 ] := JR_F32( 0.0 )
            Self:f_regionTextureRectangleFloatArray[ 6 ] := JR_F32( 0.0 )
            Self:f_regionTextureRectangleFloatArray[ 7 ] := JR_F32( 1.0 )
            Self:f_regionTextureRectangleFloatArray[ 8 ] := JR_F32( 0.0 )
            l_gl:glPushMatrix_0()
            ::f_jouter:f_openGLESImageTranslate:translate_4( l_gl, ::f_jouter, JR_F32( l_x ), JR_F32( JR_I32( - ( l_y ) ) ) )
            l_imageProcessor := ::f_jouter:f_imageProcessor
            l_imageProcessor:scale_3( l_gl, Self:f_openGLESImageProperties:f_scaleX, Self:f_openGLESImageProperties:f_scaleY )
            l_imageProcessor:colorMask_5( l_gl, Self:f_openGLESImageProperties:f_redf, Self:f_openGLESImageProperties:f_greenf, Self:f_openGLESImageProperties:f_bluef, Self:f_openGLESImageProperties:f_alphaf )
            ::f_jouter:f_openGLESImageTranslate:translate2_2( l_gl, ::f_jouter )
            Self:f_regionRectangleVertexFloatBuffer:put_1( Self:f_regionRectangleFloatArray )
            Self:f_glUtil:position_2( Self:f_regionRectangleVertexFloatBuffer, 0 )
            l_gl:glVertexPointer_4( 3, GL10_jcls():f_GL_FLOAT, 0, Self:f_regionRectangleVertexFloatBuffer )
            l_gl:glEnableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
            l_gl:glEnable_1( GL10_jcls():f_GL_TEXTURE_2D )
            l_gl:glBindTexture_2( GL10_jcls():f_GL_TEXTURE_2D, Self:f_openGLESImageProperties:f_textureID )
            l_gl:glEnableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
            Self:f_glUtil:rotateUVs_4( Self:f_regionTextureRectangleFloatArray, JR_F32( JR_I32( - ( Self:f_openGLESImageProperties:f_angle ) ) ), JR_F32( 0.5 ), JR_F32( 0.5 ) )
            Self:f_glUtil:position_2( Self:f_textureVertexFloatBuffer, 0 )
            Self:f_textureVertexFloatBuffer:put_1( Self:f_regionTextureRectangleFloatArray )
            Self:f_glUtil:position_2( Self:f_textureVertexFloatBuffer, 0 )
            l_gl:glTexCoordPointer_4( 2, GL10_jcls():f_GL_FLOAT, 0, Self:f_textureVertexFloatBuffer )
            l_gl:glDrawArrays_3( GL10_jcls():f_GL_TRIANGLE_STRIP, 0, 4 )
            l_gl:glDisableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
            l_gl:glDisableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
            l_gl:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
            l_gl:glPopMatrix_0()
        RETURN NIL



