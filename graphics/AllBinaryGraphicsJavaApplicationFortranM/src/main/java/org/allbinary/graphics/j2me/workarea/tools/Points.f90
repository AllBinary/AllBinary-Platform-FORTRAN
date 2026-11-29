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
! package org.allbinary.graphics.j2me.workarea.tools
module Points_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use PointsInterface_m
  implicit none

  type, extends(PointsInterface) :: Points
    class(BasicArrayList), pointer :: f_pointVector => null()
  contains
    procedure :: jm_init_0 => Points_jm_init_0
    procedure :: jm_getPoints_0 => Points_jm_getPoints_0
    procedure :: jm_addPoints_1 => Points_jm_addPoints_1
    procedure :: jm_isValid_0 => Points_jm_isValid_0
    procedure :: jm_getSize_0 => Points_jm_getSize_0
  end type


contains

  function Points_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Points), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Points)
      jresult => object
    end select
  end function

  recursive function Points_jnew_0() result(this)
    class(Points), pointer :: this
    allocate(this)
    this%jclass = 'Points'
    
        this%f_pointVector => BasicArrayListD_jnew_0()
  end function

  recursive subroutine Points_jm_init_0(this)
    class(Points), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_pointVector%jm_clear_0()
  end subroutine

  recursive function Points_jm_getPoints_0(this) result(jresult)
    class(Points), target :: this
    class(BasicArrayList), pointer :: jresult
        jresult => this%f_pointVector
        return
  end function

  recursive subroutine Points_jm_addPoints_1(this, j_vector)
    class(Points), target :: this
    class(BasicArrayList), target, optional :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_pointVector%jm_addAll2_1(j_vector)
  end subroutine

  recursive function Points_jm_isValid_0(this) result(jresult)
    class(Points), target :: this
    logical :: jresult
        if ((this%f_pointVector%jm_size_0() > 1)) then
            jresult = .true.
            return
        else
            jresult = .false.
            return
        end if
  end function

  recursive function Points_jm_getSize_0(this) result(jresult)
    class(Points), target :: this
    integer(4) :: jresult
        jresult = this%f_pointVector%jm_size_0()
        return
  end function
end module Points_m

