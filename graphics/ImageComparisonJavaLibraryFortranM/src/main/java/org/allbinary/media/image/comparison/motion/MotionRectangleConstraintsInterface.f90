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
! package org.allbinary.media.image.comparison.motion
module MotionRectangleConstraintsInterface_m
  use JR_m
  use BufferedImage_m
  use Long_m
  use Dimension_m
  use Rectangle_m
  implicit none

  type, extends(JObject) :: MotionRectangleConstraintsInterface
  contains
    procedure :: jm_getMaxMotionRectangles_0 => MotionRectangleConstraintsInterface_jm_getMaxMotionRectangles_0
    procedure :: jm_getMinDimension_0 => MotionRectangleConstraintsInterface_jm_getMinDimension_0
    procedure :: jm_getMinArea_0 => MotionRectangleConstraintsInterface_jm_getMinArea_0
    procedure :: jm_getMaxDimension_0 => MotionRectangleConstraintsInterface_jm_getMaxDimension_0
    procedure :: jm_isTooSmall_1 => MotionRectangleConstraintsInterface_jm_isTooSmall_1
    procedure :: jm_isAreaTooSmall_1 => MotionRectangleConstraintsInterface_jm_isAreaTooSmall_1
    procedure :: jm_isTooBig_1 => MotionRectangleConstraintsInterface_jm_isTooBig_1
    procedure :: jm_isValid_3 => MotionRectangleConstraintsInterface_jm_isValid_3
  end type


contains

  function MotionRectangleConstraintsInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectangleConstraintsInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectangleConstraintsInterface)
      jresult => object
    end select
  end function

  function MotionRectangleConstraintsInterface_jnew_0() result(this)
    class(MotionRectangleConstraintsInterface), pointer :: this
    allocate(this)
    this%jclass = 'MotionRectangleConstraintsInterface'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_getMaxMotionRectangles_0(this) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.getMaxMotionRectangles'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_getMinDimension_0(this) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    class(Dimension), pointer :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.getMinDimension'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_getMinArea_0(this) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    integer(4) :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.getMinArea'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_getMaxDimension_0(this) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    class(Dimension), pointer :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.getMaxDimension'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_isTooSmall_1(this, j_rectangle) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.isTooSmall'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_isAreaTooSmall_1(this, j_rectangle) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.isAreaTooSmall'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_isTooBig_1(this, j_rectangle) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.isTooBig'
  end function

  recursive function MotionRectangleConstraintsInterface_jm_isValid_3(this, j_frame, j_bufferedImage, j_rectangle) result(jresult)
    class(MotionRectangleConstraintsInterface), target :: this
    integer(8), value :: j_frame
    class(BufferedImage), target, optional :: j_bufferedImage
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    error stop 'AbstractMethodError: MotionRectangleConstraintsInterface.isValid'
  end function
end module MotionRectangleConstraintsInterface_m

