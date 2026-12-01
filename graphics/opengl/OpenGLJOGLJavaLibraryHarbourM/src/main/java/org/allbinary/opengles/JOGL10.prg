// Generated Code Do Not Modify
// package org.allbinary.opengles
#include "hbclass.ch"

CREATE CLASS JOGL10 INHERIT JObject
   VAR f_RED
   VAR f_GREEN
   VAR f_BLUE
   VAR f_ALPHA
   VAR f_PNAME
   VAR f__PNAME
   VAR f_PARAM
   VAR f_PARAMS
   VAR f_LIGHT
   VAR f_FACE
   VAR f_TARGET
   VAR f_gl10
   VAR f_glu
   VAR f_GL_LINE INIT 0
   VAR f_GL_QUAD_STRIP INIT 0
   METHOD initFields_JOGL10()
   METHOD jifaces()
   METHOD jinit_JOGL10_2(l_gl, l_gl2)
   METHOD getJOGLGL_0()
   METHOD glActiveTexture_1(l_texture)
   METHOD glAlphaFunc_2(l_func, l_ref)
   METHOD glBindTexture_2(l_target, l_texture)
   METHOD glBlendFunc_2(l_sfactor, l_dfactor)
   METHOD glClear_1(l_mask)
   METHOD glClearColor_4(l_red, l_green, l_blue, l_alpha)
   METHOD glClearDepthf_1(l_depth)
   METHOD glClearStencil_1(l_s)
   METHOD glClientActiveTexture_1(l_texture)
   METHOD glColor4f_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColorMask_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColorPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data)
   METHOD glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data)
   METHOD glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border)
   METHOD glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height)
   METHOD glCullFace_1(l_mode)
   METHOD glDeleteTextures_3(l_n, l_textures, l_offset)
   METHOD glDeleteTextures_2(l_n, l_textures)
   METHOD glDepthFunc_1(l_func)
   METHOD glDepthMask_1(l_flag)
   METHOD glDepthRangef_2(l_zNear, l_zFar)
   METHOD glDisable_1(l_cap)
   METHOD glDisableClientState_1(l_array)
   METHOD glDrawArrays_3(l_mode, l_first, l_count)
   METHOD glDrawElements_4(l_mode, l_count, l_type, l_indices)
   METHOD glEnable_1(l_cap)
   METHOD glEnableClientState_1(l_array)
   METHOD glFinish_0()
   METHOD glFlush_0()
   METHOD glFogf_2(l_pname, l_param)
   METHOD glFogfv_3(l_pname, l_params, l_offset)
   METHOD glFogfv_2(l_pname, l_params)
   METHOD glFrontFace_1(l_mode)
   METHOD glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glGenTextures_3(l_n, l_textures, l_offset)
   METHOD glGenTextures_2(l_n, l_textures)
   METHOD glGetError_0()
   METHOD glGetIntegerv_3(l_pname, l_params, l_offset)
   METHOD glGetIntegerv_2(l_pname, l_params)
   METHOD glGetString_1(l_name)
   METHOD glHint_2(l_target, l_mode)
   METHOD glLightModelf_2(l_pname, l_param)
   METHOD glLightModelfv_3(l_pname, l_params, l_offset)
   METHOD glLightModelfv_2(l_pname, l_params)
   METHOD glLightf_3(l_light, l_pname, l_param)
   METHOD glLightfv_4(l_light, l_pname, l_params, l_offset)
   METHOD glLightfv_3(l_light, l_pname, l_params)
   METHOD glLineWidth_1(l_width)
   METHOD glLoadIdentity_0()
   METHOD glLoadMatrixf_2(l_m, l_offset)
   METHOD glLoadMatrixf_1(l_m)
   METHOD glLogicOp_1(l_opcode)
   METHOD glMaterialf_3(l_face, l_pname, l_param)
   METHOD glMaterialfv_4(l_face, l_pname, l_params, l_offset)
   METHOD glMaterialfv_3(l_face, l_pname, l_params)
   METHOD glMatrixMode_1(l_mode)
   METHOD glMultMatrixf_2(l_m, l_offset)
   METHOD glMultMatrixf_1(l_m)
   METHOD glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q)
   METHOD glNormal3f_3(l_nx, l_ny, l_nz)
   METHOD glNormalPointer_3(l_type, l_stride, l_pointer)
   METHOD glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glPixelStorei_2(l_pname, l_param)
   METHOD glPointSize_1(l_size)
   METHOD glPolygonOffset_2(l_factor, l_units)
   METHOD glPopMatrix_0()
   METHOD glPushMatrix_0()
   METHOD glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels)
   METHOD glRotatef_4(l_angle, l_x, l_y, l_z)
   METHOD glRotatex_4(l_angle, l_x, l_y, l_z)
   METHOD glSampleCoverage_2(l_value, l_invert)
   METHOD glScalef_3(l_x, l_y, l_z)
   METHOD glScalex_3(l_x, l_y, l_z)
   METHOD glScissor_4(l_x, l_y, l_width, l_height)
   METHOD glShadeModel_1(l_mode)
   METHOD glStencilFunc_3(l_func, l_ref, l_mask)
   METHOD glStencilMask_1(l_mask)
   METHOD glStencilOp_3(l_fail, l_zfail, l_zpass)
   METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glTexEnvf_3(l_target, l_pname, l_param)
   METHOD glTexEnvfv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexEnvfv_3(l_target, l_pname, l_params)
   METHOD glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels)
   METHOD glTexParameterf_3(l_target, l_pname, l_param)
   METHOD glTexParameteri_3(l_target, l_pname, l_param)
   METHOD glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels)
   METHOD glTranslatef_3(l_x, l_y, l_z)
   METHOD glVertexPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glViewport_4(l_x, l_y, l_width, l_height)
   METHOD glBegin_1(l_i)
   METHOD glEnd_0()
   METHOD glVertex3f_3(l_f, l_f2, l_f3)
   METHOD glPolygonMode_2(l_i, l_i1)
ENDCLASS

CREATE CLASS JOGL10_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JOGL10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JOGL10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JOGL10_jstatics
   RETURN Self

METHOD initFields_JOGL10() CLASS JOGL10
   JOGL10_jcls()
    ::f_RED := e"red: "
    ::f_GREEN := e" green: "
    ::f_BLUE := e" blue: "
    ::f_ALPHA := e" alpha: "
    ::f_PNAME := e"pname: "
    ::f__PNAME := e" pname: "
    ::f_PARAM := e" param: "
    ::f_PARAMS := e" params: "
    ::f_LIGHT := e"light: "
    ::f_FACE := e"face: "
    ::f_TARGET := e"target: "
   RETURN Self

METHOD jifaces() CLASS JOGL10
   RETURN " GL10 " + ::JObject:jifaces()

    
METHOD jinit_JOGL10_2(l_gl, l_gl2) CLASS JOGL10
   ::JObject:jinit_JObject_0()
   ::initFields_JOGL10()
        Self:f_gl10 := l_gl2
        Self:f_glu := GLU_jcls():createGLU_1( Self:f_gl10 )
        Self:f_GL_LINE := GL2_jcls():f_GL_LINE
        Self:f_GL_QUAD_STRIP := GL2_jcls():f_GL_QUAD_STRIP
   RETURN Self

    
METHOD getJOGLGL_0() CLASS JOGL10
        RETURN Self:f_gl10

    
METHOD glActiveTexture_1(l_texture) CLASS JOGL10
        Self:f_gl10:glActiveTexture_1( l_texture )
    RETURN NIL

    
METHOD glAlphaFunc_2(l_func, l_ref) CLASS JOGL10
        Self:f_gl10:glAlphaFunc_2( l_func, l_ref )
    RETURN NIL

    
METHOD glBindTexture_2(l_target, l_texture) CLASS JOGL10
        Self:f_gl10:glBindTexture_2( l_target, l_texture )
    RETURN NIL

    
METHOD glBlendFunc_2(l_sfactor, l_dfactor) CLASS JOGL10
        Self:f_gl10:glBlendFunc_2( l_sfactor, l_dfactor )
    RETURN NIL

    
METHOD glClear_1(l_mask) CLASS JOGL10
        Self:f_gl10:glClear_1( l_mask )
    RETURN NIL

    
METHOD glClearColor_4(l_red, l_green, l_blue, l_alpha) CLASS JOGL10
        Self:f_gl10:glClearColor_4( l_red, l_green, l_blue, l_alpha )
    RETURN NIL

    
METHOD glClearDepthf_1(l_depth) CLASS JOGL10
        Self:f_gl10:glClearDepthf_1( l_depth )
    RETURN NIL

    
METHOD glClearStencil_1(l_s) CLASS JOGL10
        Self:f_gl10:glClearStencil_1( l_s )
    RETURN NIL

    
METHOD glClientActiveTexture_1(l_texture) CLASS JOGL10
        Self:f_gl10:glClientActiveTexture_1( l_texture )
    RETURN NIL

    
METHOD glColor4f_4(l_red, l_green, l_blue, l_alpha) CLASS JOGL10
        Self:f_gl10:glColor4f_4( l_red, l_green, l_blue, l_alpha )
    RETURN NIL

    
METHOD glColorMask_4(l_red, l_green, l_blue, l_alpha) CLASS JOGL10
        Self:f_gl10:glColorMask_4( l_red, l_green, l_blue, l_alpha )
    RETURN NIL

    
METHOD glColorPointer_4(l_size, l_type, l_stride, l_pointer) CLASS JOGL10
        Self:f_gl10:glColorPointer_4( l_size, l_type, l_stride, l_pointer )
    RETURN NIL

    
METHOD glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data) CLASS JOGL10
        Self:f_gl10:glCompressedTexImage2D_8( l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data )
    RETURN NIL

    
METHOD glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data) CLASS JOGL10
        Self:f_gl10:glCompressedTexSubImage2D_9( l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data )
    RETURN NIL

    
METHOD glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border) CLASS JOGL10
        Self:f_gl10:glCopyTexImage2D_8( l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border )
    RETURN NIL

    
METHOD glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height) CLASS JOGL10
        Self:f_gl10:glCopyTexSubImage2D_8( l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height )
    RETURN NIL

    
METHOD glCullFace_1(l_mode) CLASS JOGL10
        Self:f_gl10:glCullFace_1( l_mode )
    RETURN NIL

    
METHOD glDeleteTextures_3(l_n, l_textures, l_offset) CLASS JOGL10
        Self:f_gl10:glDeleteTextures_3( l_n, l_textures, l_offset )
    RETURN NIL

    
METHOD glDeleteTextures_2(l_n, l_textures) CLASS JOGL10
        Self:f_gl10:glDeleteTextures_2( l_n, l_textures )
    RETURN NIL

    
METHOD glDepthFunc_1(l_func) CLASS JOGL10
        Self:f_gl10:glDepthFunc_1( l_func )
    RETURN NIL

    
METHOD glDepthMask_1(l_flag) CLASS JOGL10
        Self:f_gl10:glDepthMask_1( l_flag )
    RETURN NIL

    
METHOD glDepthRangef_2(l_zNear, l_zFar) CLASS JOGL10
        Self:f_gl10:glDepthRangef_2( l_zNear, l_zFar )
    RETURN NIL

    
METHOD glDisable_1(l_cap) CLASS JOGL10
        Self:f_gl10:glDisable_1( l_cap )
    RETURN NIL

    
METHOD glDisableClientState_1(l_array) CLASS JOGL10
        Self:f_gl10:glDisableClientState_1( l_array )
    RETURN NIL

    
METHOD glDrawArrays_3(l_mode, l_first, l_count) CLASS JOGL10
        Self:f_gl10:glDrawArrays_3( l_mode, l_first, l_count )
    RETURN NIL

    
METHOD glDrawElements_4(l_mode, l_count, l_type, l_indices) CLASS JOGL10
        Self:f_gl10:glDrawElements_4( l_mode, l_count, l_type, l_indices )
    RETURN NIL

    
METHOD glEnable_1(l_cap) CLASS JOGL10
        Self:f_gl10:glEnable_1( l_cap )
    RETURN NIL

    
METHOD glEnableClientState_1(l_array) CLASS JOGL10
        Self:f_gl10:glEnableClientState_1( l_array )
    RETURN NIL

    
METHOD glFinish_0() CLASS JOGL10
        Self:f_gl10:glFinish_0()
    RETURN NIL

    
METHOD glFlush_0() CLASS JOGL10
        Self:f_gl10:glFlush_0()
    RETURN NIL

    
METHOD glFogf_2(l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glFogf_2( l_pname, l_param )
    RETURN NIL

    
METHOD glFogfv_3(l_pname, l_params, l_offset) CLASS JOGL10
        Self:f_gl10:glFogfv_3( l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glFogfv_2(l_pname, l_params) CLASS JOGL10
        Self:f_gl10:glFogfv_2( l_pname, l_params )
    RETURN NIL

    
METHOD glFrontFace_1(l_mode) CLASS JOGL10
        Self:f_gl10:glFrontFace_1( l_mode )
    RETURN NIL

    
METHOD glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS JOGL10
        Self:f_gl10:glFrustumf_6( l_left, l_right, l_bottom, l_top, l_zNear, l_zFar )
    RETURN NIL

    
METHOD glGenTextures_3(l_n, l_textures, l_offset) CLASS JOGL10
        Self:f_gl10:glGenTextures_3( l_n, l_textures, l_offset )
    RETURN NIL

    
METHOD glGenTextures_2(l_n, l_textures) CLASS JOGL10
        Self:f_gl10:glGenTextures_2( l_n, l_textures )
    RETURN NIL

    
METHOD glGetError_0() CLASS JOGL10
        RETURN Self:f_gl10:glGetError_0()

    
METHOD glGetIntegerv_3(l_pname, l_params, l_offset) CLASS JOGL10
        Self:f_gl10:glGetIntegerv_3( l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetIntegerv_2(l_pname, l_params) CLASS JOGL10
        Self:f_gl10:glGetIntegerv_2( l_pname, l_params )
    RETURN NIL

    
METHOD glGetString_1(l_name) CLASS JOGL10
        RETURN Self:f_gl10:glGetString_1( l_name )

    
METHOD glHint_2(l_target, l_mode) CLASS JOGL10
        Self:f_gl10:glHint_2( l_target, l_mode )
    RETURN NIL

    
METHOD glLightModelf_2(l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glLightModelf_2( l_pname, l_param )
    RETURN NIL

    
METHOD glLightModelfv_3(l_pname, l_params, l_offset) CLASS JOGL10
        Self:f_gl10:glLightModelfv_3( l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glLightModelfv_2(l_pname, l_params) CLASS JOGL10
        Self:f_gl10:glLightModelfv_2( l_pname, l_params )
    RETURN NIL

    
METHOD glLightf_3(l_light, l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glLightf_3( l_light, l_pname, l_param )
    RETURN NIL

    
METHOD glLightfv_4(l_light, l_pname, l_params, l_offset) CLASS JOGL10
        Self:f_gl10:glLightfv_4( l_light, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glLightfv_3(l_light, l_pname, l_params) CLASS JOGL10
        Self:f_gl10:glLightfv_3( l_light, l_pname, l_params )
    RETURN NIL

    
METHOD glLineWidth_1(l_width) CLASS JOGL10
        Self:f_gl10:glLineWidth_1( l_width )
    RETURN NIL

    
METHOD glLoadIdentity_0() CLASS JOGL10
        Self:f_gl10:glLoadIdentity_0()
    RETURN NIL

    
METHOD glLoadMatrixf_2(l_m, l_offset) CLASS JOGL10
        Self:f_gl10:glLoadMatrixf_2( l_m, l_offset )
    RETURN NIL

    
METHOD glLoadMatrixf_1(l_m) CLASS JOGL10
        Self:f_gl10:glLoadMatrixf_1( l_m )
    RETURN NIL

    
METHOD glLogicOp_1(l_opcode) CLASS JOGL10
        Self:f_gl10:glLogicOp_1( l_opcode )
    RETURN NIL

    
METHOD glMaterialf_3(l_face, l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glMaterialf_3( l_face, l_pname, l_param )
    RETURN NIL

    
METHOD glMaterialfv_4(l_face, l_pname, l_params, l_offset) CLASS JOGL10
        Self:f_gl10:glMaterialfv_4( l_face, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glMaterialfv_3(l_face, l_pname, l_params) CLASS JOGL10
        Self:f_gl10:glMaterialfv_3( l_face, l_pname, l_params )
    RETURN NIL

    
METHOD glMatrixMode_1(l_mode) CLASS JOGL10
        Self:f_gl10:glMatrixMode_1( l_mode )
    RETURN NIL

    
METHOD glMultMatrixf_2(l_m, l_offset) CLASS JOGL10
        Self:f_gl10:glMultMatrixf_2( l_m, l_offset )
    RETURN NIL

    
METHOD glMultMatrixf_1(l_m) CLASS JOGL10
        Self:f_gl10:glMultMatrixf_1( l_m )
    RETURN NIL

    
METHOD glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q) CLASS JOGL10
        Self:f_gl10:glMultiTexCoord4f_5( l_target, l_s, l_t, l_r, l_q )
    RETURN NIL

    
METHOD glNormal3f_3(l_nx, l_ny, l_nz) CLASS JOGL10
        Self:f_gl10:glNormal3f_3( l_nx, l_ny, l_nz )
    RETURN NIL

    
METHOD glNormalPointer_3(l_type, l_stride, l_pointer) CLASS JOGL10
        Self:f_gl10:glNormalPointer_3( l_type, l_stride, l_pointer )
    RETURN NIL

    
METHOD glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS JOGL10
        Self:f_gl10:glOrthof_6( l_left, l_right, l_bottom, l_top, l_zNear, l_zFar )
    RETURN NIL

    
METHOD glPixelStorei_2(l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glPixelStorei_2( l_pname, l_param )
    RETURN NIL

    
METHOD glPointSize_1(l_size) CLASS JOGL10
        Self:f_gl10:glPointSize_1( l_size )
    RETURN NIL

    
METHOD glPolygonOffset_2(l_factor, l_units) CLASS JOGL10
        Self:f_gl10:glPolygonOffset_2( l_factor, l_units )
    RETURN NIL

    
METHOD glPopMatrix_0() CLASS JOGL10
        Self:f_gl10:glPopMatrix_0()
    RETURN NIL

    
METHOD glPushMatrix_0() CLASS JOGL10
        Self:f_gl10:glPushMatrix_0()
    RETURN NIL

    
METHOD glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels) CLASS JOGL10
        Self:f_gl10:glReadPixels_7( l_x, l_y, l_width, l_height, l_format, l_type, l_pixels )
    RETURN NIL

    
METHOD glRotatef_4(l_angle, l_x, l_y, l_z) CLASS JOGL10
        Self:f_gl10:glRotatef_4( l_angle, l_x, l_y, l_z )
    RETURN NIL

    
METHOD glRotatex_4(l_angle, l_x, l_y, l_z) CLASS JOGL10
        Self:f_gl10:glRotatef_4( l_angle, l_x, l_y, l_z )
    RETURN NIL

    
METHOD glSampleCoverage_2(l_value, l_invert) CLASS JOGL10
        Self:f_gl10:glSampleCoverage_2( l_value, l_invert )
    RETURN NIL

    
METHOD glScalef_3(l_x, l_y, l_z) CLASS JOGL10
        Self:f_gl10:glScalef_3( l_x, l_y, l_z )
    RETURN NIL

    
METHOD glScalex_3(l_x, l_y, l_z) CLASS JOGL10
        Self:f_gl10:glScalef_3( l_x, l_y, l_z )
    RETURN NIL

    
METHOD glScissor_4(l_x, l_y, l_width, l_height) CLASS JOGL10
        Self:f_gl10:glScissor_4( l_x, l_y, l_width, l_height )
    RETURN NIL

    
METHOD glShadeModel_1(l_mode) CLASS JOGL10
        Self:f_gl10:glShadeModel_1( l_mode )
    RETURN NIL

    
METHOD glStencilFunc_3(l_func, l_ref, l_mask) CLASS JOGL10
        Self:f_gl10:glStencilFunc_3( l_func, l_ref, l_mask )
    RETURN NIL

    
METHOD glStencilMask_1(l_mask) CLASS JOGL10
        Self:f_gl10:glStencilMask_1( l_mask )
    RETURN NIL

    
METHOD glStencilOp_3(l_fail, l_zfail, l_zpass) CLASS JOGL10
        Self:f_gl10:glStencilOp_3( l_fail, l_zfail, l_zpass )
    RETURN NIL

    
METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer) CLASS JOGL10
        Self:f_gl10:glTexCoordPointer_4( l_size, l_type, l_stride, l_pointer )
    RETURN NIL

    
METHOD glTexEnvf_3(l_target, l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glTexEnvf_3( l_target, l_pname, l_param )
    RETURN NIL

    
METHOD glTexEnvfv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL10
        Self:f_gl10:glTexEnvfv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glTexEnvfv_3(l_target, l_pname, l_params) CLASS JOGL10
        Self:f_gl10:glTexEnvfv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels) CLASS JOGL10
        Self:f_gl10:glTexImage2D_9( l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels )
    RETURN NIL

    
METHOD glTexParameterf_3(l_target, l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glTexParameterf_3( l_target, l_pname, l_param )
    RETURN NIL

    
METHOD glTexParameteri_3(l_target, l_pname, l_param) CLASS JOGL10
        Self:f_gl10:glTexParameteri_3( l_target, l_pname, l_param )
    RETURN NIL

    
METHOD glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels) CLASS JOGL10
        Self:f_gl10:glTexSubImage2D_9( l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels )
    RETURN NIL

    
METHOD glTranslatef_3(l_x, l_y, l_z) CLASS JOGL10
        Self:f_gl10:glTranslatef_3( l_x, l_y, l_z )
    RETURN NIL

    
METHOD glVertexPointer_4(l_size, l_type, l_stride, l_pointer) CLASS JOGL10
        Self:f_gl10:glVertexPointer_4( l_size, l_type, l_stride, l_pointer )
    RETURN NIL

    
METHOD glViewport_4(l_x, l_y, l_width, l_height) CLASS JOGL10
        Self:f_gl10:glViewport_4( l_x, l_y, l_width, l_height )
    RETURN NIL

    
METHOD glBegin_1(l_i) CLASS JOGL10
        Self:f_gl10:glBegin_1( l_i )
    RETURN NIL

    
METHOD glEnd_0() CLASS JOGL10
        Self:f_gl10:glEnd_0()
    RETURN NIL

    
METHOD glVertex3f_3(l_f, l_f2, l_f3) CLASS JOGL10
        Self:f_gl10:glVertex3f_3( l_f, l_f2, l_f3 )
    RETURN NIL

    
METHOD glPolygonMode_2(l_i, l_i1) CLASS JOGL10
        Self:f_gl10:glPolygonMode_2( l_i, l_i1 )
    RETURN NIL



