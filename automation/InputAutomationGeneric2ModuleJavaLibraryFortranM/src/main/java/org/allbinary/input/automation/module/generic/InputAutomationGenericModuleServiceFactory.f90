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
! package org.allbinary.input.automation.module.generic
module InputAutomationGenericModuleServiceFactory_m
  use JR_m
  use InputAutomationModuleFactoryInterface_m
  use InputAutomationModuleServiceFactory_m
  use LogUtil_m
  use GenericModuleFactory_m
  implicit none

  type, extends(InputAutomationModuleServiceFactory) :: InputAutomationGenericModuleServiceFactory
  end type

  class(InputAutomationGenericModuleServiceFactory), pointer, save :: InputAutomationGenericModuleServiceFactory_jcell_input_29a8f072 => null()
  logical, save :: InputAutomationGenericModuleServiceFactory_jset_inputA_2cf38176 = .false.

contains

  function InputAutomationGenericModuleServiceFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationGenericModuleServiceFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationGenericModuleServiceFactory)
      jresult => object
    end select
  end function

  function InputAutomationGenericModuleServiceFactory_jstatic_inp_6e89ec66() result(jresult)
    class(InputAutomationGenericModuleServiceFactory), pointer :: jresult
    if (.not. InputAutomationGenericModuleServiceFactory_jset_inputA_2cf38176) then
      InputAutomationGenericModuleServiceFactory_jset_inputA_2cf38176 = .true.
      InputAutomationGenericModuleServiceFactory_jcell_input_29a8f072 => InputAutomationGenericModuleServiceFactory_jnew_0()
    end if
    jresult => InputAutomationGenericModuleServiceFactory_jcell_input_29a8f072
  end function

  subroutine InputAutomationGenericModuleServiceFactory_jsetstatic__cea95a48(jvalue)
    class(InputAutomationGenericModuleServiceFactory), target, optional :: jvalue
    InputAutomationGenericModuleServiceFactory_jset_inputA_2cf38176 = .true.
    if (present(jvalue)) then
      InputAutomationGenericModuleServiceFactory_jcell_input_29a8f072 => jvalue
    else
      InputAutomationGenericModuleServiceFactory_jcell_input_29a8f072 => null()
    end if
  end subroutine

  recursive function InputAutomationGenericModuleServiceFactory_jnew_0() result(this)
    class(InputAutomationGenericModuleServiceFactory), pointer :: this
    type(JRef), allocatable :: j_inputAutomationModuleInterfaceArray(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationGenericModuleServiceFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            j_inputAutomationModuleInterfaceArray = JR_newRefArray(1)
            j_inputAutomationModuleInterfaceArray((0) + 1)%v => GenericModuleFactory_jnew_0()
            call this%jm_setInputAutomationModuleInterfaceArray_1(j_inputAutomationModuleInterfaceArray)
  end function

  recursive function InputAutomationGenericModuleServiceFactory_jm_getInstance_0() result(jresult)
    class(InputAutomationGenericModuleServiceFactory), pointer :: jresult
        jresult => InputAutomationGenericModuleServiceFactory_jstatic_inp_6e89ec66()
        return
  end function
end module InputAutomationGenericModuleServiceFactory_m

function InputAutomationGenericModuleServiceFactory_jnew_0_jext() result(this)
  use InputAutomationGenericModuleServiceFactory_m, only: JObject, InputAutomationGenericModuleServiceFactory_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InputAutomationGenericModuleServiceFactory_jnew_0()
end function

