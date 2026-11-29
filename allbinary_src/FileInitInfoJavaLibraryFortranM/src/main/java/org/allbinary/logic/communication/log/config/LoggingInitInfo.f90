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
module LoggingInitInfo_m
  use JR_m
  use DomSearchHelper_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use PATH_GLOBALS_m
  use URLGLOBALS_m
  use AbFileLocalInputStream_m
  use AbFile_m
  use AbPath_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use Document_m
  use Node_m
  use NodeList_m
  use LogConfigsData_m
  use LogConfigData_m
  use LogConfig_m
  implicit none

  type, extends(JObject) :: LoggingInitInfo
  contains
    procedure :: jm_isValid_0 => LoggingInitInfo_jm_isValid_0
    procedure :: jm_getNumberOfLogConfigs_0 => LoggingInitInfo_jm_getNumberOfLogConfigs_0
    procedure :: jm_toString_0 => LoggingInitInfo_jm_toString_0
  end type

  character(len=:), allocatable, save :: LoggingInitInfo_jcell_INITFILENAME
  logical, save :: LoggingInitInfo_jset_INITFILENAME = .false.
  character(len=:), allocatable, save :: LoggingInitInfo_jcell_PACKAGE
  logical, save :: LoggingInitInfo_jset_PACKAGE = .false.
  class(BasicArrayList), pointer, save :: LoggingInitInfo_jcell_logConfigInfoList => null()
  logical, save :: LoggingInitInfo_jset_logConfigInfoList = .false.
  logical, save :: LoggingInitInfo_jcell_hasRead
  logical, save :: LoggingInitInfo_jset_hasRead = .false.

contains

  function LoggingInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LoggingInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LoggingInitInfo)
      jresult => object
    end select
  end function

  function LoggingInitInfo_jstatic_INITFILENAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LoggingInitInfo_jset_INITFILENAME) then
      LoggingInitInfo_jset_INITFILENAME = .true.
      LoggingInitInfo_jcell_INITFILENAME = 'logConfig.xml'
    end if
    jresult = LoggingInitInfo_jcell_INITFILENAME
  end function

  subroutine LoggingInitInfo_jsetstatic_INITFILENAME(jvalue)
    character(len=*), intent(in) :: jvalue
    LoggingInitInfo_jset_INITFILENAME = .true.
    LoggingInitInfo_jcell_INITFILENAME = jvalue
  end subroutine

  function LoggingInitInfo_jstatic_PACKAGE() result(jresult)
    character(len=:), allocatable :: jresult
    class(PATH_GLOBALS), pointer :: jtemp1
    if (.not. LoggingInitInfo_jset_PACKAGE) then
      LoggingInitInfo_jset_PACKAGE = .true.
      jtemp1 => PATH_GLOBALS_jm_getInstance_0()
    LoggingInitInfo_jcell_PACKAGE = jtemp1%f_INIT_PATH
    end if
    jresult = LoggingInitInfo_jcell_PACKAGE
  end function

  subroutine LoggingInitInfo_jsetstatic_PACKAGE(jvalue)
    character(len=*), intent(in) :: jvalue
    LoggingInitInfo_jset_PACKAGE = .true.
    LoggingInitInfo_jcell_PACKAGE = jvalue
  end subroutine

  function LoggingInitInfo_jstatic_logConfigInfoList() result(jresult)
    class(BasicArrayList), pointer :: jresult
    if (.not. LoggingInitInfo_jset_logConfigInfoList) then
      LoggingInitInfo_jset_logConfigInfoList = .true.
      LoggingInitInfo_jcell_logConfigInfoList => null()
    end if
    jresult => LoggingInitInfo_jcell_logConfigInfoList
  end function

  subroutine LoggingInitInfo_jsetstatic_logConfigInfoList(jvalue)
    class(BasicArrayList), target, optional :: jvalue
    LoggingInitInfo_jset_logConfigInfoList = .true.
    if (present(jvalue)) then
      LoggingInitInfo_jcell_logConfigInfoList => jvalue
    else
      LoggingInitInfo_jcell_logConfigInfoList => null()
    end if
  end subroutine

  function LoggingInitInfo_jstatic_hasRead() result(jresult)
    logical :: jresult
    if (.not. LoggingInitInfo_jset_hasRead) then
      LoggingInitInfo_jset_hasRead = .true.
      LoggingInitInfo_jcell_hasRead = .false.
    end if
    jresult = LoggingInitInfo_jcell_hasRead
  end function

  subroutine LoggingInitInfo_jsetstatic_hasRead(jvalue)
    logical, value :: jvalue
    LoggingInitInfo_jset_hasRead = .true.
    LoggingInitInfo_jcell_hasRead = jvalue
  end subroutine

  recursive function LoggingInitInfo_jnew_0() result(this)
    class(LoggingInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'LoggingInitInfo'
        continue
  end function

  recursive function LoggingInitInfo_jm_getDoc_0() result(jresult)
    class(Document), pointer :: jresult
    character(len=:), allocatable :: j_path
    class(AbPath), pointer :: j_FILEABPATH
    class(AbFile), pointer :: j_file
    class(Document), pointer :: j_document
        j_path = (URLGLOBALS_jm_getWebappPath_0() // LoggingInitInfo_jstatic_PACKAGE())
        j_FILEABPATH => AbPath_jnew_2(j_path, LoggingInitInfo_jstatic_INITFILENAME())
        j_file => AbFile_jm_createAbFileFromAbPath_1(j_FILEABPATH)
        j_document => DomDocumentHelper_jm_create_1(AbFileLocalInputStream_jnew_1(j_file))
        jresult => j_document
        return
  end function

  recursive subroutine LoggingInitInfo_jm_write_0()
        continue ! try
            call LoggingInitInfo_jsetstatic_hasRead(.false.)
  end subroutine

  recursive subroutine LoggingInitInfo_jm_read_0()
    class(Document), pointer :: j_document
    class(NodeList), pointer :: j_logConfigsNodeList
    class(Node), pointer :: j_logConfigsNode
    class(BasicArrayList), pointer :: j_logConfigNodeVector
    integer(4) :: j_size
    class(Node), pointer :: j_node
    class(LogConfig), pointer :: j_logConfigInfo
    integer(4) :: j_i
    class(LogConfigsData), pointer :: jtemp2
    class(LogConfigData), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_document => LoggingInitInfo_jm_getDoc_0()
            jtemp2 => LogConfigsData_jm_getInstance_0()
            j_logConfigsNodeList => j_document%jm_getElementsByTagName_1(jtemp2%f_NAME)
            j_logConfigsNode => j_logConfigsNodeList%jm_item_1(0)
            jtemp3 => LogConfigData_jm_getInstance_0()
            j_logConfigNodeVector => DomSearchHelper_jm_getAllNodes_2(jtemp3%f_NAME, j_logConfigsNode%jm_getChildNodes_0())
            call LoggingInitInfo_jsetstatic_logConfigInfoList(BasicArrayListD_jnew_0())
            j_size = j_logConfigNodeVector%jm_size_0()
            j_i = 0
            do while ((j_i < j_size))
                j_node => Node_jcast(j_logConfigNodeVector%jm_get_1(j_i))
                j_logConfigInfo => LogConfig_jnew_1(j_node)
                associate (jstaticref1 => LoggingInitInfo_jstatic_logConfigInfoList())
                jdiscardBoolean = jstaticref1%jm_add_1(j_logConfigInfo)
                end associate
                j_i = j_i + 1
            end do
  end subroutine

  recursive subroutine LoggingInitInfo_jm_setHasRead_1(j_value)
    logical, value :: j_value
        call LoggingInitInfo_jsetstatic_hasRead(j_value)
  end subroutine

  recursive subroutine LoggingInitInfo_jm_updateIfNeeded_0()
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. LoggingInitInfo_jstatic_hasRead())) then
            jdiscardInt = LoggingInitInfo_jm_read_0()
            call LoggingInitInfo_jsetstatic_hasRead(.true.)
            if ((.not. associated(LoggingInitInfo_jstatic_logConfigInfoList()))) then
                error stop JR_toString(JR_newJObject('Exception'))
            end if
        end if
  end subroutine

  recursive function LoggingInitInfo_jm_isValid_0(this) result(jresult)
    class(LoggingInitInfo), target :: this
    logical :: jresult
        continue ! try
            jresult = .true.
            return
  end function

  recursive subroutine LoggingInitInfo_jm_set_1(j_logConfigInfoVector)
    class(BasicArrayList), target, optional :: j_logConfigInfoVector
        call LoggingInitInfo_jsetstatic_logConfigInfoList(j_logConfigInfoVector)
  end subroutine

  recursive function LoggingInitInfo_jm_get_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call LoggingInitInfo_jm_updateIfNeeded_0()
        jresult => LoggingInitInfo_jstatic_logConfigInfoList()
        return
  end function

  recursive function LoggingInitInfo_jm_getTypeNameList_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_allLogTypeVector
    integer(4) :: j_size
    class(LogConfig), pointer :: j_logConfigInfo
    class(BasicArrayList), pointer :: j_logTypeVector
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call LoggingInitInfo_jm_updateIfNeeded_0()
        j_allLogTypeVector => BasicArrayListD_jnew_0()
        associate (jstaticref2 => LoggingInitInfo_jstatic_logConfigInfoList())
        j_size = jstaticref2%jm_size_0()
        end associate
        j_index = 0
        do while ((j_index < j_size))
            associate (jstaticref3 => LoggingInitInfo_jstatic_logConfigInfoList())
            j_logConfigInfo => LogConfig_jcast(jstaticref3%f_objectArray((j_index) + 1)%v)
            end associate
            j_logTypeVector => j_logConfigInfo%jm_getTypeVector_0()
            if (j_logConfigInfo%jm_isEnabled_0()) then
                jdiscardBoolean = j_allLogTypeVector%jm_addAllList_1(j_logTypeVector)
            end if
            j_index = j_index + 1
        end do
        jresult => j_allLogTypeVector
        return
  end function

  recursive function LoggingInitInfo_jm_getTypeList_0() result(jresult)
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_allLogTypeVector
    integer(4) :: j_size
    class(LogConfig), pointer :: j_logConfigInfo
    class(BasicArrayList), pointer :: j_logTypeVector
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call LoggingInitInfo_jm_updateIfNeeded_0()
        j_allLogTypeVector => BasicArrayListD_jnew_0()
        associate (jstaticref4 => LoggingInitInfo_jstatic_logConfigInfoList())
        j_size = jstaticref4%jm_size_0()
        end associate
        j_index = 0
        do while ((j_index < j_size))
            associate (jstaticref5 => LoggingInitInfo_jstatic_logConfigInfoList())
            j_logConfigInfo => LogConfig_jcast(jstaticref5%f_objectArray((j_index) + 1)%v)
            end associate
            j_logTypeVector => j_logConfigInfo%jm_getTypeVector_0()
            if (j_logConfigInfo%jm_isEnabled_0()) then
                jdiscardBoolean = j_allLogTypeVector%jm_addAllList_1(j_logTypeVector)
            end if
            j_index = j_index + 1
        end do
        jresult => j_allLogTypeVector
        return
  end function

  recursive function LoggingInitInfo_jm_getNumberOfLogConfigs_0(this) result(jresult)
    class(LoggingInitInfo), target :: this
    integer(4) :: jresult
        associate (jstaticref6 => LoggingInitInfo_jstatic_logConfigInfoList())
        jresult = jstaticref6%jm_size_0()
        end associate
        return
  end function

  recursive function LoggingInitInfo_jm_toString_0(this) result(jresult)
    class(LoggingInitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(Document), pointer :: j_document
        continue ! try
            j_document => LoggingInitInfo_jm_getDoc_0()
            jresult = XmlDocumentHelper_jm_toString_1(j_document)
            return
  end function
end module LoggingInitInfo_m

