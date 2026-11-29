! 
! AllBinary Open License Version 1 
! Copyright (c) 2007 AllBinary 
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
! package org.allbinary.input.motion.button
module TouchButtonsListBuilder_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use BaseTouchInput_m
  implicit none

  type, extends(BaseTouchInput) :: TouchButtonsListBuilder
    class(BasicArrayList), pointer :: f_baseTouchInputList => null()
  contains
    procedure :: jm_addList_1 => TouchButtonsListBuilder_jm_addList_1
    procedure :: jm_add_1 => TouchButtonsListBuilder_jm_add_1
  end type


contains

  function TouchButtonsListBuilder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TouchButtonsListBuilder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TouchButtonsListBuilder)
      jresult => object
    end select
  end function

  function TouchButtonsListBuilder_jnew_0() result(this)
    class(TouchButtonsListBuilder), pointer :: this
    allocate(this)
    this%jclass = 'TouchButtonsListBuilder'
    this%f_baseTouchInputList => BasicArrayListD_jnew_0()
  end function

  recursive subroutine TouchButtonsListBuilder_jm_addList_1(this, j_list)
    class(TouchButtonsListBuilder), target :: this
    class(BasicArrayList), target, optional :: j_list
    integer(4) :: j_size
    class(BaseTouchInput), pointer :: j_baseTouchInput
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_size = this%f_baseTouchInputList%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_baseTouchInput => BaseTouchInput_jcast(this%f_baseTouchInputList%jm_get_1(j_index))
            jdiscardBoolean = j_list%jm_addAllList_1(j_baseTouchInput%jm_getList_0())
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine TouchButtonsListBuilder_jm_add_1(this, j_baseTouchInput)
    class(TouchButtonsListBuilder), target :: this
    class(BaseTouchInput), target, optional :: j_baseTouchInput
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_baseTouchInputList%jm_add_1(j_baseTouchInput)
  end subroutine
end module TouchButtonsListBuilder_m

function TouchButtonsListBuilder_jnew_0_jext() result(this)
  use TouchButtonsListBuilder_m, only: JObject, TouchButtonsListBuilder_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TouchButtonsListBuilder_jnew_0()
end function

