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
! package org.allbinary.input.automation.module.generic.configuration.profile
module GenericProfiles_m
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
  use GenericProfileActionData_m
  use StdUtil_m
  use LogUtil_m
  use CommonStrings_m
  use Document_m
  use Node_m
  use NodeList_m
  use GenericProfilesData_m
  use GenericProfileData_m
  use GenericProfile_m
  implicit none

  type, extends(DomNodeInterface) :: GenericProfiles
    class(LogUtil), pointer :: f_logUtil => null()
    class(HashMap), pointer :: f_hashMap => null()
    class(DefaultListModelHelper), pointer :: f_profilesDefaultListModelHelper => null()
    character(len=:), allocatable :: f_fileName
  contains
    procedure :: jm_initProfiles_1 => GenericProfiles_jm_initProfiles_1
    procedure :: jm_getDefaultListModelHelper_0 => GenericProfiles_jm_getDefaultListModelHelper_0
    procedure :: jm_get_1 => GenericProfiles_jm_get_1
    procedure :: jm_add_1 => GenericProfiles_jm_add_1
    procedure :: jm_remove_1 => GenericProfiles_jm_remove_1
    procedure :: jm_toXmlNode_1 => GenericProfiles_jm_toXmlNode_1
    procedure :: jm_toXmlDoc_0 => GenericProfiles_jm_toXmlDoc_0
    procedure :: jm_save_0 => GenericProfiles_jm_save_0
  end type

  ! GenericProfiles used as a DomDocumentMappingInterface
  type, extends(DomDocumentMappingInterface) :: GenericProfiles_jas_DomDocumentMappingInterface
    class(GenericProfiles), pointer :: jtarget => null()
  contains
    procedure :: jm_toXmlDoc_0 => GenericProfiles_jas_DomDocumentMappingInterface_jm_toXmlDoc_0
  end type

  character(len=:), allocatable, save :: GenericProfiles_jcell_DEFAULT_PROFILES_PATH
  logical, save :: GenericProfiles_jset_DEFAULT_PROFILES_PATH = .false.
  character(len=:), allocatable, save :: GenericProfiles_jcell_DEFAULT_PROFILE_ACTIONS_PATH
  logical, save :: GenericProfiles_jset_DEFAULT_PROFILE_ACTIONS_PATH = .false.
  character(len=:), allocatable, save :: GenericProfiles_jcell_DEFAULT_FILE
  logical, save :: GenericProfiles_jset_DEFAULT_FILE = .false.

contains

  function GenericProfiles_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GenericProfiles), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GenericProfiles)
      jresult => object
    class is (GenericProfiles_jas_DomDocumentMappingInterface)
      jresult => object%jtarget
    end select
  end function

  function GenericProfiles_jas_DomDocumentMappingInterface_jnew(object) result(jresult)
    class(GenericProfiles), target :: object
    class(GenericProfiles_jas_DomDocumentMappingInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'GenericProfiles'
    jresult%jtarget => object
  end function

  recursive function GenericProfiles_jas_DomDocumentMappingInterface_jm_toXmlDoc_0(this) result(jresult)
    class(GenericProfiles_jas_DomDocumentMappingInterface), target :: this
    class(Document), pointer :: jresult
    jresult => this%jtarget%jm_toXmlDoc_0()
  end function

  function GenericProfiles_jstatic_DEFAULT_PROFILES_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfiles_jset_DEFAULT_PROFILES_PATH) then
      GenericProfiles_jset_DEFAULT_PROFILES_PATH = .true.
      GenericProfiles_jcell_DEFAULT_PROFILES_PATH = './modules/configs/profiles/'
    end if
    jresult = GenericProfiles_jcell_DEFAULT_PROFILES_PATH
  end function

  subroutine GenericProfiles_jsetstatic_DEFAULT_PROFILES_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfiles_jset_DEFAULT_PROFILES_PATH = .true.
    GenericProfiles_jcell_DEFAULT_PROFILES_PATH = jvalue
  end subroutine

  function GenericProfiles_jstatic_DEFAULT_PROFILE_ACTIONS_PATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfiles_jset_DEFAULT_PROFILE_ACTIONS_PATH) then
      GenericProfiles_jset_DEFAULT_PROFILE_ACTIONS_PATH = .true.
      GenericProfiles_jcell_DEFAULT_PROFILE_ACTIONS_PATH = (GenericProfiles_jstatic_DEFAULT_PROFILES_PATH() // 'actions/')
    end if
    jresult = GenericProfiles_jcell_DEFAULT_PROFILE_ACTIONS_PATH
  end function

  subroutine GenericProfiles_jsetstatic_DEFAULT_PROFILE_ACTIONS_PATH(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfiles_jset_DEFAULT_PROFILE_ACTIONS_PATH = .true.
    GenericProfiles_jcell_DEFAULT_PROFILE_ACTIONS_PATH = jvalue
  end subroutine

  function GenericProfiles_jstatic_DEFAULT_FILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. GenericProfiles_jset_DEFAULT_FILE) then
      GenericProfiles_jset_DEFAULT_FILE = .true.
      GenericProfiles_jcell_DEFAULT_FILE = (GenericProfiles_jstatic_DEFAULT_PROFILES_PATH() // 'profiles.xml')
    end if
    jresult = GenericProfiles_jcell_DEFAULT_FILE
  end function

  subroutine GenericProfiles_jsetstatic_DEFAULT_FILE(jvalue)
    character(len=*), intent(in) :: jvalue
    GenericProfiles_jset_DEFAULT_FILE = .true.
    GenericProfiles_jcell_DEFAULT_FILE = jvalue
  end subroutine

  recursive function GenericProfiles_jnew_1(j_fileName) result(this)
    character(len=*), intent(in) :: j_fileName
    class(GenericProfiles), pointer :: this
    integer(4), allocatable :: j_bytes(:)
    class(FileInputStream), pointer :: j_idFile
    integer(4) :: j_length
    character(len=:), allocatable :: j_data
    integer(4) :: j_endIndex
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_nodeList
    class(StdUtil), pointer :: jtemp1
    class(File), pointer :: jtemp2
    class(DefaultListModelHelper), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'GenericProfiles'
    this%f_fileName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        this%f_fileName = j_fileName
        this%f_profilesDefaultListModelHelper => DefaultListModelHelper_jnew_0()
        jtemp1 => StdUtil_jm_getInstance_0()
        this%f_hashMap => jtemp1%jm_createHashMap_0()
        jtemp2 => File_jnew_1(j_fileName)
        if (jtemp2%jm_isFile_0()) then
            j_bytes = JR_newIntArray(100000)
            j_idFile => FileInputStream_jnew_1(j_fileName)
            j_length = j_idFile%jm_read_1(j_bytes)
            j_data = JR_fromBytes(j_bytes)
            j_endIndex = JR_lastIndexOf(j_data, iachar('>'))
            j_document => DomDocumentHelper_jm_create_1(JR_substring(j_data, 0, (j_endIndex + 1)))
            j_nodeList => j_document%jm_getElementsByTagName_1(GenericProfilesData_jstatic_NAME())
            call this%f_logUtil%jm_putF_3(('Number Of Profiles Specified: ' // j_nodeList%jm_getLength_0()), this, 'Contructor')
            if (associated(j_nodeList)) then
                call this%jm_initProfiles_1(j_nodeList%jm_item_1(0))
            else
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            call this%f_logUtil%jm_putF_3((('Loaded: ' // JR_intString(this%f_hashMap%jm_size_0())) // ' Configuration Profile Actions'), this, 'Contructor')
        else
            call this%f_logUtil%jm_putF_3(('No Generic Profile: ' // j_fileName), this, 'Contructor')
        end if
        jtemp3 => this%jm_getDefaultListModelHelper_0()
        call jtemp3%jm_initDefaultModelList_0()
  end function

  recursive subroutine GenericProfiles_jm_initProfiles_1(this, j_node)
    class(GenericProfiles), target :: this
    class(Node), target, optional :: j_node
    class(NodeList), pointer :: j_nodeList
    class(Node), pointer :: j_profileNameNode
    class(GenericProfile), pointer :: j_genericProfile
    integer(4) :: j_index
    class(JObject), pointer :: jtemp4
    class(DefaultListModelHelper), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_nodeList => j_node%jm_getChildNodes_0()
        j_index = 0
        do while ((j_index < j_nodeList%jm_getLength_0()))
            j_profileNameNode => j_nodeList%jm_item_1(j_index)
            jtemp4 => j_profileNameNode%jm_getNodeName_0()
            if ((jtemp4%jm_compareTo_1(GenericProfileData_jstatic_NAME()) == 0)) then
                j_genericProfile => GenericProfile_jnew_1(j_profileNameNode)
                jdiscardRef => this%f_hashMap%jm_put_2(j_genericProfile%jm_getName_0(), j_genericProfile)
                jtemp5 => this%jm_getDefaultListModelHelper_0()
                call jtemp5%jm_add_1(j_genericProfile%jm_getName_0())
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive function GenericProfiles_jm_getDefaultListModelHelper_0(this) result(jresult)
    class(GenericProfiles), target :: this
    class(DefaultListModelHelper), pointer :: jresult
        jresult => this%f_profilesDefaultListModelHelper
        return
  end function

  recursive function GenericProfiles_jm_get_1(this, j_name) result(jresult)
    class(GenericProfiles), target :: this
    character(len=*), intent(in) :: j_name
    class(GenericProfile), pointer :: jresult
    class(GenericProfile), pointer :: j_genericProfile
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_genericProfile => GenericProfile_jcast(this%f_hashMap%jm_get_1(j_name))
        if ((.not. associated(j_genericProfile))) then
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(((('No Generic Profile Named: ' // j_name) // ' availability was: ') // JR_toString(this%f_hashMap)), this, j_commonStrings%f_GET)
        end if
        jresult => j_genericProfile
        return
  end function

  recursive subroutine GenericProfiles_jm_add_1(this, j_name)
    class(GenericProfiles), target :: this
    character(len=*), intent(in) :: j_name
    class(DefaultListModelHelper), pointer :: jtemp6
    class(DefaultListModelHelper), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jdiscardRef => this%f_hashMap%jm_put_2(j_name, GenericProfile_jnew_1(j_name))
        jtemp6 => this%jm_getDefaultListModelHelper_0()
        call jtemp6%jm_add_1(j_name)
        jtemp7 => this%jm_getDefaultListModelHelper_0()
        call jtemp7%jm_initDefaultModelList_0()
        call this%jm_save_0()
  end subroutine

  recursive subroutine GenericProfiles_jm_remove_1(this, j_name)
    class(GenericProfiles), target :: this
    character(len=*), intent(in) :: j_name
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
        jdiscardRef => this%f_hashMap%jm_remove_1(j_name)
        jtemp8 => this%jm_getDefaultListModelHelper_0()
        call jtemp8%jm_remove_1(j_name)
        jtemp9 => this%jm_getDefaultListModelHelper_0()
        call jtemp9%jm_initDefaultModelList_0()
        call this%jm_save_0()
  end subroutine

  recursive function GenericProfiles_jm_toXmlNode_1(this, j_document) result(jresult)
    class(GenericProfiles), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_nameArray(:)
    integer(4) :: j_size
    class(GenericProfile), pointer :: j_genericProfile
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_node => j_document%jm_createElement_1(GenericProfilesData_jstatic_NAME())
        j_set => this%f_hashMap%jm_keySet_0()
        j_nameArray = j_set%jm_toArray_0()
        j_size = size(j_nameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_genericProfile => GenericProfile_jcast(this%f_hashMap%jm_get_1(JR_toString(j_nameArray((j_index) + 1)%v)))
            call j_node%jm_appendChild_1(j_genericProfile%jm_toXmlNode_1(j_document))
            j_index = j_index + 1
        end do
        jresult => j_node
        return
  end function

  recursive function GenericProfiles_jm_toXmlDoc_0(this) result(jresult)
    class(GenericProfiles), target :: this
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

  recursive subroutine GenericProfiles_jm_save_0(this)
    class(GenericProfiles), target :: this
    class(FileOutputStream), pointer :: j_idFile
    class(DataOutputStream), pointer :: j_idOutData
    character(len=:), allocatable :: j_documentString
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_idFile => FileOutputStream_jnew_1(this%f_fileName)
        j_idOutData => DataOutputStream_jnew_1(j_idFile)
        j_documentString = XmlDocumentHelper_jm_toString_1(this%jm_toXmlDoc_0())
        call j_idOutData%jm_writeBytes_1(j_documentString)
  end subroutine
end module GenericProfiles_m

