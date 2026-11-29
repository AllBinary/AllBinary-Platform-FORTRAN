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
! package org.allbinary.input.automation.module.generic.constraints
module NoMotionRectangleConstraints_m
  use JR_m
  use BufferedImage_m
  use MotionRectangleConstraints_m
  use Integer_m
  use Long_m
  use Dimension_m
  use Rectangle_m
  implicit none

  type, extends(MotionRectangleConstraints) :: NoMotionRectangleConstraints
  contains
    procedure :: jm_isValid_3 => NoMotionRectangleConstraints_jm_isValid_3
  end type


contains

  function NoMotionRectangleConstraints_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NoMotionRectangleConstraints), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NoMotionRectangleConstraints)
      jresult => object
    end select
  end function

  recursive function NoMotionRectangleConstraints_jnew_0() result(this)
    class(NoMotionRectangleConstraints), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'NoMotionRectangleConstraints'
        call this%jm_setMinDimension_1(Dimension_jnew_2(0, 0))
        call this%jm_setMinArea_1(0)
        call this%jm_setMaxDimension_1(Dimension_jnew_2(Integer_jstatic_MAX_VALUE(), Integer_jstatic_MAX_VALUE()))
        call this%jm_setMaxMotionRectangles_1(Integer_jstatic_MAX_VALUE())
  end function

  recursive function NoMotionRectangleConstraints_jm_isValid_3(this, j_frame, j_bufferedImage, j_rectangle) result(jresult)
    class(NoMotionRectangleConstraints), target :: this
    integer(8), value :: j_frame
    class(BufferedImage), target, optional :: j_bufferedImage
    class(Rectangle), target, optional :: j_rectangle
    logical :: jresult
        jresult = .true.
        return
  end function
end module NoMotionRectangleConstraints_m

function NoMotionRectangleConstraints_jnew_0_jext() result(this)
  use NoMotionRectangleConstraints_m, only: JObject, NoMotionRectangleConstraints_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => NoMotionRectangleConstraints_jnew_0()
end function

