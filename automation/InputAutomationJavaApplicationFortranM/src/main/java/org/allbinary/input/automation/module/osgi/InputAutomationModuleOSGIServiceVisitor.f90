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
! package org.allbinary.input.automation.module.osgi
module InputAutomationModuleOSGIServiceVisitor_m
  use JR_m
  use InputAutomationModuleService_m
  use InputAutomationJFrame_m
  use InputAutomationConfigurationUtil_m
  use InputAutomationModuleFactoryInterface_m
  use LogUtil_m
  use OSGIServiceInterface_m
  use OSGIServiceVisitorInterface_m
  use CommonStrings_m
  use Boolean_m
  implicit none

  type, extends(OSGIServiceVisitorInterface) :: InputAutomationModuleOSGIServiceVisitor
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_visit_1 => InputAutomationModuleOSGIServiceVisitor_jm_visit_1
    procedure :: jm_visit_1b => InputAutomationModuleOSGIServiceVisitor_jm_visit_1b
  end type


contains

  function InputAutomationModuleOSGIServiceVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleOSGIServiceVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleOSGIServiceVisitor)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleOSGIServiceVisitor_jnew_0() result(this)
    class(InputAutomationModuleOSGIServiceVisitor), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationModuleOSGIServiceVisitor'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function InputAutomationModuleOSGIServiceVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(InputAutomationModuleOSGIServiceVisitor), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
        jresult => this%jm_visit_1b(OSGIServiceInterface_jcast(j_anyType))
        return
  end function

  recursive function InputAutomationModuleOSGIServiceVisitor_jm_visit_1b(this, j_anyType) result(jresult)
    class(InputAutomationModuleOSGIServiceVisitor), target :: this
    class(OSGIServiceInterface), target, optional :: j_anyType
    logical :: jresult
    class(InputAutomationModuleService), pointer :: j_inputAutomationModuleService
    type(JRef), allocatable :: j_inputAutomationModuleInterfaceArray(:)
    integer(4) :: j_index
    class(InputAutomationJFrame), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_inputAutomationModuleService => InputAutomationModuleService_jcast(j_anyType)
            j_inputAutomationModuleInterfaceArray = j_inputAutomationModuleService%jm_getInputAutomationModuleInterfaceArray_0()
            j_index = 0
            do while ((j_index < size(j_inputAutomationModuleInterfaceArray, 1)))
                jtemp1 => InputAutomationJFrame_jm_getInstance_0()
                call jtemp1%jm_onAdd_1(InputAutomationConfigurationUtil_jm_getChangeEvent_1(InputAutomationModuleFactoryInterface_jcast(j_inputAutomationModuleInterfaceArray((j_index) + 1)%v)))
                j_index = j_index + 1
            end do
            jresult = .true.
            return
  end function
end module InputAutomationModuleOSGIServiceVisitor_m

