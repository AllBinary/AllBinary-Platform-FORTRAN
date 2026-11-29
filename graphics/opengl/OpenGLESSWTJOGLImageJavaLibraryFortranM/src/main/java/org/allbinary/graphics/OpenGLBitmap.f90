! Generated Code Do Not Modify
! package org.allbinary.graphics
module OpenGLBitmap_m
  use JR_m
  use Image_m
  use DisposalUtil_m
  use PlatformBitmapBase_m
  use SwtImmutableImage_m
  use SwtMutableImage_m
  implicit none

  type, extends(PlatformBitmapBase) :: OpenGLBitmap
    class(Image), pointer :: f_image => null()
  contains
    procedure :: jm_getImage_0 => OpenGLBitmap_jm_getImage_0
    procedure :: jm_getDepth_0 => OpenGLBitmap_jm_getDepth_0
    procedure :: jm_getPixels_7 => OpenGLBitmap_jm_getPixels_7
    procedure :: jm_setPixels_7 => OpenGLBitmap_jm_setPixels_7
    procedure :: jm_getWidth_0 => OpenGLBitmap_jm_getWidth_0
    procedure :: jm_getHeight_0 => OpenGLBitmap_jm_getHeight_0
    procedure :: jm_recycle_0 => OpenGLBitmap_jm_recycle_0
  end type


contains

  function OpenGLBitmap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLBitmap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLBitmap)
      jresult => object
    end select
  end function

  recursive function OpenGLBitmap_jnew_1(j_bitmap) result(this)
    class(JObject), target, optional :: j_bitmap
    class(OpenGLBitmap), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLBitmap'
    
        this%f_image => Image_jcast(j_bitmap)
  end function

  recursive function OpenGLBitmap_jm_getImage_0(this) result(jresult)
    class(OpenGLBitmap), target :: this
    class(Image), pointer :: jresult
        jresult => this%f_image
        return
  end function

  recursive function OpenGLBitmap_jm_getDepth_0(this) result(jresult)
    class(OpenGLBitmap), target :: this
    integer(4) :: jresult
    class(SwtImmutableImage), pointer :: j_immutableImage
    class(SwtMutableImage), pointer :: j_mutableImage
        if (this%f_image%jm_isMutable_0()) then
            j_mutableImage => SwtMutableImage_jcast(this%f_image)
            jresult = j_mutableImage%jm_getDepth_0()
            return
        else
            j_immutableImage => SwtImmutableImage_jcast(this%f_image)
            jresult = j_immutableImage%jm_getDepth_0()
            return
        end if
  end function

  recursive subroutine OpenGLBitmap_jm_getPixels_7(this, j_pixels, j_offset, j_stride, j_x, j_y, j_width, j_height)
    class(OpenGLBitmap), target :: this
    integer(4) :: j_pixels(:)
    integer(4), value :: j_offset
    integer(4), value :: j_stride
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(SwtImmutableImage), pointer :: j_immutableImage
    class(SwtMutableImage), pointer :: j_mutableImage
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (this%f_image%jm_isMutable_0()) then
            j_mutableImage => SwtMutableImage_jcast(this%f_image)
            call j_mutableImage%jm_getRGB_7(j_pixels, j_offset, j_stride, j_x, j_y, j_width, j_height)
        else
            j_immutableImage => SwtImmutableImage_jcast(this%f_image)
            call j_immutableImage%jm_getRGB_7(j_pixels, j_offset, j_stride, j_x, j_y, j_width, j_height)
        end if
  end subroutine

  recursive subroutine OpenGLBitmap_jm_setPixels_7(this, j_pixels, j_offset, j_stride, j_x, j_y, j_width, j_height)
    class(OpenGLBitmap), target :: this
    integer(4) :: j_pixels(:)
    integer(4), value :: j_offset
    integer(4), value :: j_stride
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_width
    integer(4), value :: j_height
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_image%jm_setRGB2_7(j_pixels, j_offset, j_height, j_x, j_y, j_width, j_height)
  end subroutine

  recursive function OpenGLBitmap_jm_getWidth_0(this) result(jresult)
    class(OpenGLBitmap), target :: this
    integer(4) :: jresult
        jresult = this%f_image%jm_getWidth_0()
        return
  end function

  recursive function OpenGLBitmap_jm_getHeight_0(this) result(jresult)
    class(OpenGLBitmap), target :: this
    integer(4) :: jresult
        jresult = this%f_image%jm_getHeight_0()
        return
  end function

  recursive subroutine OpenGLBitmap_jm_recycle_0(this)
    class(OpenGLBitmap), target :: this
    class(DisposalUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => DisposalUtil_jm_getInstance_0()
        call jtemp1%jm_disposeImage_1(this%f_image)
  end subroutine
end module OpenGLBitmap_m

