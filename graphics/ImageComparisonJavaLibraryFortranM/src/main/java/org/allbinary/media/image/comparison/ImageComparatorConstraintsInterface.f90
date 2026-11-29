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
! package org.allbinary.media.image.comparison
module ImageComparatorConstraintsInterface_m
  use JR_m
  use BufferedImage_m
  use GPoint_m
  use Rectangle_m
  use Color_m
  implicit none

  type, extends(JObject) :: ImageComparatorConstraintsInterface
  contains
    procedure :: jm_getMaxNonMatchingPixelDeltas_0 => ImageComparatorConstraintsInterface_jm_getMaxNonMatchi_4d750287
    procedure :: jm_isCollisionWithAvoidRectangles_1 => ImageComparatorConstraintsInterface_jm_isCollisionWith_234823ae
    procedure :: jm_isCollisionWithAvoidRectangles_1b => ImageComparatorConstraintsInterface_jm_isCollisionWith_45bc5274
    procedure :: jm_isColorAllowed_3 => ImageComparatorConstraintsInterface_jm_isColorAllowed_3
    procedure :: jm_isImageValid_1 => ImageComparatorConstraintsInterface_jm_isImageValid_1
    procedure :: jm_isFrameAllowed_1 => ImageComparatorConstraintsInterface_jm_isFrameAllowed_1
  end type


contains

  function ImageComparatorConstraintsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ImageComparatorConstraintsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ImageComparatorConstraintsInterface)
      jresult => object
    end select
  end function

  function ImageComparatorConstraintsInterface_jnew_0() result(this)
    class(ImageComparatorConstraintsInterface), pointer :: this
    allocate(this)
    this%jclass = 'ImageComparatorConstraintsInterface'
  end function

  recursive function ImageComparatorConstraintsInterface_jm_getMaxNonMatchi_4d750287(this) result(jresult)
    class(ImageComparatorConstraintsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: ImageComparatorConstraintsInterface.getMaxNonMatchingPixelDeltas'
  end function

  recursive function ImageComparatorConstraintsInterface_jm_isCollisionWith_234823ae(this, j_rectangle) result(jresult)
    class(ImageComparatorConstraintsInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    error stop 'AbstractMethodError: ImageComparatorConstraintsInterface.isCollisionWithAvoidRectangles'
  end function

  recursive function ImageComparatorConstraintsInterface_jm_isCollisionWith_45bc5274(this, j_point) result(jresult)
    class(ImageComparatorConstraintsInterface), target :: this
    class(GPoint), target, optional :: j_point
    logical :: jresult
    error stop 'AbstractMethodError: ImageComparatorConstraintsInterface.isCollisionWithAvoidRectangles'
  end function

  recursive function ImageComparatorConstraintsInterface_jm_isColorAllowed_3(this, j_frame, j_point, j_color) result(jresult)
    class(ImageComparatorConstraintsInterface), target :: this
    integer(4), value :: j_frame
    class(GPoint), target, optional :: j_point
    class(Color), target, optional :: j_color
    logical :: jresult
    error stop 'AbstractMethodError: ImageComparatorConstraintsInterface.isColorAllowed'
  end function

  recursive function ImageComparatorConstraintsInterface_jm_isImageValid_1(this, j_bufferedImage) result(jresult)
    class(ImageComparatorConstraintsInterface), target :: this
    class(BufferedImage), target, optional :: j_bufferedImage
    logical :: jresult
    error stop 'AbstractMethodError: ImageComparatorConstraintsInterface.isImageValid'
  end function

  recursive function ImageComparatorConstraintsInterface_jm_isFrameAllowed_1(this, j_frame) result(jresult)
    class(ImageComparatorConstraintsInterface), target :: this
    integer(4), value :: j_frame
    logical :: jresult
    error stop 'AbstractMethodError: ImageComparatorConstraintsInterface.isFrameAllowed'
  end function
end module ImageComparatorConstraintsInterface_m

