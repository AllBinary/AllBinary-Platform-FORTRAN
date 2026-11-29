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
module InputAutomationModuleFactoryFactory_m
  use JR_m
  use Collection_m
  use HashMap_m
  use Iterator_m
  use InputAutomationModuleConfiguration_m
  use InputAutomationModuleConfigurations_m
  use StdUtil_m
  use LogUtil_m
  use JavaHelpSetNotifier_m
  use CommonStrings_m
  use DefaultListModelHelper_m
  use InputAutomationModuleFactoryInterface_m
  implicit none

  type, extends(JObject) :: InputAutomationModuleFactoryFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(HashMap), pointer :: f_hashMap => null()
    class(DefaultListModelHelper), pointer :: f_defaultListModelHelper => null()
    class(HelpSetListener), pointer :: f_helpSetListenerInterface => null()
  contains
    procedure :: jm_add_1 => InputAutomationModuleFactoryFactory_jm_add_1
    procedure :: jm_getListModel_0 => InputAutomationModuleFactoryFactory_jm_getListModel_0
    procedure :: jm_getInstance_1 => InputAutomationModuleFactoryFactory_jm_getInstance_1
  end type


contains

  function InputAutomationModuleFactoryFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleFactoryFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleFactoryFactory)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleFactoryFactory_jnew_2(j_inputAutomationModuleConfigurations, j_helpSetListenerInterface) result(this)
    class(InputAutomationModuleConfigurations), target, optional :: j_inputAutomationModuleConfigurations
    class(HelpSetListener), target, optional :: j_helpSetListenerInterface
    class(InputAutomationModuleFactoryFactory), pointer :: this
    class(JObject), pointer :: j_collection
    class(Iterator), pointer :: j_iterator
    class(InputAutomationModuleConfiguration), pointer :: j_inputAutomationModuleConfiguration
    class(StdUtil), pointer :: jtemp1
    class(HashMap), pointer :: jtemp2
    class(ListModel), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleFactoryFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        this%f_helpSetListenerInterface => j_helpSetListenerInterface
        this%f_defaultListModelHelper => DefaultListModelHelper_jnew_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_hashMap => jtemp1%jm_createHashMap_0()
        jtemp2 => j_inputAutomationModuleConfigurations%jm_getHashMap_0()
        j_collection => jtemp2%jm_values_0()
        j_iterator => j_collection%jm_iterator_0()
        continue
        do while (j_iterator%jm_hasNext_0())
            j_inputAutomationModuleConfiguration => InputAutomationModuleConfiguration_jcast(j_iterator%jm_next_0())
            call this%jm_add_1(j_inputAutomationModuleConfiguration)
        end do
        call this%f_defaultListModelHelper%jm_initDefaultModelList_0()
        jtemp3 => this%f_defaultListModelHelper%jm_getListModel_0()
        call this%f_logUtil%jm_putF_3((((('Loaded ' // JR_intString(this%f_hashMap%jm_size_0())) // '/') // jtemp3%jm_getSize_0()) // ' Input Automation Modules'), this, 'Contructor')
  end function

  recursive subroutine InputAutomationModuleFactoryFactory_jm_add_1(this, j_inputAutomationModuleConfiguration)
    class(InputAutomationModuleFactoryFactory), target :: this
    class(InputAutomationModuleConfiguration), target, optional :: j_inputAutomationModuleConfiguration
    class(InputAutomationModuleFactoryInterface), pointer :: j_inputAutomationModuleInterface
    class(HelpSet), pointer :: j_helpSet
    class(HelpSetEvent), pointer :: j_helpSetEvent
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_inputAutomationModuleInterface => j_inputAutomationModuleConfiguration%jm_getInputAutomationModuleInterface_0()
        jdiscardRef => this%f_hashMap%jm_put_2(j_inputAutomationModuleConfiguration%jm_getName_0(), j_inputAutomationModuleInterface)
        call this%f_defaultListModelHelper%jm_add_1(j_inputAutomationModuleConfiguration%jm_getName_0())
        j_helpSet => j_inputAutomationModuleInterface%jm_getHelpSet_0()
        if ((.not. JavaHelpSetNotifier_jm_isNotified_1(j_helpSet))) then
            j_helpSetEvent => HelpSetEvent_jnew_3(this, j_helpSet, HelpSetEvent_jstatic_HELPSET_ADDED())
            call this%f_helpSetListenerInterface%jm_helpSetAdded_1(j_helpSetEvent)
        end if
  end subroutine

  recursive function InputAutomationModuleFactoryFactory_jm_getListModel_0(this) result(jresult)
    class(InputAutomationModuleFactoryFactory), target :: this
    class(ListModel), pointer :: jresult
        jresult => ListModel_jcast(this%f_defaultListModelHelper%jm_getListModel_0())
        return
  end function

  recursive function InputAutomationModuleFactoryFactory_jm_getInstance_1(this, j_moduleName) result(jresult)
    class(InputAutomationModuleFactoryFactory), target :: this
    character(len=*), intent(in) :: j_moduleName
    class(InputAutomationModuleFactoryInterface), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(InputAutomationModuleFactoryInterface), pointer :: j_inputAutomationModuleFactoryInterface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(('Getting Module: ' // j_moduleName), this, j_commonStrings%f_GET_INSTANCE)
        j_inputAutomationModuleFactoryInterface => InputAutomationModuleFactoryInterface_jcast(this%f_hashMap%jm_get_1(j_moduleName))
        if ((.not. associated(j_inputAutomationModuleFactoryInterface))) then
            call this%f_logUtil%jm_putF_3((('Module: ' // j_moduleName) // ' was null'), this, j_commonStrings%f_GET_INSTANCE)
        end if
        jresult => j_inputAutomationModuleFactoryInterface
        return
  end function
end module InputAutomationModuleFactoryFactory_m

