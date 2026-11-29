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
! package org.allbinary.input.automation.configuration
module InputAutomationConfigurationFactory_m
  use JR_m
  use File_m
  use FileInputStream_m
  use List_m
  use InputAutomationModuleConfiguration_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use CommonStrings_m
  use InputAutomationConfiguration_m
  implicit none

  type, extends(JObject) :: InputAutomationConfigurationFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(InputAutomationConfiguration), pointer :: f_inputAutomationConfiguration => null()
  contains
    procedure :: jm_init_1 => InputAutomationConfigurationFactory_jm_init_1
  end type

  class(InputAutomationConfigurationFactory), pointer, save :: InputAutomationConfigurationFactory_jcell_instance => null()
  logical, save :: InputAutomationConfigurationFactory_jset_instance = .false.

contains

  function InputAutomationConfigurationFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationConfigurationFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationConfigurationFactory)
      jresult => object
    end select
  end function

  function InputAutomationConfigurationFactory_jstatic_instance() result(jresult)
    class(InputAutomationConfigurationFactory), pointer :: jresult
    if (.not. InputAutomationConfigurationFactory_jset_instance) then
      InputAutomationConfigurationFactory_jset_instance = .true.
      InputAutomationConfigurationFactory_jcell_instance => InputAutomationConfigurationFactory_jnew_0()
    end if
    jresult => InputAutomationConfigurationFactory_jcell_instance
  end function

  subroutine InputAutomationConfigurationFactory_jsetstatic_instance(jvalue)
    class(InputAutomationConfigurationFactory), target, optional :: jvalue
    InputAutomationConfigurationFactory_jset_instance = .true.
    if (present(jvalue)) then
      InputAutomationConfigurationFactory_jcell_instance => jvalue
    else
      InputAutomationConfigurationFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function InputAutomationConfigurationFactory_jnew_0() result(this)
    class(InputAutomationConfigurationFactory), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationConfigurationFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_inputAutomationConfiguration => null()
        continue
  end function

  recursive function InputAutomationConfigurationFactory_jm_getInstance_0() result(jresult)
    class(InputAutomationConfigurationFactory), pointer :: jresult
        jresult => InputAutomationConfigurationFactory_jstatic_instance()
        return
  end function

  recursive subroutine InputAutomationConfigurationFactory_jm_init_1(this, j_abeClientInformation)
    class(InputAutomationConfigurationFactory), target :: this
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(LogUtil), pointer :: j_logUtil
    class(CommonStrings), pointer :: j_commonStrings
    character(len=:), allocatable :: j_INPUT_AUTOMATION_CONFIGURATION
    class(File), pointer :: j_file
    class(JAXBContext), pointer :: j_jaxbContext
    class(Unmarshaller), pointer :: j_unmarshaller
    class(JAXBElement), pointer :: j_root
    class(JObject), pointer :: j_inputAutomationModuleConfigurationList
    integer(4) :: j_size
    class(InputAutomationModuleConfiguration), pointer :: j_inputAutomationModuleConfiguration
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logUtil => LogUtil_jm_getInstance_0()
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_INPUT_AUTOMATION_CONFIGURATION = 'InputAutomationConfiguration'
        j_file => InputAutomationConfiguration_jm_getFile_0()
        if (j_file%jm_isFile_0()) then
            call j_logUtil%jm_putF_3('LoadingConfiguration', JR_boxString(j_INPUT_AUTOMATION_CONFIGURATION), j_commonStrings%f_INIT)
            j_jaxbContext => JAXBContext_jm_newInstance_1('InputAutomationConfiguration')
            j_unmarshaller => j_jaxbContext%jm_createUnmarshaller_0()
            j_root => j_unmarshaller%jm_unmarshal_2(StreamSource_jnew_1(FileInputStream_jnew_1(j_file)), 'InputAutomationConfiguration')
            this%f_inputAutomationConfiguration => InputAutomationConfiguration_jcast(j_root%jm_getValue_0())
            j_inputAutomationModuleConfigurationList => this%f_inputAutomationConfiguration%jm_getInputAutomationModuleConfigurationList_0()
            call j_logUtil%jm_putF_3(((('isInstalled: ' // JR_boolString(this%f_inputAutomationConfiguration%jm_isInstalled_0())) // ' inputAutomationModuleConfigurationList: ') // JR_toString(j_inputAutomationModuleConfigurationList)), JR_boxString(j_INPUT_AUTOMATION_CONFIGURATION), j_commonStrings%f_INIT)
            if (associated(j_inputAutomationModuleConfigurationList)) then
                j_size = j_inputAutomationModuleConfigurationList%jm_size_0()
                continue
                j_index = 0
                do while ((j_index < j_size))
                    j_inputAutomationModuleConfiguration => j_inputAutomationModuleConfigurationList%jm_get_1(j_index)
                    call j_inputAutomationModuleConfiguration%jm_init_1(j_abeClientInformation)
                    j_index = j_index + 1
                end do
            end if
            call j_logUtil%jm_putF_3('LoadedConfiguration', JR_boxString(j_INPUT_AUTOMATION_CONFIGURATION), j_commonStrings%f_INIT)
        else
            call j_logUtil%jm_putF_3('New Configuration', JR_boxString(j_INPUT_AUTOMATION_CONFIGURATION), j_commonStrings%f_INIT)
            this%f_inputAutomationConfiguration => InputAutomationConfiguration_jnew_0()
        end if
  end subroutine
end module InputAutomationConfigurationFactory_m

