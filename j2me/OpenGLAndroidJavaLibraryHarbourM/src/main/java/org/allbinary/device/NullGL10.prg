// Generated Code Do Not Modify
// package org.allbinary.device
#include "hbclass.ch"

CREATE CLASS NullGL10 INHERIT JObject
   METHOD initFields_NullGL10()
   METHOD jifaces()
   METHOD jinit_NullGL10_0()
   METHOD glActiveTexture_1(l_texture)
   METHOD glAlphaFunc_2(l_func, l_ref)
   METHOD glAlphaFuncx_2(l_func, l_ref)
   METHOD glBindTexture_2(l_target, l_texture)
   METHOD glBlendFunc_2(l_sfactor, l_dfactor)
   METHOD glClear_1(l_mask)
   METHOD glClearColor_4(l_red, l_green, l_blue, l_alpha)
   METHOD glClearColorx_4(l_red, l_green, l_blue, l_alpha)
   METHOD glClearDepthf_1(l_depth)
   METHOD glClearDepthx_1(l_depth)
   METHOD glClearStencil_1(l_s)
   METHOD glClientActiveTexture_1(l_texture)
   METHOD glColor4f_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColor4x_4(l_red, l_green, l_blue, l_alpha)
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
   METHOD glDepthRangex_2(l_zNear, l_zFar)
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
   METHOD glFogx_2(l_pname, l_param)
   METHOD glFogxv_3(l_pname, l_params, l_offset)
   METHOD glFogxv_2(l_pname, l_params)
   METHOD glFrontFace_1(l_mode)
   METHOD glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glFrustumx_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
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
   METHOD glLightModelx_2(l_pname, l_param)
   METHOD glLightModelxv_3(l_pname, l_params, l_offset)
   METHOD glLightModelxv_2(l_pname, l_params)
   METHOD glLightf_3(l_light, l_pname, l_param)
   METHOD glLightfv_4(l_light, l_pname, l_params, l_offset)
   METHOD glLightfv_3(l_light, l_pname, l_params)
   METHOD glLightx_3(l_light, l_pname, l_param)
   METHOD glLightxv_4(l_light, l_pname, l_params, l_offset)
   METHOD glLightxv_3(l_light, l_pname, l_params)
   METHOD glLineWidth_1(l_width)
   METHOD glLineWidthx_1(l_width)
   METHOD glLoadIdentity_0()
   METHOD glLoadMatrixf_2(l_m, l_offset)
   METHOD glLoadMatrixf_1(l_m)
   METHOD glLoadMatrixx_2(l_m, l_offset)
   METHOD glLoadMatrixx_1(l_m)
   METHOD glLogicOp_1(l_opcode)
   METHOD glMaterialf_3(l_face, l_pname, l_param)
   METHOD glMaterialfv_4(l_face, l_pname, l_params, l_offset)
   METHOD glMaterialfv_3(l_face, l_pname, l_params)
   METHOD glMaterialx_3(l_face, l_pname, l_param)
   METHOD glMaterialxv_4(l_face, l_pname, l_params, l_offset)
   METHOD glMaterialxv_3(l_face, l_pname, l_params)
   METHOD glMatrixMode_1(l_mode)
   METHOD glMultMatrixf_2(l_m, l_offset)
   METHOD glMultMatrixf_1(l_m)
   METHOD glMultMatrixx_2(l_m, l_offset)
   METHOD glMultMatrixx_1(l_m)
   METHOD glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q)
   METHOD glMultiTexCoord4x_5(l_target, l_s, l_t, l_r, l_q)
   METHOD glNormal3f_3(l_nx, l_ny, l_nz)
   METHOD glNormal3x_3(l_nx, l_ny, l_nz)
   METHOD glNormalPointer_3(l_type, l_stride, l_pointer)
   METHOD glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glOrthox_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar)
   METHOD glPixelStorei_2(l_pname, l_param)
   METHOD glPointSize_1(l_size)
   METHOD glPointSizex_1(l_size)
   METHOD glPolygonOffset_2(l_factor, l_units)
   METHOD glPolygonOffsetx_2(l_factor, l_units)
   METHOD glPopMatrix_0()
   METHOD glPushMatrix_0()
   METHOD glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels)
   METHOD glRotatef_4(l_angle, l_x, l_y, l_z)
   METHOD glRotatex_4(l_angle, l_x, l_y, l_z)
   METHOD glSampleCoverage_2(l_value, l_invert)
   METHOD glSampleCoveragex_2(l_value, l_invert)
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
   METHOD glTexEnvx_3(l_target, l_pname, l_param)
   METHOD glTexEnvxv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexEnvxv_3(l_target, l_pname, l_params)
   METHOD glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels)
   METHOD glTexParameterf_3(l_target, l_pname, l_param)
   METHOD glTexParameterx_3(l_target, l_pname, l_param)
   METHOD glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels)
   METHOD glTranslatef_3(l_x, l_y, l_z)
   METHOD glTranslatex_3(l_x, l_y, l_z)
   METHOD glVertexPointer_4(l_size, l_type, l_stride, l_pointer)
   METHOD glViewport_4(l_x, l_y, l_width, l_height)
ENDCLASS

CREATE CLASS NullGL10_jstatics
   VAR f_NULL_GL10
   METHOD jclinit()
ENDCLASS

FUNCTION NullGL10_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullGL10_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullGL10_jstatics
    ::f_NULL_GL10 := NullGL10():jinit_NullGL10_0()
   RETURN Self

METHOD initFields_NullGL10() CLASS NullGL10
   NullGL10_jcls()
   RETURN Self

METHOD jifaces() CLASS NullGL10
   RETURN " GL10 " + ::JObject:jifaces()

METHOD jinit_NullGL10_0() CLASS NullGL10
   ::JObject:jinit_JObject_0()
   ::initFields_NullGL10()
   RETURN Self

    
METHOD glActiveTexture_1(l_texture) CLASS NullGL10
        RETURN NIL

    
METHOD glAlphaFunc_2(l_func, l_ref) CLASS NullGL10
        RETURN NIL

    
METHOD glAlphaFuncx_2(l_func, l_ref) CLASS NullGL10
    RETURN NIL

    
METHOD glBindTexture_2(l_target, l_texture) CLASS NullGL10
        RETURN NIL

    
METHOD glBlendFunc_2(l_sfactor, l_dfactor) CLASS NullGL10
        RETURN NIL

    
METHOD glClear_1(l_mask) CLASS NullGL10
        RETURN NIL

    
METHOD glClearColor_4(l_red, l_green, l_blue, l_alpha) CLASS NullGL10
        RETURN NIL

    
METHOD glClearColorx_4(l_red, l_green, l_blue, l_alpha) CLASS NullGL10
    RETURN NIL

    
METHOD glClearDepthf_1(l_depth) CLASS NullGL10
        RETURN NIL

    
METHOD glClearDepthx_1(l_depth) CLASS NullGL10
    RETURN NIL

    
METHOD glClearStencil_1(l_s) CLASS NullGL10
        RETURN NIL

    
METHOD glClientActiveTexture_1(l_texture) CLASS NullGL10
        RETURN NIL

    
METHOD glColor4f_4(l_red, l_green, l_blue, l_alpha) CLASS NullGL10
        RETURN NIL

    
METHOD glColor4x_4(l_red, l_green, l_blue, l_alpha) CLASS NullGL10
    RETURN NIL

    
METHOD glColorMask_4(l_red, l_green, l_blue, l_alpha) CLASS NullGL10
        RETURN NIL

    
METHOD glColorPointer_4(l_size, l_type, l_stride, l_pointer) CLASS NullGL10
        RETURN NIL

    
METHOD glCompressedTexImage2D_8(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_imageSize, l_data) CLASS NullGL10
        RETURN NIL

    
METHOD glCompressedTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_imageSize, l_data) CLASS NullGL10
        RETURN NIL

    
METHOD glCopyTexImage2D_8(l_target, l_level, l_internalformat, l_x, l_y, l_width, l_height, l_border) CLASS NullGL10
        RETURN NIL

    
METHOD glCopyTexSubImage2D_8(l_target, l_level, l_xoffset, l_yoffset, l_x, l_y, l_width, l_height) CLASS NullGL10
        RETURN NIL

    
METHOD glCullFace_1(l_mode) CLASS NullGL10
        RETURN NIL

    
METHOD glDeleteTextures_3(l_n, l_textures, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glDeleteTextures_2(l_n, l_textures) CLASS NullGL10
        RETURN NIL

    
METHOD glDepthFunc_1(l_func) CLASS NullGL10
        RETURN NIL

    
METHOD glDepthMask_1(l_flag) CLASS NullGL10
        RETURN NIL

    
METHOD glDepthRangef_2(l_zNear, l_zFar) CLASS NullGL10
        RETURN NIL

    
METHOD glDepthRangex_2(l_zNear, l_zFar) CLASS NullGL10
    RETURN NIL

    
METHOD glDisable_1(l_cap) CLASS NullGL10
        RETURN NIL

    
METHOD glDisableClientState_1(l_array) CLASS NullGL10
        RETURN NIL

    
METHOD glDrawArrays_3(l_mode, l_first, l_count) CLASS NullGL10
        RETURN NIL

    
METHOD glDrawElements_4(l_mode, l_count, l_type, l_indices) CLASS NullGL10
        RETURN NIL

    
METHOD glEnable_1(l_cap) CLASS NullGL10
        RETURN NIL

    
METHOD glEnableClientState_1(l_array) CLASS NullGL10
        RETURN NIL

    
METHOD glFinish_0() CLASS NullGL10
        RETURN NIL

    
METHOD glFlush_0() CLASS NullGL10
        RETURN NIL

    
METHOD glFogf_2(l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glFogfv_3(l_pname, l_params, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glFogfv_2(l_pname, l_params) CLASS NullGL10
        RETURN NIL

    
METHOD glFogx_2(l_pname, l_param) CLASS NullGL10
    RETURN NIL

    
METHOD glFogxv_3(l_pname, l_params, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glFogxv_2(l_pname, l_params) CLASS NullGL10
    RETURN NIL

    
METHOD glFrontFace_1(l_mode) CLASS NullGL10
        RETURN NIL

    
METHOD glFrustumf_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS NullGL10
        RETURN NIL

    
METHOD glFrustumx_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS NullGL10
    RETURN NIL

    
METHOD glGenTextures_3(l_n, l_textures, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glGenTextures_2(l_n, l_textures) CLASS NullGL10
        RETURN NIL

    
METHOD glGetError_0() CLASS NullGL10
        RETURN 0

    
METHOD glGetIntegerv_3(l_pname, l_params, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glGetIntegerv_2(l_pname, l_params) CLASS NullGL10
        RETURN NIL

    
METHOD glGetString_1(l_name) CLASS NullGL10
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING

    
METHOD glHint_2(l_target, l_mode) CLASS NullGL10
        RETURN NIL

    
METHOD glLightModelf_2(l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glLightModelfv_3(l_pname, l_params, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glLightModelfv_2(l_pname, l_params) CLASS NullGL10
        RETURN NIL

    
METHOD glLightModelx_2(l_pname, l_param) CLASS NullGL10
    RETURN NIL

    
METHOD glLightModelxv_3(l_pname, l_params, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glLightModelxv_2(l_pname, l_params) CLASS NullGL10
    RETURN NIL

    
METHOD glLightf_3(l_light, l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glLightfv_4(l_light, l_pname, l_params, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glLightfv_3(l_light, l_pname, l_params) CLASS NullGL10
        RETURN NIL

    
METHOD glLightx_3(l_light, l_pname, l_param) CLASS NullGL10
    RETURN NIL

    
METHOD glLightxv_4(l_light, l_pname, l_params, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glLightxv_3(l_light, l_pname, l_params) CLASS NullGL10
    RETURN NIL

    
METHOD glLineWidth_1(l_width) CLASS NullGL10
        RETURN NIL

    
METHOD glLineWidthx_1(l_width) CLASS NullGL10
    RETURN NIL

    
METHOD glLoadIdentity_0() CLASS NullGL10
        RETURN NIL

    
METHOD glLoadMatrixf_2(l_m, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glLoadMatrixf_1(l_m) CLASS NullGL10
        RETURN NIL

    
METHOD glLoadMatrixx_2(l_m, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glLoadMatrixx_1(l_m) CLASS NullGL10
    RETURN NIL

    
METHOD glLogicOp_1(l_opcode) CLASS NullGL10
        RETURN NIL

    
METHOD glMaterialf_3(l_face, l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glMaterialfv_4(l_face, l_pname, l_params, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glMaterialfv_3(l_face, l_pname, l_params) CLASS NullGL10
        RETURN NIL

    
METHOD glMaterialx_3(l_face, l_pname, l_param) CLASS NullGL10
    RETURN NIL

    
METHOD glMaterialxv_4(l_face, l_pname, l_params, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glMaterialxv_3(l_face, l_pname, l_params) CLASS NullGL10
    RETURN NIL

    
METHOD glMatrixMode_1(l_mode) CLASS NullGL10
        RETURN NIL

    
METHOD glMultMatrixf_2(l_m, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glMultMatrixf_1(l_m) CLASS NullGL10
        RETURN NIL

    
METHOD glMultMatrixx_2(l_m, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glMultMatrixx_1(l_m) CLASS NullGL10
    RETURN NIL

    
METHOD glMultiTexCoord4f_5(l_target, l_s, l_t, l_r, l_q) CLASS NullGL10
        RETURN NIL

    
METHOD glMultiTexCoord4x_5(l_target, l_s, l_t, l_r, l_q) CLASS NullGL10
    RETURN NIL

    
METHOD glNormal3f_3(l_nx, l_ny, l_nz) CLASS NullGL10
        RETURN NIL

    
METHOD glNormal3x_3(l_nx, l_ny, l_nz) CLASS NullGL10
    RETURN NIL

    
METHOD glNormalPointer_3(l_type, l_stride, l_pointer) CLASS NullGL10
        RETURN NIL

    
METHOD glOrthof_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS NullGL10
        RETURN NIL

    
METHOD glOrthox_6(l_left, l_right, l_bottom, l_top, l_zNear, l_zFar) CLASS NullGL10
    RETURN NIL

    
METHOD glPixelStorei_2(l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glPointSize_1(l_size) CLASS NullGL10
        RETURN NIL

    
METHOD glPointSizex_1(l_size) CLASS NullGL10
    RETURN NIL

    
METHOD glPolygonOffset_2(l_factor, l_units) CLASS NullGL10
        RETURN NIL

    
METHOD glPolygonOffsetx_2(l_factor, l_units) CLASS NullGL10
    RETURN NIL

    
METHOD glPopMatrix_0() CLASS NullGL10
        RETURN NIL

    
METHOD glPushMatrix_0() CLASS NullGL10
        RETURN NIL

    
METHOD glReadPixels_7(l_x, l_y, l_width, l_height, l_format, l_type, l_pixels) CLASS NullGL10
        RETURN NIL

    
METHOD glRotatef_4(l_angle, l_x, l_y, l_z) CLASS NullGL10
        RETURN NIL

    
METHOD glRotatex_4(l_angle, l_x, l_y, l_z) CLASS NullGL10
        RETURN NIL

    
METHOD glSampleCoverage_2(l_value, l_invert) CLASS NullGL10
        RETURN NIL

    
METHOD glSampleCoveragex_2(l_value, l_invert) CLASS NullGL10
    RETURN NIL

    
METHOD glScalef_3(l_x, l_y, l_z) CLASS NullGL10
        RETURN NIL

    
METHOD glScalex_3(l_x, l_y, l_z) CLASS NullGL10
        RETURN NIL

    
METHOD glScissor_4(l_x, l_y, l_width, l_height) CLASS NullGL10
        RETURN NIL

    
METHOD glShadeModel_1(l_mode) CLASS NullGL10
        RETURN NIL

    
METHOD glStencilFunc_3(l_func, l_ref, l_mask) CLASS NullGL10
        RETURN NIL

    
METHOD glStencilMask_1(l_mask) CLASS NullGL10
        RETURN NIL

    
METHOD glStencilOp_3(l_fail, l_zfail, l_zpass) CLASS NullGL10
        RETURN NIL

    
METHOD glTexCoordPointer_4(l_size, l_type, l_stride, l_pointer) CLASS NullGL10
        RETURN NIL

    
METHOD glTexEnvf_3(l_target, l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glTexEnvfv_4(l_target, l_pname, l_params, l_offset) CLASS NullGL10
        RETURN NIL

    
METHOD glTexEnvfv_3(l_target, l_pname, l_params) CLASS NullGL10
        RETURN NIL

    
METHOD glTexEnvx_3(l_target, l_pname, l_param) CLASS NullGL10
    RETURN NIL

    
METHOD glTexEnvxv_4(l_target, l_pname, l_params, l_offset) CLASS NullGL10
    RETURN NIL

    
METHOD glTexEnvxv_3(l_target, l_pname, l_params) CLASS NullGL10
    RETURN NIL

    
METHOD glTexImage2D_9(l_target, l_level, l_internalformat, l_width, l_height, l_border, l_format, l_type, l_pixels) CLASS NullGL10
        RETURN NIL

    
METHOD glTexParameterf_3(l_target, l_pname, l_param) CLASS NullGL10
        RETURN NIL

    
METHOD glTexParameterx_3(l_target, l_pname, l_param) CLASS NullGL10
    RETURN NIL

    
METHOD glTexSubImage2D_9(l_target, l_level, l_xoffset, l_yoffset, l_width, l_height, l_format, l_type, l_pixels) CLASS NullGL10
        RETURN NIL

    
METHOD glTranslatef_3(l_x, l_y, l_z) CLASS NullGL10
        RETURN NIL

    
METHOD glTranslatex_3(l_x, l_y, l_z) CLASS NullGL10
    RETURN NIL

    
METHOD glVertexPointer_4(l_size, l_type, l_stride, l_pointer) CLASS NullGL10
        RETURN NIL

    
METHOD glViewport_4(l_x, l_y, l_width, l_height) CLASS NullGL10
        RETURN NIL



