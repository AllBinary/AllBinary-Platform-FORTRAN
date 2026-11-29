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
! package org.allbinary.logic.control.workflow
module StoreWorkFlowInterface_m
  use JR_m
  use WorkFlowInterface_m
  implicit none

  type, extends(WorkFlowInterface) :: StoreWorkFlowInterface
  contains
    procedure :: jm_getStoreName_0 => StoreWorkFlowInterface_jm_getStoreName_0
  end type


contains

  function StoreWorkFlowInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreWorkFlowInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreWorkFlowInterface)
      jresult => object
    end select
  end function

  function StoreWorkFlowInterface_jnew_0() result(this)
    class(StoreWorkFlowInterface), pointer :: this
    allocate(this)
    this%jclass = 'StoreWorkFlowInterface'
  end function

  recursive function StoreWorkFlowInterface_jm_getStoreName_0(this) result(jresult)
    class(StoreWorkFlowInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: StoreWorkFlowInterface.getStoreName'
  end function
end module StoreWorkFlowInterface_m

