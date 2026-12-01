// Generated Code Do Not Modify
// package org.allbinary.image.opengles
#include "hbclass.ch"

CREATE CLASS OpenGLESGL11VBOImage INHERIT OpenGLESImage
   VAR f_glUtil
   VAR f_textureVertexFloatBuffer
   VAR f_regionRectangleFloatArray
   VAR f_regionRectangleVertexFloatBuffer
   VAR f_regionTextureRectangleFloatArray
   VAR f_regionTextureVertexFloatBuffer
   METHOD initFields_OpenGLESGL11VBOImage()
   METHOD jinit_OpenGLESGL11VBOImage_3(l_image, l_bitmapFactory, l_textureFactory)
   METHOD initVertices_0()
   METHOD set_1(l_gl)
   METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z)
   METHOD draw_4(l_gl, l_x, l_y, l_z)
ENDCLASS

CREATE CLASS OpenGLESGL11VBOImage_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OpenGLESGL11VBOImage_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OpenGLESGL11VBOImage_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OpenGLESGL11VBOImage_jstatics
   RETURN Self

METHOD initFields_OpenGLESGL11VBOImage() CLASS OpenGLESGL11VBOImage
   OpenGLESGL11VBOImage_jcls()
    ::f_glUtil := GLUtil_jcls():getInstance_0()
    ::f_textureVertexFloatBuffer := ByteBuffer_jcls():allocateDirect_1( JR_I32( JR_I32( 4 * 4 ) * 2 ) ):order_1( ByteOrder_jcls():nativeOrder_0() ):asFloatBuffer_0()
    ::f_regionRectangleFloatArray := { JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ), JR_F32( 0.0 ) }
    ::f_regionRectangleVertexFloatBuffer := ByteBuffer_jcls():allocateDirect_1( JR_I32( JR_I32( 4 * 4 ) * 3 ) ):order_1( ByteOrder_jcls():nativeOrder_0() ):asFloatBuffer_0()
    ::f_regionTextureRectangleFloatArray := JR_NewArray( 8, 0.0 )
    ::f_regionTextureVertexFloatBuffer := ByteBuffer_jcls():allocateDirect_1( JR_I32( JR_I32( 4 * 4 ) * 2 ) ):order_1( ByteOrder_jcls():nativeOrder_0() ):asFloatBuffer_0()
   RETURN Self

    
METHOD jinit_OpenGLESGL11VBOImage_3(l_image, l_bitmapFactory, l_textureFactory) CLASS OpenGLESGL11VBOImage
        ::OpenGLESImage:jinit_OpenGLESImage_3( l_image, l_bitmapFactory, l_textureFactory )
        ::initFields_OpenGLESGL11VBOImage()
        ::initVertices_0()
        Self:f_regionRectangleVertexFloatBuffer:put_1( FloatBuffer_jcls():wrap_1( Self:f_regionRectangleFloatArray ) )
        Self:f_regionTextureVertexFloatBuffer:put_1( FloatBuffer_jcls():wrap_1( Self:f_regionTextureRectangleFloatArray ) )
   RETURN Self

    
METHOD initVertices_0() CLASS OpenGLESGL11VBOImage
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

    
METHOD set_1(l_gl) CLASS OpenGLESGL11VBOImage
   LOCAL l_gl10
        l_gl10 := l_gl
        IF ::OpenGLESImage:initTexture_1( l_gl10 )
            Self:f_textureFactory:load_6( l_gl10, GL10_jcls():f_GL_TEXTURE_2D, 0, Self, 0, .T. )
            l_gl10:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
            OpenGLLogUtil_jcls():getInstance_0():logError_2( l_gl10, Self )
        ENDIF
    RETURN NIL

    
METHOD drawRegion_9(l_gl, l_viewHeight, l_x_src, l_y_src, l_width, l_height, l_x, l_y, l_z) CLASS OpenGLESGL11VBOImage
        Self:f_regionRectangleFloatArray[ 1 ] := JR_F32( l_x )
        Self:f_regionRectangleFloatArray[ 8 ] := JR_F32( JR_I32( l_viewHeight - l_y ) )
        Self:f_regionRectangleFloatArray[ 2 ] := JR_F32( Self:f_regionRectangleFloatArray[ 8 ] - l_height )
        Self:f_regionRectangleFloatArray[ 4 ] := JR_F32( JR_F32( l_x ) + l_width )
        Self:f_regionRectangleFloatArray[ 5 ] := Self:f_regionRectangleFloatArray[ 2 ]
        Self:f_regionRectangleFloatArray[ 7 ] := JR_F32( l_x )
        Self:f_regionRectangleFloatArray[ 10 ] := Self:f_regionRectangleFloatArray[ 4 ]
        Self:f_regionRectangleFloatArray[ 11 ] := Self:f_regionRectangleFloatArray[ 8 ]
        Self:f_regionTextureRectangleFloatArray[ 1 ] := JR_F32( JR_FDiv( l_x_src, JR_F32( ::getWidth_0() ) ) )
        Self:f_regionTextureRectangleFloatArray[ 2 ] := JR_F32( JR_FDiv( (JR_F32( l_y_src + l_height )), JR_F32( ::getHeight_0() ) ) )
        Self:f_regionTextureRectangleFloatArray[ 3 ] := JR_F32( JR_FDiv( (JR_F32( l_x_src + l_width )), JR_F32( ::getWidth_0() ) ) )
        Self:f_regionTextureRectangleFloatArray[ 4 ] := Self:f_regionTextureRectangleFloatArray[ 2 ]
        Self:f_regionTextureRectangleFloatArray[ 5 ] := Self:f_regionTextureRectangleFloatArray[ 1 ]
        Self:f_regionTextureRectangleFloatArray[ 6 ] := JR_F32( JR_FDiv( l_y_src, JR_F32( ::getHeight_0() ) ) )
        Self:f_regionTextureRectangleFloatArray[ 7 ] := Self:f_regionTextureRectangleFloatArray[ 3 ]
        Self:f_regionTextureRectangleFloatArray[ 8 ] := Self:f_regionTextureRectangleFloatArray[ 6 ]
        Self:f_glUtil:position_2( Self:f_regionRectangleVertexFloatBuffer, 0 )
        l_gl:glVertexPointer_4( 3, GL10_jcls():f_GL_FLOAT, 0, Self:f_regionRectangleVertexFloatBuffer )
        l_gl:glEnableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
        l_gl:glEnable_1( GL10_jcls():f_GL_TEXTURE_2D )
        l_gl:glBindTexture_2( GL10_jcls():f_GL_TEXTURE_2D, Self:f_openGLESImageProperties:f_textureID )
        l_gl:glEnableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
        Self:f_glUtil:position_2( Self:f_regionTextureVertexFloatBuffer, 0 )
        l_gl:glTexCoordPointer_4( 2, GL10_jcls():f_GL_FLOAT, 0, Self:f_regionTextureVertexFloatBuffer )
        l_gl:glDrawArrays_3( GL10_jcls():f_GL_TRIANGLE_STRIP, 0, 4 )
        l_gl:glDisableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
        l_gl:glDisableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
        l_gl:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
    RETURN NIL

    
METHOD draw_4(l_gl, l_x, l_y, l_z) CLASS OpenGLESGL11VBOImage
        Self:f_regionRectangleFloatArray[ 1 ] := JR_F32( l_x )
        Self:f_regionRectangleFloatArray[ 8 ] := JR_F32( (JR_I32( DisplayInfoSingleton_jcls():getInstance_0():getLastHeight_0() - l_y )) )
        Self:f_regionRectangleFloatArray[ 2 ] := JR_F32( Self:f_regionRectangleFloatArray[ 8 ] - JR_F32( ::getHeight_0() ) )
        Self:f_regionRectangleFloatArray[ 4 ] := JR_F32( (JR_I32( l_x + ::getWidth_0() )) )
        Self:f_regionRectangleFloatArray[ 5 ] := Self:f_regionRectangleFloatArray[ 2 ]
        Self:f_regionRectangleFloatArray[ 7 ] := JR_F32( l_x )
        Self:f_regionRectangleFloatArray[ 10 ] := Self:f_regionRectangleFloatArray[ 4 ]
        Self:f_regionRectangleFloatArray[ 11 ] := Self:f_regionRectangleFloatArray[ 8 ]
        Self:f_glUtil:position_2( Self:f_regionRectangleVertexFloatBuffer, 0 )
        l_gl:glVertexPointer_4( 3, GL10_jcls():f_GL_FLOAT, 0, Self:f_regionRectangleVertexFloatBuffer )
        l_gl:glEnableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
        l_gl:glEnable_1( GL10_jcls():f_GL_TEXTURE_2D )
        l_gl:glBindTexture_2( GL10_jcls():f_GL_TEXTURE_2D, Self:f_openGLESImageProperties:f_textureID )
        l_gl:glEnableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
        Self:f_glUtil:position_2( Self:f_textureVertexFloatBuffer, 0 )
        l_gl:glTexCoordPointer_4( 2, GL10_jcls():f_GL_FLOAT, 0, Self:f_textureVertexFloatBuffer )
        l_gl:glDrawArrays_3( GL10_jcls():f_GL_TRIANGLE_STRIP, 0, 4 )
        l_gl:glDisableClientState_1( GL10_jcls():f_GL_VERTEX_ARRAY )
        l_gl:glDisableClientState_1( GL10_jcls():f_GL_TEXTURE_COORD_ARRAY )
        l_gl:glDisable_1( GL10_jcls():f_GL_TEXTURE_2D )
    RETURN NIL



