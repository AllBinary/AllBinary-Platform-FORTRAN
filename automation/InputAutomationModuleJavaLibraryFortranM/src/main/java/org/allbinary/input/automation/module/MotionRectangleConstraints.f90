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
! package org.allbinary.input.automation.module
module MotionRectangleConstraints_m
  use JR_m
  use BufferedImage_m
  use MotionRectangleConstraintsInterface_m
  use Long_m
  use Dimension_m
  use Rectangle_m
  implicit none

  type, extends(MotionRectangleConstraintsInterface) :: MotionRectangleConstraints
    class(Dimension), pointer :: f_minDimension => null()
    class(Dimension), pointer :: f_maxDimension => null()
    integer(4) :: f_maxMotionRectangles = 0
    integer(4) :: f_minArea = 0
  contains
    procedure :: jm_getMinDimension_0 => MotionRectangleConstraints_jm_getMinDimension_0
    procedure :: jm_getMaxDimension_0 => MotionRectangleConstraints_jm_getMaxDimension_0
    procedure :: jm_isTooSmall_1 => MotionRectangleConstraints_jm_isTooSmall_1
    procedure :: jm_isAreaTooSmall_1 => MotionRectangleConstraints_jm_isAreaTooSmall_1
    procedure :: jm_isTooBig_1 => MotionRectangleConstraints_jm_isTooBig_1
    procedure :: jm_isValid_3 => MotionRectangleConstraints_jm_isValid_3
    procedure :: jm_setMinDimension_1 => MotionRectangleConstraints_jm_setMinDimension_1
    procedure :: jm_setMaxDimension_1 => MotionRectangleConstraints_jm_setMaxDimension_1
    procedure :: jm_getMaxMotionRectangles_0 => MotionRectangleConstraints_jm_getMaxMotionRectangles_0
    procedure :: jm_setMaxMotionRectangles_1 => MotionRectangleConstraints_jm_setMaxMotionRectangles_1
    procedure :: jm_getMinArea_0 => MotionRectangleConstraints_jm_getMinArea_0
    procedure :: jm_setMinArea_1 => MotionRectangleConstraints_jm_setMinArea_1
  end type


contains

  function MotionRectangleConstraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MotionRectangleConstraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MotionRectangleConstraints)
      jresult => object
    end select
  end function

  recursive function MotionRectangleConstraints_jnew_0() result(this)
    class(MotionRectangleConstraints), pointer :: this
    allocate(this)
    this%jclass = 'MotionRectangleConstraints'
    
    
    
    
        continue
  end function

  recursive function MotionRectangleConstraints_jm_getMinDimension_0(this) result(jresult)
    class(MotionRectangleConstraints), target :: this
    class(Dimension), pointer :: jresult
        jresult => this%f_minDimension
        return
  end function

  recursive function MotionRectangleConstraints_jm_getMaxDimension_0(this) result(jresult)
    class(MotionRectangleConstraints), target :: this
    class(Dimension), pointer :: jresult
        jresult => this%f_maxDimension
        return
  end function

  recursive function MotionRectangleConstraints_jm_isTooSmall_1(this, j_rectangle) result(jresult)
    class(MotionRectangleConstraints), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    class(Dimension), pointer :: jtemp1
    class(Dimension), pointer :: jtemp2
    logical :: jsc_N66895
        jtemp1 => this%jm_getMinDimension_0()
        jsc_N66895 = (j_rectangle%f_width < jtemp1%f_width)
        if (.not. jsc_N66895) then
            jtemp2 => this%jm_getMinDimension_0()
            jsc_N66895 = (j_rectangle%f_height < jtemp2%f_height)
        end if
        if (jsc_N66895) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function MotionRectangleConstraints_jm_isAreaTooSmall_1(this, j_rectangle) result(jresult)
    class(MotionRectangleConstraints), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
        if (((j_rectangle%f_width * j_rectangle%f_height) < this%jm_getMinArea_0())) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function MotionRectangleConstraints_jm_isTooBig_1(this, j_rectangle) result(jresult)
    class(MotionRectangleConstraints), target :: this
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
    class(Dimension), pointer :: jtemp3
    class(Dimension), pointer :: jtemp4
    logical :: jsc_N67197
        jtemp3 => this%jm_getMaxDimension_0()
        jsc_N67197 = (j_rectangle%f_width > jtemp3%f_width)
        if (.not. jsc_N67197) then
            jtemp4 => this%jm_getMaxDimension_0()
            jsc_N67197 = (j_rectangle%f_height > jtemp4%f_height)
        end if
        if (jsc_N67197) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function MotionRectangleConstraints_jm_isValid_3(this, j_frame, j_bufferedImage, j_rectangle) result(jresult)
    class(MotionRectangleConstraints), target :: this
    integer(8), value :: j_frame
    class(BufferedImage), target, optional :: j_bufferedImage
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive subroutine MotionRectangleConstraints_jm_setMinDimension_1(this, j_minDimension)
    class(MotionRectangleConstraints), target :: this
    class(Dimension), target, optional :: j_minDimension
        this%f_minDimension => j_minDimension
  end subroutine

  recursive subroutine MotionRectangleConstraints_jm_setMaxDimension_1(this, j_maxDimension)
    class(MotionRectangleConstraints), target :: this
    class(Dimension), target, optional :: j_maxDimension
        this%f_maxDimension => j_maxDimension
  end subroutine

  recursive function MotionRectangleConstraints_jm_getMaxMotionRectangles_0(this) result(jresult)
    class(MotionRectangleConstraints), target :: this
    integer(4) :: jresult
        jresult = this%f_maxMotionRectangles
        return
  end function

  recursive subroutine MotionRectangleConstraints_jm_setMaxMotionRectangles_1(this, j_maxMotionRectangles)
    class(MotionRectangleConstraints), target :: this
    integer(4), value :: j_maxMotionRectangles
        this%f_maxMotionRectangles = j_maxMotionRectangles
  end subroutine

  recursive function MotionRectangleConstraints_jm_getMinArea_0(this) result(jresult)
    class(MotionRectangleConstraints), target :: this
    integer(4) :: jresult
        jresult = this%f_minArea
        return
  end function

  recursive subroutine MotionRectangleConstraints_jm_setMinArea_1(this, j_minArea)
    class(MotionRectangleConstraints), target :: this
    integer(4), value :: j_minArea
        this%f_minArea = j_minArea
  end subroutine
end module MotionRectangleConstraints_m

