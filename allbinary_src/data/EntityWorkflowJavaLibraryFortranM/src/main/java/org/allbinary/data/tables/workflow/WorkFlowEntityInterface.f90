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
! package org.allbinary.data.tables.workflow
module WorkFlowEntityInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use BasicDataTableInterface_m
  use WorkFlowInterface_m
  use LicensingException_m
  implicit none

  type, extends(BasicDataTableInterface) :: WorkFlowEntityInterface
  contains
    procedure :: jm_get_1 => WorkFlowEntityInterface_jm_get_1
    procedure :: jm_get_2 => WorkFlowEntityInterface_jm_get_2
    procedure :: jm_delete_2 => WorkFlowEntityInterface_jm_delete_2
    procedure :: jm_insert_1 => WorkFlowEntityInterface_jm_insert_1
    procedure :: jm_update_1 => WorkFlowEntityInterface_jm_update_1
  end type


contains

  function WorkFlowEntityInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowEntityInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowEntityInterface)
      jresult => object
    end select
  end function

  function WorkFlowEntityInterface_jnew_0() result(this)
    class(WorkFlowEntityInterface), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowEntityInterface'
  end function

  recursive function WorkFlowEntityInterface_jm_get_1(this, j_storeName) result(jresult)
    class(WorkFlowEntityInterface), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: WorkFlowEntityInterface.get'
  end function

  recursive function WorkFlowEntityInterface_jm_get_2(this, j_name, j_storeName) result(jresult)
    class(WorkFlowEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_storeName
    class(WorkFlowInterface), pointer :: jresult
    error stop 'AbstractMethodError: WorkFlowEntityInterface.get'
  end function

  recursive subroutine WorkFlowEntityInterface_jm_delete_2(this, j_name, j_storeName)
    class(WorkFlowEntityInterface), target :: this
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_storeName
    error stop 'AbstractMethodError: WorkFlowEntityInterface.delete'
  end subroutine

  recursive subroutine WorkFlowEntityInterface_jm_insert_1(this, j_values)
    class(WorkFlowEntityInterface), target :: this
    class(BasicArrayList), target, optional :: j_values
    error stop 'AbstractMethodError: WorkFlowEntityInterface.insert'
  end subroutine

  recursive subroutine WorkFlowEntityInterface_jm_update_1(this, j_updatedValues)
    class(WorkFlowEntityInterface), target :: this
    class(HashMap), target, optional :: j_updatedValues
    error stop 'AbstractMethodError: WorkFlowEntityInterface.update'
  end subroutine
end module WorkFlowEntityInterface_m

