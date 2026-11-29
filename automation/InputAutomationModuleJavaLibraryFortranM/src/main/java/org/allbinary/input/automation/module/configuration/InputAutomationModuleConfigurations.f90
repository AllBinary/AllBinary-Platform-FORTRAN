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
! package org.allbinary.input.automation.module.configuration
module InputAutomationModuleConfigurations_m
  use JR_m
  use File_m
  use FileInputStream_m
  use HashMap_m
  use List_m
  use DomDocumentHelper_m
  use InputAutomationModuleData_m
  use NewInputAutomationModulesData_m
  use LogUtil_m
  use AbeClientInformationInterface_m
  use Document_m
  use Node_m
  use NodeList_m
  use InputAutomationModuleConfiguration_m
  implicit none

  type, extends(JObject) :: InputAutomationModuleConfigurations
    class(LogUtil), pointer :: f_logUtil => null()
    class(HashMap), pointer :: f_hashMap => null()
  contains
    procedure :: jm_add_1 => InputAutomationModuleConfigurations_jm_add_1
    procedure :: jm_remove_1 => InputAutomationModuleConfigurations_jm_remove_1
    procedure :: jm_getHashMap_0 => InputAutomationModuleConfigurations_jm_getHashMap_0
    procedure :: jm_setHashMap_1 => InputAutomationModuleConfigurations_jm_setHashMap_1
  end type


contains

  function InputAutomationModuleConfigurations_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InputAutomationModuleConfigurations), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InputAutomationModuleConfigurations)
      jresult => object
    end select
  end function

  recursive function InputAutomationModuleConfigurations_jnew_2(j_abeClientInformation, j_file) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(File), target, optional :: j_file
    class(InputAutomationModuleConfigurations), pointer :: this
    integer(4), allocatable :: j_bytes(:)
    class(FileInputStream), pointer :: j_idFile
    integer(4) :: j_length
    character(len=:), allocatable :: j_data
    integer(4) :: j_endIndex
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_nodeList
    class(NodeList), pointer :: j_nameNodeList
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleConfigurations'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setHashMap_1(HashMap_jnew_0())
        j_bytes = JR_newIntArray(100000)
        j_idFile => FileInputStream_jnew_1(j_file)
        j_length = j_idFile%jm_read_1(j_bytes)
        j_data = JR_fromBytes(j_bytes)
        j_endIndex = JR_lastIndexOf(j_data, iachar('>'))
        j_document => DomDocumentHelper_jm_create_1(JR_substring(j_data, 0, (j_endIndex + 1)))
        j_nodeList => j_document%jm_getElementsByTagName_1(NewInputAutomationModulesData_jstatic_NAME())
        if ((j_nodeList%jm_getLength_0() > 0)) then
            j_nameNodeList => j_document%jm_getElementsByTagName_1(InputAutomationModuleData_jstatic_NAME())
            call this%f_logUtil%jm_putF_3(('Number Of Module(s) Specified: ' // j_nameNodeList%jm_getLength_0()), this, 'Contructor')
            j_index = 0
            do while ((j_index < j_nameNodeList%jm_getLength_0()))
                j_node => j_nameNodeList%jm_item_1(j_index)
                call this%jm_add_1(InputAutomationModuleConfiguration_jnew_2(j_abeClientInformation, j_node))
                j_index = j_index + 1
            end do
        end if
  end function

  recursive function InputAutomationModuleConfigurations_jnew_2b(j_abeClientInformation, j_document) result(this)
    class(AbeClientInformationInterface), target, optional :: j_abeClientInformation
    class(Document), target, optional :: j_document
    class(InputAutomationModuleConfigurations), pointer :: this
    class(NodeList), pointer :: j_nameNodeList
    class(Node), pointer :: j_node
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleConfigurations'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setHashMap_1(HashMap_jnew_0())
        j_nameNodeList => j_document%jm_getElementsByTagName_1(InputAutomationModuleData_jstatic_NAME())
        call this%f_logUtil%jm_putF_3(('Number Of Module(s) Specified: ' // j_nameNodeList%jm_getLength_0()), this, 'Contructor')
        j_index = 0
        do while ((j_index < j_nameNodeList%jm_getLength_0()))
            j_node => j_nameNodeList%jm_item_1(j_index)
            call this%jm_add_1(InputAutomationModuleConfiguration_jnew_2(j_abeClientInformation, j_node))
            j_index = j_index + 1
        end do
  end function

  recursive function InputAutomationModuleConfigurations_jnew_1(j_inputAutomationModuleConfigurationList) result(this)
    class(JObject), target, optional :: j_inputAutomationModuleConfigurationList
    class(InputAutomationModuleConfigurations), pointer :: this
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
    allocate(this)
    this%jclass = 'InputAutomationModuleConfigurations'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setHashMap_1(HashMap_jnew_0())
        j_size = j_inputAutomationModuleConfigurationList%jm_size_0()
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_inputAutomationModuleConfiguration => j_inputAutomationModuleConfigurationList%jm_get_1(j_index)
            call this%jm_add_1(j_inputAutomationModuleConfiguration)
            j_index = j_index + 1
        end do
  end function

  recursive function InputAutomationModuleConfigurations_jnew_0() result(this)
    class(InputAutomationModuleConfigurations), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InputAutomationModuleConfigurations'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        call this%jm_setHashMap_1(HashMap_jnew_0())
  end function

  recursive subroutine InputAutomationModuleConfigurations_jm_add_1(this, j_inputAutomationModuleConfiguration)
    class(InputAutomationModuleConfigurations), target :: this
    class(InputAutomationModuleConfiguration), target, optional :: j_inputAutomationModuleConfiguration
    class(HashMap), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => this%jm_getHashMap_0()
        jdiscardRef => jtemp1%jm_put_2(j_inputAutomationModuleConfiguration%jm_getClassName_0(), j_inputAutomationModuleConfiguration)
  end subroutine

  recursive subroutine InputAutomationModuleConfigurations_jm_remove_1(this, j_inputAutomationModuleConfiguration)
    class(InputAutomationModuleConfigurations), target :: this
    class(InputAutomationModuleConfiguration), target, optional :: j_inputAutomationModuleConfiguration
    class(HashMap), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%jm_getHashMap_0()
        jdiscardRef => jtemp2%jm_remove_1(j_inputAutomationModuleConfiguration%jm_getClassName_0())
  end subroutine

  recursive function InputAutomationModuleConfigurations_jm_getHashMap_0(this) result(jresult)
    class(InputAutomationModuleConfigurations), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_hashMap
        return
  end function

  recursive subroutine InputAutomationModuleConfigurations_jm_setHashMap_1(this, j_hashMap)
    class(InputAutomationModuleConfigurations), target :: this
    class(HashMap), target, optional :: j_hashMap
        this%f_hashMap => j_hashMap
  end subroutine
end module InputAutomationModuleConfigurations_m

