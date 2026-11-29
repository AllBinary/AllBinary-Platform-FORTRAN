!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.image.opengles
module OpenGLImageCache_m
  use JR_m
  use InputStream_m
  use GL10_m
  use Image_m
  use NullImage_m
  use NullGL10_m
  use AllBinaryRendererBase3_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use ImageCache_m
  use ImageCacheFactory_m
  use PreResourceImageUtil_m
  use SynchObject_m
  use OpenGLESImage_m
  implicit none

  type, extends(ImageCache) :: OpenGLImageCache
    class(ImageCache), pointer :: f_imageCache => null()
    class(PreResourceImageUtil), pointer :: f_preResourceImageUtil => null()
    class(GL10), pointer :: f_gl => null()
    class(BasicArrayList), pointer :: f_list => null()
    class(AllBinaryRendererBase3), pointer :: f_renderer => null()
  contains
    procedure :: jm_addListener_1 => OpenGLImageCache_jm_addListener_1
    procedure :: jm_update_1 => OpenGLImageCache_jm_update_1
    procedure :: jm_createImage_3 => OpenGLImageCache_jm_createImage_3
    procedure :: jm_createImageFromInputStream_2 => OpenGLImageCache_jm_createImageFromInputStream_2
    procedure :: jm_getGlP_0 => OpenGLImageCache_jm_getGlP_0
    procedure :: jm_init_1 => OpenGLImageCache_jm_init_1
  end type


contains

  function OpenGLImageCache_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLImageCache), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLImageCache)
      jresult => object
    end select
  end function

  recursive function OpenGLImageCache_jnew_0() result(this)
    class(OpenGLImageCache), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLImageCache'
    this%f_imageCache => ImageCacheFactory_jm_getInstance_0()
    this%f_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
    this%f_gl => NullGL10_jstatic_NULL_GL10()
    this%f_lock => SynchObject_jnew_0()
    this%f_list => BasicArrayListD_jnew_0()
    this%f_renderer => AllBinaryRendererBase3_jnew_0()
        continue
  end function

  recursive subroutine OpenGLImageCache_jm_addListener_1(this, j_renderer)
    class(OpenGLImageCache), target :: this
    class(JObject), target, optional :: j_renderer
        this%f_renderer => AllBinaryRendererBase3_jcast(j_renderer)
  end subroutine

  recursive subroutine OpenGLImageCache_jm_update_1(this, j_gl)
    class(OpenGLImageCache), target :: this
    class(GL10), target, optional :: j_gl
    class(OpenGLESImage), pointer :: j_openGLESImage
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_gl => j_gl
        continue ! synchronized
            j_index = (this%f_list%jm_size_0() - 1)
            do while ((j_index >= 0))
                j_openGLESImage => OpenGLESImage_jcast(this%f_list%f_objectArray((j_index) + 1)%v)
                if ((.not. JR_same(j_openGLESImage, OpenGLESImage_jstatic_NULL_OPENGL_IMAGE()))) then
                    call j_openGLESImage%jm_set_1(j_gl)
                end if
                j_index = j_index - 1
            end do
  end subroutine

  recursive function OpenGLImageCache_jm_createImage_3(this, j_caller, j_width, j_height) result(jresult)
    class(OpenGLImageCache), target :: this
    character(len=*), intent(in) :: j_caller
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(Image), pointer :: jresult
    integer(4) :: j_textureSize
    class(Image), pointer :: j_image2
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_textureSize = j_width
        if ((j_height > j_width)) then
            j_textureSize = j_height
        end if
        do while (((mod(j_textureSize, 4)) /= 0))
            j_textureSize = j_textureSize + 1
        end do
        j_width = j_textureSize
        j_height = j_textureSize
        j_image2 => this%f_imageCache%jm_get_3(j_caller, j_width, j_height)
        j_image => this%f_preResourceImageUtil%jm_encapsulate_1(j_image2)
        continue ! synchronized
            if ((.not. JR_same(j_image, NullImage_jstatic_NULL_IMAGE()))) then
                jdiscardBoolean = this%f_list%jm_add_1(j_image)
            end if
        jresult => j_image
        return
  end function

  recursive function OpenGLImageCache_jm_createImageFromInputStream_2(this, j_key, j_inputStream) result(jresult)
    class(OpenGLImageCache), target :: this
    class(JObject), target, optional :: j_key
    class(InputStream), target, optional :: j_inputStream
    class(Image), pointer :: jresult
    class(Image), pointer :: j_cachedImage
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_cachedImage => this%f_imageCache%jm_getWithKey_1(j_key)
        j_image => this%f_preResourceImageUtil%jm_encapsulate_1(j_cachedImage)
        continue ! synchronized
            if ((.not. JR_same(j_image, NullImage_jstatic_NULL_IMAGE()))) then
                jdiscardBoolean = this%f_list%jm_add_1(j_image)
            end if
        jresult => j_image
        return
  end function

  recursive function OpenGLImageCache_jm_getGlP_0(this) result(jresult)
    class(OpenGLImageCache), target :: this
    class(GL10), pointer :: jresult
        jresult => this%f_gl
        return
  end function

  recursive subroutine OpenGLImageCache_jm_init_1(this, j_image)
    class(OpenGLImageCache), target :: this
    class(Image), target, optional :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            continue ! synchronized
                if (this%f_list%jm_contains_1(j_image)) then
                    error stop JR_toString(JR_newJObject('RuntimeException'))
                end if
                jdiscardBoolean = this%f_list%jm_add_1(j_image)
            call this%f_renderer%jm_add_1(j_image)
  end subroutine
end module OpenGLImageCache_m

function OpenGLImageCache_jnew_0_jext() result(this)
  use OpenGLImageCache_m, only: JObject, OpenGLImageCache_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => OpenGLImageCache_jnew_0()
end function

