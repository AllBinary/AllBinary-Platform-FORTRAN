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
module AbstractInputAutomationFactory_m
  use JR_m
  use URL_m
  use JavaHelpUtil_m
  use InputAutomationModuleFactoryInterface_m
  use JPanel_m
  implicit none

  type, extends(InputAutomationModuleFactoryInterface) :: AbstractInputAutomationFactory
    character(len=:), allocatable :: f_name
    class(JPanel), pointer :: f_jPanel => null()
    class(HelpSet), pointer :: f_helpSet => null()
  contains
    procedure :: jm_getName_0 => AbstractInputAutomationFactory_jm_getName_0
    procedure :: jm_getConfigurationJPanel_0 => AbstractInputAutomationFactory_jm_getConfigurationJPanel_0
    procedure :: jm_getHelpSet_0 => AbstractInputAutomationFactory_jm_getHelpSet_0
  end type


contains

  function AbstractInputAutomationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbstractInputAutomationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbstractInputAutomationFactory)
      jresult => object
    end select
  end function

  recursive function AbstractInputAutomationFactory_jnew_3(j_name, j_jPanel, j_helpSet) result(this)
    character(len=*), intent(in) :: j_name
    class(JPanel), target, optional :: j_jPanel
    class(HelpSet), target, optional :: j_helpSet
    class(AbstractInputAutomationFactory), pointer :: this
    allocate(this)
    this%jclass = 'AbstractInputAutomationFactory'
    this%f_name = ''
    
    
    
        this%f_name = j_name
        this%f_jPanel => j_jPanel
        this%f_helpSet => j_helpSet
  end function

  recursive function AbstractInputAutomationFactory_jnew_2(j_name, j_jPanel) result(this)
    character(len=*), intent(in) :: j_name
    class(JPanel), target, optional :: j_jPanel
    class(AbstractInputAutomationFactory), pointer :: this
    class(URL), pointer :: j_url
    character(len=:), allocatable :: jtemp1
    class(JavaHelpUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'AbstractInputAutomationFactory'
    this%f_name = ''
    
    
    
        this%f_name = j_name
        this%f_jPanel => j_jPanel
        jtemp1 = JR_className(this)
        j_url => jtemp1%jm_getResource_1('/help/Help.hs')
        jtemp2 => JavaHelpUtil_jm_getInstance_0()
        this%f_helpSet => jtemp2%jm_getHelpSet_1(j_url)
  end function

  recursive function AbstractInputAutomationFactory_jm_getName_0(this) result(jresult)
    class(AbstractInputAutomationFactory), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function AbstractInputAutomationFactory_jm_getConfigurationJPanel_0(this) result(jresult)
    class(AbstractInputAutomationFactory), target :: this
    class(JPanel), pointer :: jresult
        jresult => this%f_jPanel
        return
  end function

  recursive function AbstractInputAutomationFactory_jm_getHelpSet_0(this) result(jresult)
    class(AbstractInputAutomationFactory), target :: this
    class(HelpSet), pointer :: jresult
        jresult => this%f_helpSet
        return
  end function
end module AbstractInputAutomationFactory_m

