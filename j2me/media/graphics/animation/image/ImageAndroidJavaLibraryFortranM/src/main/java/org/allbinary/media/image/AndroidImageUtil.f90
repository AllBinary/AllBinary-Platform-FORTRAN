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
! package org.allbinary.media.image
module AndroidImageUtil_m
  use JR_m
  use Bitmap_m
  use Canvas_m
  use Color_m
  use Matrix_m
  use Paint_m
  use Image_m
  use AndroidImageInterface_m
  implicit none

  type, extends(JObject) :: AndroidImageUtil
  contains
    procedure :: jm_paintBitmap_3 => AndroidImageUtil_jm_paintBitmap_3
    procedure :: jm_paint_3 => AndroidImageUtil_jm_paint_3
    procedure :: jm_rotate_4 => AndroidImageUtil_jm_rotate_4
  end type

  class(AndroidImageUtil), pointer, save :: AndroidImageUtil_jcell_instance => null()
  logical, save :: AndroidImageUtil_jset_instance = .false.

contains

  function AndroidImageUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidImageUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidImageUtil)
      jresult => object
    end select
  end function

  function AndroidImageUtil_jstatic_instance() result(jresult)
    class(AndroidImageUtil), pointer :: jresult
    if (.not. AndroidImageUtil_jset_instance) then
      AndroidImageUtil_jset_instance = .true.
      AndroidImageUtil_jcell_instance => AndroidImageUtil_jnew_0()
    end if
    jresult => AndroidImageUtil_jcell_instance
  end function

  subroutine AndroidImageUtil_jsetstatic_instance(jvalue)
    class(AndroidImageUtil), target, optional :: jvalue
    AndroidImageUtil_jset_instance = .true.
    if (present(jvalue)) then
      AndroidImageUtil_jcell_instance => jvalue
    else
      AndroidImageUtil_jcell_instance => null()
    end if
  end subroutine

  function AndroidImageUtil_jnew_0() result(this)
    class(AndroidImageUtil), pointer :: this
    allocate(this)
    this%jclass = 'AndroidImageUtil'
  end function

  recursive function AndroidImageUtil_jm_getInstance_0() result(jresult)
    class(AndroidImageUtil), pointer :: jresult
        jresult => AndroidImageUtil_jstatic_instance()
        return
  end function

  recursive subroutine AndroidImageUtil_jm_paintBitmap_3(this, j_bitmap, j_originalBitmap, j_paint)
    class(AndroidImageUtil), target :: this
    class(Bitmap), target, optional :: j_bitmap
    class(Bitmap), target, optional :: j_originalBitmap
    class(Paint), target, optional :: j_paint
    class(Canvas), pointer :: j_canvas
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_bitmap%jm_eraseColor_1(Color_jstatic_TRANSPARENT())
        j_canvas => Canvas_jnew_0()
        call j_canvas%jm_setBitmap_1(j_bitmap)
        call j_canvas%jm_drawBitmap_4(j_originalBitmap, 0.0, 0.0, j_paint)
  end subroutine

  recursive subroutine AndroidImageUtil_jm_paint_3(this, j_image, j_originalImage, j_paint)
    class(AndroidImageUtil), target :: this
    class(Image), target, optional :: j_image
    class(Image), target, optional :: j_originalImage
    class(Paint), target, optional :: j_paint
    class(AndroidImageInterface), pointer :: j_androidImage
    class(Canvas), pointer :: j_canvas
    class(AndroidImageInterface), pointer :: j_originalAndroidImage
    class(Bitmap), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_androidImage => AndroidImageInterface_jcast(j_image)
        jtemp1 => j_androidImage%jm_getBitmap_0()
        call jtemp1%jm_eraseColor_1(Color_jstatic_TRANSPARENT())
        j_canvas => j_androidImage%jm_getCanvas_0()
        j_originalAndroidImage => AndroidImageInterface_jcast(j_originalImage)
        call j_canvas%jm_drawBitmap_4(j_originalAndroidImage%jm_getBitmap_0(), 0.0, 0.0, j_paint)
  end subroutine

  recursive subroutine AndroidImageUtil_jm_rotate_4(this, j_image, j_originalImage, j_matrix, j_paint)
    class(AndroidImageUtil), target :: this
    class(Image), target, optional :: j_image
    class(Image), target, optional :: j_originalImage
    class(Matrix), target, optional :: j_matrix
    class(Paint), target, optional :: j_paint
    class(AndroidImageInterface), pointer :: j_androidImage
    class(Canvas), pointer :: j_canvas
    class(AndroidImageInterface), pointer :: j_originalAndroidImage
    class(Bitmap), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_androidImage => AndroidImageInterface_jcast(j_image)
        jtemp2 => j_androidImage%jm_getBitmap_0()
        call jtemp2%jm_eraseColor_1(Color_jstatic_TRANSPARENT())
        j_canvas => j_androidImage%jm_getCanvas_0()
        jdiscardString = j_canvas%jm_concat_1(j_matrix)
        j_originalAndroidImage => AndroidImageInterface_jcast(j_originalImage)
        call j_canvas%jm_drawBitmap_4(j_originalAndroidImage%jm_getBitmap_0(), 0.0, 0.0, j_paint)
  end subroutine
end module AndroidImageUtil_m

