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
! package org.allbinary.input.automation.module.generic.configuration.profile.actions
module GenericProfileActions_m
  use JR_m
  use DataOutputStream_m
  use File_m
  use FileInputStream_m
  use FileOutputStream_m
  use HashMap_m
  use Set_m
  use DomNodeInterface_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use DomDocumentMappingInterface_m
  use DefaultListModelHelper_m
  use GenericProfiles_m
  use StdUtil_m
  use LogUtil_m
  use CommonDataFileStrings_m
  use AbPath_m
  use Document_m
  use Node_m
  use NodeList_m
  use GenericProfileActionsJPanel_m
  use GenericProfileActionsData_m
  use GenericProfileActionData_m
  use GenericProfileAction_m
  implicit none

  type, extends(DomNodeInterface) :: GenericProfileActions
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonDataFileStrings), pointer :: f_commonFileStrings => null()
    character(len=:), allocatable :: f_name
    class(GenericProfileActionsJPanel), pointer :: f_genericProfileActionsJPanel => null()
    class(DefaultListModelHelper), pointer :: f_actionsDefaultListModelHelper => null()
    class(HashMap), pointer :: f_hashMap => null()
  contains
    procedure :: jm_init_1 => GenericProfileActions_jm_init_1
    procedure :: jm_save_0 => GenericProfileActions_jm_save_0
    procedure :: jm_getFile_1 => GenericProfileActions_jm_getFile_1
    procedure :: jm_load_0 => GenericProfileActions_jm_load_0
    procedure :: jm_fileInit_1 => GenericProfileActions_jm_fileInit_1
    procedure :: jm_initActions_1 => GenericProfileActions_jm_initActions_1
    procedure :: jm_getDefaultListModelHelper_0 => GenericProfileActions_jm_getDefaultListModelHelper_0
    procedure :: jm_getAction_1 => GenericProfileActions_jm_getAction_1
    procedure :: jm_add_1 => GenericProfileActions_jm_add_1
    procedure :: jm_remove_1 => GenericProfileActions_jm_remove_1
    procedure :: jm_toHashMap_0 => GenericProfileActions_jm_toHashMap_0
    procedure :: jm_toXmlNode_1 => GenericProfileActions_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => GenericProfileActions_jm_toXmlDoc_0
    procedure :: jm_getGenericProfileActionsJPanel_0 => GenericProfileActions_jm_getGenericProfileActionsJPanel_0
    procedure :: jm_setGenericProfileActionsJPanel_1 => GenericProfileActions_jm_setGenericProfileActionsJPanel_1
    procedure :: jm_getHashMap_0 => GenericProfileActions_jm_getHashMap_0
    procedure :: jm_setHashMap_1 => GenericProfileActions_jm_setHashMap_1
    procedure :: jm_getName_0 => GenericProfileActions_jm_getName_0
    procedure :: jm_setName_1 => GenericProfileActions_jm_setName_1
  end type

  ! GenericProfileActions used as a DomDocumentMappingInterface
  type, extends(DomDocumentMappingInterface) :: GenericProfileActions_jas_DomDocumentMappingInterface
    class(GenericProfileActions), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlDoc_0 => GenericProfileActions_jas_DomDocumentMappingInterface__7b64bcbb
  end type

  character(len=:), allocatable, save :: GenericProfileActions_jcell_DEFAULT_PROFILE_ACTIONS_PATH
  logical, save :: GenericProfileActions_jset_DEFAULT_PROFILE_ACTIONS_PATH = .false.

contains

  function GenericProfileActions_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfileActions), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfileActions)
      jresult => object
    class is (GenericProfileActions_jas_DomDocumentMappingInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericProfileActions_jas_DomDocumentMappingInterface_jnew(object) result(jresult)
    class(GenericProfileActions), target :: object
    class(GenericProfileActions_jas_DomDocumentMappingInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericProfileActions'
    jresult%jtarget => object
  end function

  recursive function GenericProfileActions_jas_DomDocumentMappingInterface__7b64bcbb(this) result(jresult)
    class(GenericProfileActions_jas_DomDocumentMappingInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toXmlDoc_0()
  end function

  function GenericProfileActions_jstatic_DEFAULT_PROFILE_ACTIONS_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfileActions_jset_DEFAULT_PROFILE_ACTIONS_PATH) then
      GenericProfileActions_jset_DEFAULT_PROFILE_ACTIONS_PATH = .true.
      GenericProfileActions_jcell_DEFAULT_PROFILE_ACTIONS_PATH = (GenericProfiles_jstatic_DEFAULT_PROFILES_PATH() // 'actions/')
    end if
    jresult = GenericProfileActions_jcell_DEFAULT_PROFILE_ACTIONS_PATH
  end function

  subroutine GenericProfileActions_jsetstatic_DEFAULT_PROFILE_ACTIONS_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfileActions_jset_DEFAULT_PROFILE_ACTIONS_PATH = .true.
    GenericProfileActions_jcell_DEFAULT_PROFILE_ACTIONS_PATH = jvalue
  end subroutine

  recursive function GenericProfileActions_jnew_2(j_genericProfileActionsJPanel, j_name) result(this)
    class(GenericProfileActionsJPanel), target, optional :: j_genericProfileActionsJPanel
    character(len=*), intent(in) :: j_name
    class(GenericProfileActions), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActions'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonFileStrings => CommonDataFileStrings_jm_getInstance_0()
    
    
    
    
        call this%jm_setName_1(j_name)
        call this%jm_init_1(j_genericProfileActionsJPanel)
        call this%jm_load_0()
  end function

  recursive function GenericProfileActions_jnew_3(j_genericProfileActionsJPanel, j_abPath, j_name) result(this)
    class(GenericProfileActionsJPanel), target, optional :: j_genericProfileActionsJPanel
    class(AbPath), target, optional :: j_abPath
    character(len=*), intent(in) :: j_name
    class(GenericProfileActions), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActions'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonFileStrings => CommonDataFileStrings_jm_getInstance_0()
    
    
    
    
        call this%jm_setName_1(j_name)
        call this%jm_init_1(j_genericProfileActionsJPanel)
        call this%jm_load_0()
  end function

  recursive function GenericProfileActions_jnew_3b(j_genericProfileActionsJPanel, j_fileInputStream, j_name) result(this)
    class(GenericProfileActionsJPanel), target, optional :: j_genericProfileActionsJPanel
    class(FileInputStream), target, optional :: j_fileInputStream
    character(len=*), intent(in) :: j_name
    class(GenericProfileActions), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfileActions'
    this%f_name = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonFileStrings => CommonDataFileStrings_jm_getInstance_0()
    
    
    
    
        call this%jm_setName_1(j_name)
        call this%jm_init_1(j_genericProfileActionsJPanel)
        call this%jm_fileInit_1(j_fileInputStream)
  end function

  recursive subroutine GenericProfileActions_jm_init_1(this, j_genericProfileActionsJPanel)
    class(GenericProfileActions), target :: this
    class(GenericProfileActionsJPanel), target, optional :: j_genericProfileActionsJPanel
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setGenericProfileActionsJPanel_1(j_genericProfileActionsJPanel)
        this%f_actionsDefaultListModelHelper => DefaultListModelHelper_jnew_0()
        call this%jm_setHashMap_1(HashMap_jnew_0())
  end subroutine

  recursive subroutine GenericProfileActions_jm_save_0(this)
    class(GenericProfileActions), target :: this
    class(FileOutputStream), pointer :: j_idFile
    class(DataOutputStream), pointer :: j_idOutData
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_idFile => FileOutputStream_jnew_1(((GenericProfileActions_jstatic_DEFAULT_PROFILE_ACTIONS_PATH() // this%jm_getName_0()) // this%f_commonFileStrings%f__XML))
        j_idOutData => DataOutputStream_jnew_1(j_idFile)
        call j_idOutData%jm_writeBytes_1(XmlDocumentHelper_jm_toString_1(this%jm_toXmlDoc_0()))
  end subroutine

  recursive function GenericProfileActions_jm_getFile_1(this, j_name) result(jresult)
    class(GenericProfileActions), target :: this
    character(len=*), intent(in) :: j_name
    class(File), pointer :: jresult
    character(len=:), allocatable :: j_fileName
        j_fileName = ((GenericProfileActions_jstatic_DEFAULT_PROFILE_ACTIONS_PATH() // j_name) // this%f_commonFileStrings%f__XML)
        jresult => File_jnew_1(j_fileName)
        return
  end function

  recursive subroutine GenericProfileActions_jm_load_0(this)
    class(GenericProfileActions), target :: this
    class(File), pointer :: j_file
    class(FileInputStream), pointer :: j_idFile
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_file => this%jm_getFile_1(this%jm_getName_0())
        if (j_file%jm_isFile_0()) then
            j_idFile => FileInputStream_jnew_1(j_file)
            call this%jm_fileInit_1(j_idFile)
        else
            call this%f_logUtil%jm_putF_3(('No Profile: ' // j_file%jm_getAbsolutePath_0()), this, 'Contructor')
        end if
  end subroutine

  recursive subroutine GenericProfileActions_jm_fileInit_1(this, j_fileInputStream)
    class(GenericProfileActions), target :: this
    class(FileInputStream), target, optional :: j_fileInputStream
    integer(4), allocatable :: j_bytes(:)
    integer(4) :: j_length
    character(len=:), allocatable :: j_data
    integer(4) :: j_endIndex
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_nameNodeList
    class(Node), pointer :: j_node
    class(NodeList), pointer :: j_nodeList
    integer(4) :: j_index
    class(HashMap), pointer :: jtemp1
    class(DefaultListModelHelper), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_bytes = JR_newIntArray(100000)
        j_length = j_fileInputStream%jm_read_1(j_bytes)
        j_data = JR_fromBytes(j_bytes)
        j_endIndex = JR_lastIndexOf(j_data, iachar('>'))
        j_document => DomDocumentHelper_jm_create_1(JR_substring(j_data, 0, (j_endIndex + 1)))
        j_nameNodeList => j_document%jm_getElementsByTagName_1(GenericProfileActionsData_jstatic_NAME())
        call this%f_logUtil%jm_putF_3(('Number Of Profiles Specified: ' // j_nameNodeList%jm_getLength_0()), this, 'Contructor')
        j_index = 0
        do while ((j_index < j_nameNodeList%jm_getLength_0()))
            j_node => j_nameNodeList%jm_item_1(j_index)
            j_nodeList => j_node%jm_getChildNodes_0()
            if (associated(j_nodeList)) then
                call this%jm_initActions_1(j_nodeList)
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_index = j_index + 1
        end do
        jtemp1 => this%jm_getHashMap_0()
        call this%f_logUtil%jm_putF_3((('Loaded: ' // JR_intString(jtemp1%jm_size_0())) // ' Configuration Profile Action(s)'), this, 'Contructor')
        jtemp2 => this%jm_getDefaultListModelHelper_0()
        call jtemp2%jm_initDefaultModelList_0()
  end subroutine

  recursive subroutine GenericProfileActions_jm_initActions_1(this, j_nodeList)
    class(GenericProfileActions), target :: this
    class(NodeList), target, optional :: j_nodeList
    class(Node), pointer :: j_actionNode
    class(GenericProfileAction), pointer :: j_genericConfigurationProfileAction
    integer(4) :: j_index
    class(GenericProfileActionsJPanel), pointer :: jtemp3
    class(HashMap), pointer :: jtemp4
    class(DefaultListModelHelper), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_actionNode => j_nodeList%jm_item_1(j_index)
            if (associated(j_actionNode)) then
                jtemp3 => this%jm_getGenericProfileActionsJPanel_0()
                j_genericConfigurationProfileAction => GenericProfileAction_jnew_2(jtemp3%jm_getGenericProfileActionJPanel_0(), j_actionNode)
                jtemp4 => this%jm_getHashMap_0()
                jdiscardRef => jtemp4%jm_put_2(j_genericConfigurationProfileAction%jm_getName_0(), j_genericConfigurationProfileAction)
                jtemp5 => this%jm_getDefaultListModelHelper_0()
                call jtemp5%jm_add_1(j_genericConfigurationProfileAction%jm_getName_0())
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function GenericProfileActions_jm_getDefaultListModelHelper_0(this) result(jresult)
    class(GenericProfileActions), target :: this
    class(DefaultListModelHelper), pointer :: jresult
        jresult => this%f_actionsDefaultListModelHelper
        return
  end function

  recursive function GenericProfileActions_jm_getAction_1(this, j_string) result(jresult)
    class(GenericProfileActions), target :: this
    character(len=*), intent(in) :: j_string
    class(GenericProfileAction), pointer :: jresult
    class(HashMap), pointer :: jtemp6
        jtemp6 => this%jm_getHashMap_0()
        jresult => GenericProfileAction_jcast(jtemp6%jm_get_1(j_string))
        return
  end function

  recursive subroutine GenericProfileActions_jm_add_1(this, j_name)
    class(GenericProfileActions), target :: this
    character(len=*), intent(in) :: j_name
    class(GenericProfileAction), pointer :: j_genericProfileAction
    class(HashMap), pointer :: jtemp7
    class(DefaultListModelHelper), pointer :: jtemp8
    class(DefaultListModelHelper), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_genericProfileAction => GenericProfileAction_jnew_1(j_name)
        jtemp7 => this%jm_getHashMap_0()
        jdiscardRef => jtemp7%jm_put_2(j_genericProfileAction%jm_getName_0(), j_genericProfileAction)
        jtemp8 => this%jm_getDefaultListModelHelper_0()
        call jtemp8%jm_add_1(j_genericProfileAction%jm_getName_0())
        jtemp9 => this%jm_getDefaultListModelHelper_0()
        call jtemp9%jm_initDefaultModelList_0()
        call this%jm_save_0()
  end subroutine

  recursive subroutine GenericProfileActions_jm_remove_1(this, j_name)
    class(GenericProfileActions), target :: this
    character(len=*), intent(in) :: j_name
    class(HashMap), pointer :: jtemp10
    class(DefaultListModelHelper), pointer :: jtemp11
    class(DefaultListModelHelper), pointer :: jtemp12
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp10 => this%jm_getHashMap_0()
        jdiscardRef => jtemp10%jm_remove_1(j_name)
        jtemp11 => this%jm_getDefaultListModelHelper_0()
        call jtemp11%jm_remove_1(j_name)
        jtemp12 => this%jm_getDefaultListModelHelper_0()
        call jtemp12%jm_initDefaultModelList_0()
        call this%jm_save_0()
  end subroutine

  recursive function GenericProfileActions_jm_toHashMap_0(this) result(jresult)
    class(GenericProfileActions), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp13%jm_createHashMap_0()
        call this%f_logUtil%jm_putF_3(('HashMap: ' // j_hashMap%jm_toString_0()), this, 'toHashMap()')
        jresult => j_hashMap
        return
  end function

  recursive function GenericProfileActions_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfileActions), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_actionNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_nextActionName
    class(GenericProfileAction), pointer :: j_nextGenericProfileAction
    integer(4) :: j_index
    class(HashMap), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(GenericProfileActionsData_jstatic_NAME())
        jtemp14 => this%jm_getHashMap_0()
        j_set => jtemp14%jm_keySet_0()
        j_actionNameArray = j_set%jm_toArray_0()
        j_size = size(j_actionNameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_nextActionName = JR_toString(j_actionNameArray((j_index) + 1)%v)
            j_nextGenericProfileAction => GenericProfileAction_jcast(this%jm_getAction_1(j_nextActionName))
            call j_node%jm_appendChild_1(j_nextGenericProfileAction%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function GenericProfileActions_jm_toXmlDoc_0(this) result(jresult)
    class(GenericProfileActions), target :: this
    class(Document), pointer :: jresult
    class(Document), pointer :: j_document
    class(Node), pointer :: j_node
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_document => DomDocumentHelper_jm_create_0()
        j_node => this%jm_toXmlNode_1(j_document)
        call j_document%jm_appendChild_1(j_node)
        jresult => j_document
        return
  end function

  recursive function GenericProfileActions_jm_getGenericProfileActionsJPanel_0(this) result(jresult)
    class(GenericProfileActions), target :: this
    class(GenericProfileActionsJPanel), pointer :: jresult
        jresult => this%f_genericProfileActionsJPanel
        return
  end function

  recursive subroutine GenericProfileActions_jm_setGenericProfileActionsJPanel_1(this, j_genericProfileActionsJPanel)
    class(GenericProfileActions), target :: this
    class(GenericProfileActionsJPanel), target, optional :: j_genericProfileActionsJPanel
        this%f_genericProfileActionsJPanel => j_genericProfileActionsJPanel
  end subroutine

  recursive function GenericProfileActions_jm_getHashMap_0(this) result(jresult)
    class(GenericProfileActions), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_hashMap
        return
  end function

  recursive subroutine GenericProfileActions_jm_setHashMap_1(this, j_hashMap)
    class(GenericProfileActions), target :: this
    class(HashMap), target, optional :: j_hashMap
        this%f_hashMap => j_hashMap
  end subroutine

  recursive function GenericProfileActions_jm_getName_0(this) result(jresult)
    class(GenericProfileActions), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine GenericProfileActions_jm_setName_1(this, j_name)
    class(GenericProfileActions), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine
end module GenericProfileActions_m

