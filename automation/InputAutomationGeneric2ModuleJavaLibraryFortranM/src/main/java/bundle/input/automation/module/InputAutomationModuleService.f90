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
! package bundle.input.automation.module
module InputAutomationModuleService_m
  use JR_m
  use InputAutomationModuleFactoryInterface_m
  use InputAutomationModuleServiceInterface_m
  implicit none

  type, extends(InputAutomationModuleServiceInterface) :: InputAutomationModuleService
    type(JRef), allocatable :: f_inputAutomationModuleInterfaceArray(:)
  contains
    procedure :: jm_getInputAutomationModuleInterfaceArray_0 => InputAutomationModuleService_jm_getInputAutomationModu_b78c8c8d
    procedure :: jm_setInputAutomationModuleInterfaceArray_1 => InputAutomationModuleService_jm_setInputAutomationModu_ccf3d702
  end type


contains

  function InputAutomationModuleService_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleService), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleService)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleService_jnew_1(j_inputAutomationModuleInterfaceArray) result(this)
    type(JRef) :: j_inputAutomationModuleInterfaceArray(:)
    class(InputAutomationModuleService), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleService'
    
        call this%jm_setInputAutomationModuleInterfaceArray_1(j_inputAutomationModuleInterfaceArray)
  end function

  recursive function InputAutomationModuleService_jm_getInputAutomationModu_b78c8c8d(this) result(jresult)
    class(InputAutomationModuleService), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_inputAutomationModuleInterfaceArray
        return
  end function

  recursive subroutine InputAutomationModuleService_jm_setInputAutomationModu_ccf3d702(this, j_inputAutomationModuleInterfaceArray)
    class(InputAutomationModuleService), target :: this
    type(JRef) :: j_inputAutomationModuleInterfaceArray(:)
        this%f_inputAutomationModuleInterfaceArray = j_inputAutomationModuleInterfaceArray
  end subroutine
end module InputAutomationModuleService_m

