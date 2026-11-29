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
! package views.admin.inventory.download
module DownloadableInventoryItemView_m
  use JR_m
  use ByteArrayInputStream_m
  use HashMap_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasicItemData_m
  use BasicItemView_m
  use ItemInterface_m
  use DownloadableItem_m
  use DownloadableItemView_m
  use URLGLOBALS_m
  use MultipartRequestParams_m
  use RequestMapInterface_m
  use LogUtil_m
  use AbFile_m
  use FilePathData_m
  use FileUtil_m
  use ZipFileUtil_m
  use StringMaker_m
  use TransformInfoInterface_m
  use FileItem_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: DownloadableInventoryItemView
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_id
    class(ItemInterface), pointer :: f_itemInterface => null()
    class(DownloadableItem), pointer :: f_downloadableItem => null()
    class(HashMap), pointer :: f_requestHashMap => null()
  contains
    procedure :: jm_getTypeId_0 => DownloadableInventoryItemView_jm_getTypeId_0
    procedure :: jm_getFormData_0 => DownloadableInventoryItemView_jm_getFormData_0
    procedure :: jm_addDomNodeInterfaces_0 => DownloadableInventoryItemView_jm_addDomNodeInterfaces_0
    procedure :: jm_view_0 => DownloadableInventoryItemView_jm_view_0
    procedure :: jm_processFile_1 => DownloadableInventoryItemView_jm_processFile_1
    procedure :: jm_unzip_1 => DownloadableInventoryItemView_jm_unzip_1
    procedure :: jm_getItemFilePath_0 => DownloadableInventoryItemView_jm_getItemFilePath_0
    procedure :: jm_setRequestHashMap_1 => DownloadableInventoryItemView_jm_setRequestHashMap_1
    procedure :: jm_getRequestHashMap_0 => DownloadableInventoryItemView_jm_getRequestHashMap_0
    procedure :: jm_getDownloadableItem_0 => DownloadableInventoryItemView_jm_getDownloadableItem_0
  end type

  ! DownloadableInventoryItemView used as a RequestMapInterface
  type, extends(RequestMapInterface) :: DownloadableInventoryItemView_jas_RequestMapInterface
    class(DownloadableInventoryItemView), pointer :: jtarget => null()
  contains
    procedure :: jm_getRequestHashMap_0 => DownloadableInventoryItemView_jas_RequestMapInterface__fbfc3a8d
  end type

  integer(4), save :: DownloadableInventoryItemView_jcell_TYPE_ID
  logical, save :: DownloadableInventoryItemView_jset_TYPE_ID = .false.

contains

  function DownloadableInventoryItemView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadableInventoryItemView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadableInventoryItemView)
      jresult => object
    class is (DownloadableInventoryItemView_jas_RequestMapInterface)
      jresult => object%jtarget
    end select
  end function

  function DownloadableInventoryItemView_jas_RequestMapInterface_jnew(object) result(jresult)
    class(DownloadableInventoryItemView), target :: object
    class(DownloadableInventoryItemView_jas_RequestMapInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DownloadableInventoryItemView'
    jresult%jtarget => object
  end function

  recursive function DownloadableInventoryItemView_jas_RequestMapInterface__fbfc3a8d(this) result(jresult)
    class(DownloadableInventoryItemView_jas_RequestMapInterface), target :: this
    class(HashMap), pointer :: jresult
    jresult => this%jtarget%jm_getRequestHashMap_0()
  end function

  function DownloadableInventoryItemView_jstatic_TYPE_ID() result(jresult)
    integer(4) :: jresult
    if (.not. DownloadableInventoryItemView_jset_TYPE_ID) then
      DownloadableInventoryItemView_jset_TYPE_ID = .true.
      DownloadableInventoryItemView_jcell_TYPE_ID = 11
    end if
    jresult = DownloadableInventoryItemView_jcell_TYPE_ID
  end function

  subroutine DownloadableInventoryItemView_jsetstatic_TYPE_ID(jvalue)
    integer(4), value :: jvalue
    DownloadableInventoryItemView_jset_TYPE_ID = .true.
    DownloadableInventoryItemView_jcell_TYPE_ID = jvalue
  end subroutine

  recursive function DownloadableInventoryItemView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(DownloadableInventoryItemView), pointer :: this
    class(PageContext), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DownloadableInventoryItemView'
    this%f_id = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive function DownloadableInventoryItemView_jnew_2(j_transformInfoInterface, j_empty) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_empty
    class(DownloadableInventoryItemView), pointer :: this
    class(PageContext), pointer :: jtemp2
    allocate(this)
    this%jclass = 'DownloadableInventoryItemView'
    this%f_id = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
        continue ! super()
        jtemp2 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp2%jm_getRequest_0())
  end function

  recursive function DownloadableInventoryItemView_jm_getTypeId_0(this) result(jresult)
    class(DownloadableInventoryItemView), target :: this
    integer(4) :: jresult
        jresult = DownloadableInventoryItemView_jstatic_TYPE_ID()
        return
  end function

  recursive subroutine DownloadableInventoryItemView_jm_getFormData_0(this)
    class(DownloadableInventoryItemView), target :: this
    class(MultipartRequestParams), pointer :: jtemp3
    class(HashMap), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp3 => MultipartRequestParams_jnew_1(this%f_request)
        call this%jm_setRequestHashMap_1(jtemp3%jm_toHashMap_0())
        jtemp4 => this%jm_getRequestHashMap_0()
        this%f_id = JR_toString(jtemp4%jm_get_1(this%f_basicItemData%f_ID))
  end subroutine

  recursive subroutine DownloadableInventoryItemView_jm_addDomNodeInterfaces_0(this)
    class(DownloadableInventoryItemView), target :: this
    class(BasicArrayList), pointer :: j_vector
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        if (associated(this%f_downloadableItem)) then
            jdiscardBoolean = j_vector%jm_add_1(DownloadableItemView_jnew_1(this%f_downloadableItem))
        end if
        call this%jm_addDomNodeInterface_1(BasicItemView_jnew_2(this%f_itemInterface, j_vector))
  end subroutine

  recursive function DownloadableInventoryItemView_jm_view_0(this) result(jresult)
    class(DownloadableInventoryItemView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_addDomNodeInterfaces_0()
            jresult = this%HttpStoreComponentView%jm_view_0()
            return
  end function

  recursive subroutine DownloadableInventoryItemView_jm_processFile_1(this, j_fileItem)
    class(DownloadableInventoryItemView), target :: this
    class(FileItem), target, optional :: j_fileItem
    character(len=:), allocatable :: j_fileName
    character(len=:), allocatable :: j_fullPath
    class(AbFile), pointer :: j_itemResourceFile
    class(StringMaker), pointer :: j_stringBuffer
    class(AbFile), pointer :: j_file
    integer(4), allocatable :: j_byteArray(:)
    class(FileUtil), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileName = j_fileItem%jm_getName_0()
        j_fullPath = this%jm_getItemFilePath_0()
        j_itemResourceFile => AbFile_jm_createAbFile_1(j_fullPath)
        jdiscardBoolean = j_itemResourceFile%jm_mkdir_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_fullPath)
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        call this%f_logUtil%jm_putF_3(('FileName: ' // j_fileName), this, 'processFile()')
        j_file => AbFile_jm_createAbFile_1(j_stringBuffer%jm_toString_0())
        call this%f_logUtil%jm_putF_3(j_file%jm_getPath_0(), this, 'processFiles()')
        jdiscardBoolean = j_file%jm_createNewFile_0()
        j_byteArray = JR_unboxIntArray(j_fileItem%jm_get_0())
        jtemp6 => FileUtil_jm_getInstance_0()
        call jtemp6%jm_write_2(ByteArrayInputStream_jnew_1(j_byteArray), j_file)
  end subroutine

  recursive subroutine DownloadableInventoryItemView_jm_unzip_1(this, j_fileItem)
    class(DownloadableInventoryItemView), target :: this
    class(FileItem), target, optional :: j_fileItem
    character(len=:), allocatable :: j_fileName
    character(len=:), allocatable :: j_fullPath
    class(StringMaker), pointer :: j_stringBuffer
    class(AbFile), pointer :: j_file
    class(ZipFileUtil), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileName = j_fileItem%jm_getName_0()
        j_fullPath = this%jm_getItemFilePath_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(j_fullPath)
        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
        call this%f_logUtil%jm_putF_3(('FileName: ' // j_fileName), this, 'unzip()')
        j_file => AbFile_jm_createAbFile_1(j_stringBuffer%jm_toString_0())
        call this%f_logUtil%jm_putF_3(j_file%jm_getPath_0(), this, 'unzip()')
        jtemp7 => ZipFileUtil_jm_getInstance_0()
        call jtemp7%jm_unzip_3(j_fullPath, j_file, j_fileName)
  end subroutine

  recursive function DownloadableInventoryItemView_jm_getItemFilePath_0(this) result(jresult)
    class(DownloadableInventoryItemView), target :: this
    character(len=:), allocatable :: jresult
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(FilePathData), pointer :: j_filePathData
    class(StringMaker), pointer :: j_stringBuffer
    class(WeblisketSession), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp8 => this%jm_getWeblisketSession_0()
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp8%jm_getStoreName_0())
        j_filePathData => FilePathData_jm_getInstance_0()
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getCategory_0())
        jdiscardRef => j_stringBuffer%jm_appendchar_1(j_filePathData%f_SEPARATORCHAR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getId_0())
        jdiscardRef => j_stringBuffer%jm_appendchar_1(j_filePathData%f_SEPARATORCHAR)
        jdiscardRef => j_stringBuffer%jm_append_1(this%f_downloadableItem%jm_getId_0())
        jdiscardRef => j_stringBuffer%jm_appendchar_1(j_filePathData%f_SEPARATORCHAR)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive subroutine DownloadableInventoryItemView_jm_setRequestHashMap_1(this, j_requestHashMap)
    class(DownloadableInventoryItemView), target :: this
    class(HashMap), target, optional :: j_requestHashMap
        this%f_requestHashMap => j_requestHashMap
  end subroutine

  recursive function DownloadableInventoryItemView_jm_getRequestHashMap_0(this) result(jresult)
    class(DownloadableInventoryItemView), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_requestHashMap
        return
  end function

  recursive function DownloadableInventoryItemView_jm_getDownloadableItem_0(this) result(jresult)
    class(DownloadableInventoryItemView), target :: this
    class(DownloadableItem), pointer :: jresult
        jresult => this%f_downloadableItem
        return
  end function
end module DownloadableInventoryItemView_m

