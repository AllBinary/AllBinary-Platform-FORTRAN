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
module InputAutomationConfiguration_m
  use JR_m
  use File_m
  use List_m
  use DomDocumentFileHelper_m
  use DomDocumentHelper_m
  use InputAutomationModuleConfiguration_m
  use LogUtil_m
  use FileUtil_m
  use FileWrapperUtil_m
  use AbPath_m
  use StringUtil_m
  use Document_m
  implicit none

  type, extends(JObject) :: InputAutomationConfiguration
    class(LogUtil), pointer :: f_logUtil => null()
    logical :: f_installed = .false.
    class(JObject), pointer :: f_inputAutomationModuleConfigurationList => null()
  contains
    procedure :: jm_isInstalled_0 => InputAutomationConfiguration_jm_isInstalled_0
    procedure :: jm_setInstalled_1 => InputAutomationConfiguration_jm_setInstalled_1
    procedure :: jm_getInputAutomationModuleConfigurationList_0 => InputAutomationConfiguration_jm_getInputAutomationModu_4c984dbc
    procedure :: jm_save_0 => InputAutomationConfiguration_jm_save_0
  end type

  character(len=:), allocatable, save :: InputAutomationConfiguration_jcell_FILENAME
  logical, save :: InputAutomationConfiguration_jset_FILENAME = .false.

contains

  function InputAutomationConfiguration_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationConfiguration), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationConfiguration)
      jresult => object
    end select
  end function

  function InputAutomationConfiguration_jstatic_FILENAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InputAutomationConfiguration_jset_FILENAME) then
      InputAutomationConfiguration_jset_FILENAME = .true.
      InputAutomationConfiguration_jcell_FILENAME = 'InputAutomationConfig.xml'
    end if
    jresult = InputAutomationConfiguration_jcell_FILENAME
  end function

  subroutine InputAutomationConfiguration_jsetstatic_FILENAME(jvalue)
    character(len=*), intent(in) :: jvalue
    InputAutomationConfiguration_jset_FILENAME = .true.
    InputAutomationConfiguration_jcell_FILENAME = jvalue
  end subroutine

  recursive function InputAutomationConfiguration_jnew_0() result(this)
    class(InputAutomationConfiguration), pointer :: this
    allocate(this)
    this%jclass = 'InputAutomationConfiguration'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
        continue
  end function

  recursive function InputAutomationConfiguration_jm_getFile_0() result(jresult)
    class(File), pointer :: jresult
        jresult => File_jnew_1(InputAutomationConfiguration_jstatic_FILENAME())
        return
  end function

  recursive function InputAutomationConfiguration_jm_isInstalled_0(this) result(jresult)
    class(InputAutomationConfiguration), target :: this
    logical :: jresult
        jresult = this%f_installed
        return
  end function

  recursive subroutine InputAutomationConfiguration_jm_setInstalled_1(this, j_installed)
    class(InputAutomationConfiguration), target :: this
    logical, value :: j_installed
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_installed = j_installed
        call this%f_logUtil%jm_putF_3(('Installed: ' // JR_boolString(j_installed)), this, 'setIntalled')
  end subroutine

  recursive function InputAutomationConfiguration_jm_getInputAutomationModu_4c984dbc(this) result(jresult)
    class(InputAutomationConfiguration), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_inputAutomationModuleConfigurationList
        return
  end function

  recursive subroutine InputAutomationConfiguration_jm_save_0(this)
    class(InputAutomationConfiguration), target :: this
    class(Document), pointer :: j_document
    class(File), pointer :: j_file
    class(JAXBContext), pointer :: j_jaxbContext
    class(Marshaller), pointer :: j_marshaller
    class(FileUtil), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StringUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => DomDocumentHelper_jm_create_0()
        j_file => File_jnew_1(InputAutomationConfiguration_jstatic_FILENAME())
        jtemp2 => StringUtil_jm_getInstance_0()
        jtemp3 => StringUtil_jm_getInstance_0()
        jtemp1 => FileUtil_jm_getInstance_0()
        call jtemp1%jm_copy_2(AbPath_jnew_2(j_file%jm_getAbsolutePath_0(), jtemp2%f_EMPTY_STRING), AbPath_jnew_2((j_file%jm_getAbsolutePath_0() // '.bak.xml'), jtemp3%f_EMPTY_STRING))
        j_jaxbContext => JAXBContext_jm_newInstance_1('InputAutomationConfiguration')
        j_marshaller => j_jaxbContext%jm_createMarshaller_0()
        call j_marshaller%jm_setProperty_2(Marshaller_jstatic_JAXB_FORMATTED_OUTPUT(), .true.)
        call j_marshaller%jm_marshal_2(this, j_document)
        call DomDocumentFileHelper_jm_save_2(FileWrapperUtil_jm_wrapFile_1(j_file), j_document)
  end subroutine
end module InputAutomationConfiguration_m

