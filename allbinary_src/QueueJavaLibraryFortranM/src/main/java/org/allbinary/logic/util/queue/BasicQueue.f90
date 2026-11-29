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
! package org.allbinary.logic.util.queue
module BasicQueue_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(JObject) :: BasicQueue
    class(BasicArrayList), pointer :: f_queueVector => null()
  contains
    procedure :: jm_offer_1 => BasicQueue_jm_offer_1
    procedure :: jm_remove_1 => BasicQueue_jm_remove_1
    procedure :: jm_removeLast_0 => BasicQueue_jm_removeLast_0
  end type


contains

  function BasicQueue_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicQueue), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicQueue)
      jresult => object
    end select
  end function

  recursive function BasicQueue_jnew_0() result(this)
    class(BasicQueue), pointer :: this
    allocate(this)
    this%jclass = 'BasicQueue'
    this%f_queueVector => BasicArrayListD_jnew_0()
        continue
  end function

  recursive function BasicQueue_jm_offer_1(this, j_anyType) result(jresult)
    class(BasicQueue), target :: this
    class(JObject), target, optional :: j_anyType
    logical :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_queueVector%jm_add_1(j_anyType)
        jresult = .true.
        return
  end function

  recursive subroutine BasicQueue_jm_remove_1(this, j_anyType)
    class(BasicQueue), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardBoolean = this%f_queueVector%jm_remove_1(j_anyType)
  end subroutine

  recursive function BasicQueue_jm_removeLast_0(this) result(jresult)
    class(BasicQueue), target :: this
    class(JObject), pointer :: jresult
    class(JObject), pointer :: j_anyType
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_anyType => this%f_queueVector%jm_get_1((this%f_queueVector%jm_size_0() - 1))
        jdiscardBoolean = this%f_queueVector%jm_remove_1(j_anyType)
        jresult => j_anyType
        return
  end function
end module BasicQueue_m

