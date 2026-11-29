! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.geological.resources
module GeologicalResource_m
  use JR_m
  use Integer_m
  implicit none

  type, extends(JObject) :: GeologicalResource
    integer(4) :: f_total = 0
    integer(4) :: f_initTotal = 0
  contains
    procedure :: jm_init_0 => GeologicalResource_jm_init_0
    procedure :: jm_add_1 => GeologicalResource_jm_add_1
    procedure :: jm_remove_1 => GeologicalResource_jm_remove_1
    procedure :: jm_getTotal_0 => GeologicalResource_jm_getTotal_0
    procedure :: jm_setTotal_1 => GeologicalResource_jm_setTotal_1
  end type


contains

  function GeologicalResource_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeologicalResource), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeologicalResource)
      jresult => object
    end select
  end function

  recursive function GeologicalResource_jnew_1(j_initTotal) result(this)
    integer(4), value :: j_initTotal
    class(GeologicalResource), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GeologicalResource'
    
    
        this%f_initTotal = j_initTotal
        call this%jm_init_0()
  end function

  recursive subroutine GeologicalResource_jm_init_0(this)
    class(GeologicalResource), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setTotal_1(this%f_initTotal)
  end subroutine

  recursive subroutine GeologicalResource_jm_add_1(this, j_value)
    class(GeologicalResource), target :: this
    integer(4), value :: j_value
    integer(4) :: j_max
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_max = Integer_jstatic_MAX_VALUE()
        if (((this%jm_getTotal_0() + j_value) > j_max)) then
            call this%jm_setTotal_1(j_max)
        else
            call this%jm_setTotal_1((this%jm_getTotal_0() + j_value))
        end if
  end subroutine

  recursive subroutine GeologicalResource_jm_remove_1(this, j_value)
    class(GeologicalResource), target :: this
    integer(4), value :: j_value
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (((this%jm_getTotal_0() - j_value) < 0)) then
            call this%jm_setTotal_1(0)
        else
            call this%jm_setTotal_1((this%jm_getTotal_0() - j_value))
        end if
  end subroutine

  recursive function GeologicalResource_jm_getTotal_0(this) result(jresult)
    class(GeologicalResource), target :: this
    integer(4) :: jresult
        jresult = this%f_total
        return
  end function

  recursive subroutine GeologicalResource_jm_setTotal_1(this, j_total)
    class(GeologicalResource), target :: this
    integer(4), value :: j_total
        this%f_total = j_total
  end subroutine
end module GeologicalResource_m

