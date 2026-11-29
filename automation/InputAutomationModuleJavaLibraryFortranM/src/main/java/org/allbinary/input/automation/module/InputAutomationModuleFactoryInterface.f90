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
module InputAutomationModuleFactoryInterface_m
  use JR_m
  use RunnableInterface_m
  use JPanel_m
  implicit none

  type, extends(JObject) :: InputAutomationModuleFactoryInterface
  contains
    procedure :: jm_getName_0 => InputAutomationModuleFactoryInterface_jm_getName_0
    procedure :: jm_getConfigurationJPanel_0 => InputAutomationModuleFactoryInterface_jm_getConfigurat_c5ea0ba4
    procedure :: jm_getHelpSet_0 => InputAutomationModuleFactoryInterface_jm_getHelpSet_0
    procedure :: jm_getInstance_0 => InputAutomationModuleFactoryInterface_jm_getInstance_0
  end type


contains

  function InputAutomationModuleFactoryInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleFactoryInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleFactoryInterface)
      jresult => object
    end select
  end function

  function InputAutomationModuleFactoryInterface_jnew_0() result(this)
    class(InputAutomationModuleFactoryInterface), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleFactoryInterface'
  end function

  recursive function InputAutomationModuleFactoryInterface_jm_getName_0(this) result(jresult)
    class(InputAutomationModuleFactoryInterface), target :: this
    character(len=:), allocatable :: jresult
        jresult = null()
        return
  end function

  recursive function InputAutomationModuleFactoryInterface_jm_getConfigurat_c5ea0ba4(this) result(jresult)
    class(InputAutomationModuleFactoryInterface), target :: this
    class(JPanel), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InputAutomationModuleFactoryInterface_jm_getHelpSet_0(this) result(jresult)
    class(InputAutomationModuleFactoryInterface), target :: this
    class(HelpSet), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function InputAutomationModuleFactoryInterface_jm_getInstance_0(this) result(jresult)
    class(InputAutomationModuleFactoryInterface), target :: this
    class(RunnableInterface), pointer :: jresult
        jresult => null()
        return
  end function
end module InputAutomationModuleFactoryInterface_m

