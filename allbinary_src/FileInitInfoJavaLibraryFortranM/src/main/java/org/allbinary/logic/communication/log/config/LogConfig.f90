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
! package org.allbinary.logic.communication.log.config
module LogConfig_m
  use JR_m
  use EntryData_m
  use DomNodeHelper_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogConfigType_m
  use LogConfigTypeData_m
  use LogConfigTypes_m
  use LogConfigTypesData_m
  use AbFileLocalInputStream_m
  use AbFile_m
  use BooleanUtil_m
  use StringMaker_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigData_m
  implicit none

  type, extends(JObject) :: LogConfig
    logical :: f_isEnabled = .false.
    character(len=:), allocatable :: f_name
    character(len=:), allocatable :: f_description
    character(len=:), allocatable :: f_path
    character(len=:), allocatable :: f_fileName
  contains
    procedure :: jm_getName_0 => LogConfig_jm_getName_0
    procedure :: jm_isEnabled_0 => LogConfig_jm_isEnabled_0
    procedure :: jm_enable_0 => LogConfig_jm_enable_0
    procedure :: jm_disable_0 => LogConfig_jm_disable_0
    procedure :: jm_getDescription_0 => LogConfig_jm_getDescription_0
    procedure :: jm_getFileName_0 => LogConfig_jm_getFileName_0
    procedure :: jm_setName_1 => LogConfig_jm_setName_1
    procedure :: jm_setDescription_1 => LogConfig_jm_setDescription_1
    procedure :: jm_setPath_1 => LogConfig_jm_setPath_1
    procedure :: jm_setFileName_1 => LogConfig_jm_setFileName_1
    procedure :: jm_getDoc_0 => LogConfig_jm_getDoc_0
    procedure :: jm_getTypeVector_0 => LogConfig_jm_getTypeVector_0
  end type


contains

  function LogConfig_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogConfig), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogConfig)
      jresult => object
    end select
  end function

  recursive function LogConfig_jnew_4(j_aName, j_aDescription, j_aPath, j_aFileName) result(this)
    character(len=*), intent(in) :: j_aName
    character(len=*), intent(in) :: j_aDescription
    character(len=*), intent(in) :: j_aPath
    character(len=*), intent(in) :: j_aFileName
    class(LogConfig), pointer :: this
    allocate(this)
    this%jclass = 'LogConfig'
    this%f_name = ''
    this%f_description = ''
    this%f_path = ''
    this%f_fileName = ''
    
    
    
    
    
        this%f_isEnabled = .false.
        this%f_name = j_aName
        this%f_description = j_aDescription
        this%f_path = j_aPath
        this%f_fileName = j_aFileName
  end function

  recursive function LogConfig_jnew_1(j_node) result(this)
    class(Node), target, optional :: j_node
    class(LogConfig), pointer :: this
    class(Node), pointer :: j_enabledValueNode
    character(len=:), allocatable :: j_isEnabledString
    class(LogConfigData), pointer :: j_logConfigData
    class(Node), pointer :: j_nameValueNode
    class(Node), pointer :: j_descriptionValueNode
    class(Node), pointer :: j_fileValueNode
    class(EntryData), pointer :: jtemp1
    class(BooleanUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'LogConfig'
    this%f_name = ''
    this%f_description = ''
    this%f_path = ''
    this%f_fileName = ''
    
    
    
    
    
        jtemp1 => EntryData_jm_getInstance_0()
        j_enabledValueNode => DomSearchHelper_jm_getNode_2(jtemp1%f_ENABLE, j_node%jm_getChildNodes_0())
        j_isEnabledString = DomNodeHelper_jm_getTextNodeValue_1(j_enabledValueNode)
        jtemp2 => BooleanUtil_jm_getInstance_0()
        this%f_isEnabled = jtemp2%jm_getFromString_1(j_isEnabledString)
        j_logConfigData => LogConfigData_jm_getInstance_0()
        j_nameValueNode => DomSearchHelper_jm_getNode_2(j_logConfigData%f_NAME, j_node%jm_getChildNodes_0())
        this%f_name = DomNodeHelper_jm_getTextNodeValue_1(j_nameValueNode)
        j_descriptionValueNode => DomSearchHelper_jm_getNode_2(j_logConfigData%f_DESCRIPTION, j_node%jm_getChildNodes_0())
        this%f_description = DomNodeHelper_jm_getTextNodeValue_1(j_descriptionValueNode)
        j_fileValueNode => DomSearchHelper_jm_getNode_2(j_logConfigData%f_FILE, j_node%jm_getChildNodes_0())
        this%f_fileName = DomNodeHelper_jm_getTextNodeValue_1(j_fileValueNode)
  end function

  recursive function LogConfig_jm_getName_0(this) result(jresult)
    class(LogConfig), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive function LogConfig_jm_isEnabled_0(this) result(jresult)
    class(LogConfig), target :: this
    logical :: jresult
        jresult = this%f_isEnabled
        return
  end function

  recursive subroutine LogConfig_jm_enable_0(this)
    class(LogConfig), target :: this
        this%f_isEnabled = .true.
  end subroutine

  recursive subroutine LogConfig_jm_disable_0(this)
    class(LogConfig), target :: this
        this%f_isEnabled = .false.
  end subroutine

  recursive function LogConfig_jm_getDescription_0(this) result(jresult)
    class(LogConfig), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_description
        return
  end function

  recursive function LogConfig_jm_getFileName_0(this) result(jresult)
    class(LogConfig), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_fileName
        return
  end function

  recursive subroutine LogConfig_jm_setName_1(this, j_value)
    class(LogConfig), target :: this
    character(len=*), intent(in) :: j_value
        this%f_name = j_value
  end subroutine

  recursive subroutine LogConfig_jm_setDescription_1(this, j_value)
    class(LogConfig), target :: this
    character(len=*), intent(in) :: j_value
        this%f_description = j_value
  end subroutine

  recursive subroutine LogConfig_jm_setPath_1(this, j_value)
    class(LogConfig), target :: this
    character(len=*), intent(in) :: j_value
        this%f_path = j_value
  end subroutine

  recursive subroutine LogConfig_jm_setFileName_1(this, j_value)
    class(LogConfig), target :: this
    character(len=*), intent(in) :: j_value
        this%f_fileName = j_value
  end subroutine

  recursive function LogConfig_jm_getDoc_0(this) result(jresult)
    class(LogConfig), target :: this
    class(Document), pointer :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(AbFile), pointer :: j_file
    class(Document), pointer :: j_document
    class(PATH_GLOBALS), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
        jtemp3 => PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp3%f_INIT_PATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getFileName_0())
        j_file => AbFile_jm_createAbFile_1(j_stringBuffer%jm_toString_0())
        j_document => DomDocumentHelper_jm_create_1(AbFileLocalInputStream_jnew_1(j_file))
        jresult => j_document
        return
  end function

  recursive function LogConfig_jm_getTypeVector_0(this) result(jresult)
    class(LogConfig), target :: this
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_logKeyVector
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_logConfigTypesNodeList
    class(Node), pointer :: j_logConfigTypesNode
    class(BasicArrayList), pointer :: j_logConfigTypeNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_node
    class(LogConfigType), pointer :: j_logType
    integer(4) :: j_i
    class(LogConfigTypesData), pointer :: jtemp4
    class(LogConfigTypeData), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_logKeyVector => BasicArrayListD_jnew_0()
        j_document => this%jm_getDoc_0()
        jtemp4 => LogConfigTypesData_jm_getInstance_0()
        j_logConfigTypesNodeList => j_document%jm_getElementsByTagName_1(jtemp4%f_NAME)
        j_logConfigTypesNode => j_logConfigTypesNodeList%jm_item_1(0)
        jtemp5 => LogConfigTypeData_jm_getInstance_0()
        j_logConfigTypeNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp5%f_NAME, j_logConfigTypesNode%jm_getChildNodes_0())
        j_size = j_logConfigTypeNodeVector%jm_size_0()
        j_i = 0
        do while ((j_i < j_size))
            j_node => Node_jcast(j_logConfigTypeNodeVector%jm_get_1(j_i))
            j_logType => LogConfigTypes_jm_getInstance_1(j_node)
            jdiscardBoolean = j_logKeyVector%jm_add_1(j_logType)
            j_i = j_i + 1
        end do
        jresult => j_logKeyVector
        return
  end function
end module LogConfig_m

