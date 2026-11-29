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
module AddFileValidationView_m
  use JR_m
  use HashMap_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasicItemData_m
  use BasicItemValidation_m
  use DownloadItemData_m
  use DownloadableItem_m
  use DownloadableItemValidation_m
  use MoneyException_m
  use InventoryEntity_m
  use InventoryEntityFactory_m
  use GLOBALS2_m
  use URLGLOBALS_m
  use HttpFileUploadUtil_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use AbFile_m
  use FileData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use FileItem_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Long_m
  use Boolean_m
  use DownloadableInventoryItemView_m
  use WeblisketSession_m
  implicit none

  type, extends(DownloadableInventoryItemView) :: AddFileValidationView
  contains
    procedure :: jm_isValid_0 => AddFileValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => AddFileValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AddFileValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => AddFileValidationView_jm_validationInfo_0
    procedure :: jm_isValid_2 => AddFileValidationView_jm_isValid_2
    procedure :: jm_validationInfo_3 => AddFileValidationView_jm_validationInfo_3
    procedure :: jm_getTransformInfoInterface_0 => AddFileValidationView_jm_getTransformInfoInterface_0
  end type

  ! AddFileValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AddFileValidationView_jas_ValidationComponentInterface
    class(AddFileValidationView), pointer :: jtarget => null()
  end type

  character(len=:), allocatable, save :: AddFileValidationView_jcell_ADDPRODUCT
  logical, save :: AddFileValidationView_jset_ADDPRODUCT = .false.
  character(len=:), allocatable, save :: AddFileValidationView_jcell_ADDANOTHERDOWNLOADABLE
  logical, save :: AddFileValidationView_jset_ADDANOTHERDOWNLOADABLE = .false.

contains

  function AddFileValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AddFileValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AddFileValidationView)
      jresult => object
    class is (AddFileValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function AddFileValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(AddFileValidationView), target :: object
    class(AddFileValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'AddFileValidationView'
    jresult%jtarget => object
  end function

  function AddFileValidationView_jstatic_ADDPRODUCT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AddFileValidationView_jset_ADDPRODUCT) then
      AddFileValidationView_jset_ADDPRODUCT = .true.
      AddFileValidationView_jcell_ADDPRODUCT = 'Finish'
    end if
    jresult = AddFileValidationView_jcell_ADDPRODUCT
  end function

  subroutine AddFileValidationView_jsetstatic_ADDPRODUCT(jvalue)
    character(len=*), intent(in) :: jvalue
    AddFileValidationView_jset_ADDPRODUCT = .true.
    AddFileValidationView_jcell_ADDPRODUCT = jvalue
  end subroutine

  function AddFileValidationView_jstatic_ADDANOTHERDOWNLOADABLE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AddFileValidationView_jset_ADDANOTHERDOWNLOADABLE) then
      AddFileValidationView_jset_ADDANOTHERDOWNLOADABLE = .true.
      AddFileValidationView_jcell_ADDANOTHERDOWNLOADABLE = 'Add Another'
    end if
    jresult = AddFileValidationView_jcell_ADDANOTHERDOWNLOADABLE
  end function

  subroutine AddFileValidationView_jsetstatic_ADDANOTHERDOWNLOADABLE(jvalue)
    character(len=*), intent(in) :: jvalue
    AddFileValidationView_jset_ADDANOTHERDOWNLOADABLE = .true.
    AddFileValidationView_jcell_ADDANOTHERDOWNLOADABLE = jvalue
  end subroutine

  recursive function AddFileValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AddFileValidationView), pointer :: this
    allocate(this)
    this%jclass = 'AddFileValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
        continue ! super()
  end function

  recursive function AddFileValidationView_jm_isValid_0(this) result(jresult)
    class(AddFileValidationView), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_command
    class(InventoryEntity), pointer :: j_inventoryEntity
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_fullCategory
    class(AbFile), pointer :: j_categoryFile
    class(JObject), pointer :: j_downloadableFileObject
    class(FileItem), pointer :: j_fileItem
    character(len=:), allocatable :: j_fileName
    integer(8) :: j_size
    class(JObject), pointer :: j_licenseFileObject
    class(JObject), pointer :: j_extraFilesObject
    class(HashMap), pointer :: j_hashMap
    class(JObject), pointer :: j_licenseObject
    class(JObject), pointer :: j_fileObject
    class(DownloadableItemValidation), pointer :: j_downloadableItemValidation
    class(HashMap), pointer :: jtemp1
    class(StringValidationUtil), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(InventoryEntityFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(BasicItemValidation), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(WeblisketSession), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(HashMap), pointer :: jtemp15
    class(HttpFileUploadUtil), pointer :: jtemp16
    class(HashMap), pointer :: jtemp17
    class(HashMap), pointer :: jtemp18
    class(HashMap), pointer :: jtemp19
    class(HttpFileUploadUtil), pointer :: jtemp20
    class(HashMap), pointer :: jtemp21
    class(HashMap), pointer :: jtemp22
    class(HttpFileUploadUtil), pointer :: jtemp23
    class(HashMap), pointer :: jtemp24
    class(StringUtil), pointer :: jtemp25
    class(StringUtil), pointer :: jtemp26
    class(LogConfigTypeFactory), pointer :: jtemp27
    class(LogConfigTypeFactory), pointer :: jtemp28
    logical :: jsc_N78207
    logical :: jsc_N78249
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => this%jm_getRequestHashMap_0()
            j_command = JR_toString(jtemp1%jm_get_1(GLOBALS2_jstatic_ADMINCOMMAND()))
            jtemp2 => StringValidationUtil_jm_getInstance_0()
            jsc_N78207 = jtemp2%jm_isEmpty_1(j_command)
            if (.not. jsc_N78207) then
                jsc_N78249 = (JR_compareTo(j_command, AddFileValidationView_jstatic_ADDPRODUCT()) /= 0)
                if (jsc_N78249) then
                    jsc_N78249 = (JR_compareTo(j_command, AddFileValidationView_jstatic_ADDANOTHERDOWNLOADABLE()) /= 0)
                end if
                jsc_N78207 = (jsc_N78249)
            end if
            if (jsc_N78207) then
                associate (jstatic_N78351 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78351%jm_contains_1(jtemp3%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('Invalid AdminCommand=' // j_command), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            continue ! try
                jtemp4 => InventoryEntityFactory_jm_getInstance_0()
                j_inventoryEntity => jtemp4%jm_getInventoryEntityInstance_0()
                this%f_itemInterface => j_inventoryEntity%jm_getItem_1(this%f_id)
            if ((.not. associated(this%f_itemInterface))) then
                associate (jstatic_N78793 => LogConfigTypes_jstatic_LOGGING())
                jtemp6 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78793%jm_contains_1(jtemp6%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Item Does Not Exist', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp7 => BasicItemValidation_jnew_1(this%f_itemInterface)
            if (JR_same(jtemp7%jm_isValid_0(), .false.)) then
                associate (jstatic_N78993 => LogConfigTypes_jstatic_LOGGING())
                jtemp8 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78993%jm_contains_1(jtemp8%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('BasicItem is not valid', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp9 => this%jm_getWeblisketSession_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp9%jm_getStoreName_0())
            jtemp13 => StringMaker_jnew_0()
            jtemp12 => jtemp13%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp11 => jtemp12%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
            jtemp10 => jtemp11%jm_append_1(this%f_itemInterface%jm_getCategory_0())
            j_fullCategory = jtemp10%jm_toString_0()
            j_categoryFile => AbFile_jm_createAbFile_1(j_fullCategory)
            if ((.not. j_categoryFile%jm_isDirectory_0())) then
                associate (jstatic_N79417 => LogConfigTypes_jstatic_LOGGING())
                jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N79417%jm_contains_1(jtemp14%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('Category Does Not Exist: ' // j_fullCategory), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp15 => this%jm_getRequestHashMap_0()
            j_downloadableFileObject => jtemp15%jm_get_1(DownloadItemData_jstatic_FILE())
            jtemp16 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp16%jm_isValid_1(j_downloadableFileObject)) then
                j_fileItem => FileItem_jcast(j_downloadableFileObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                call HttpFileUploadUtil_jm_log_1(j_fileItem)
                if (JR_same(this%jm_isValid_2(j_fileName, j_size), .false.)) then
                    jresult = .false.
                    return
                else
                    call this%jm_processFile_1(j_fileItem)
                    jtemp18 => this%jm_getRequestHashMap_0()
                    jdiscardRef => jtemp18%jm_put_2(DownloadItemData_jstatic_SIZE(), JR_longString(j_size))
                end if
            else
                jtemp17 => this%jm_getRequestHashMap_0()
                jdiscardRef => jtemp17%jm_remove_1(DownloadItemData_jstatic_FILE())
            end if
            jtemp19 => this%jm_getRequestHashMap_0()
            j_licenseFileObject => jtemp19%jm_get_1(DownloadItemData_jstatic_LICENSE_FILE())
            jtemp20 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp20%jm_isValid_1(j_licenseFileObject)) then
                j_fileItem => FileItem_jcast(j_licenseFileObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                call HttpFileUploadUtil_jm_log_1(j_fileItem)
                if (JR_same(this%jm_isValid_2(j_fileName, j_size), .false.)) then
                    continue
                else
                    call this%jm_processFile_1(j_fileItem)
                end if
            else
                jtemp21 => this%jm_getRequestHashMap_0()
                jdiscardRef => jtemp21%jm_remove_1(DownloadItemData_jstatic_LICENSE_FILE())
            end if
            jtemp22 => this%jm_getRequestHashMap_0()
            j_extraFilesObject => jtemp22%jm_get_1(DownloadItemData_jstatic_EXTRA_FILES())
            jtemp23 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp23%jm_isValid_1(j_extraFilesObject)) then
                j_fileItem => FileItem_jcast(j_extraFilesObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                call HttpFileUploadUtil_jm_log_1(j_fileItem)
                if (JR_same(this%jm_isValid_2(j_fileName, j_size), .false.)) then
                    continue
                else
                    call this%jm_processFile_1(j_fileItem)
                    call this%jm_unzip_1(j_fileItem)
                end if
            else
                jtemp24 => this%jm_getRequestHashMap_0()
                jdiscardRef => jtemp24%jm_remove_1(DownloadItemData_jstatic_EXTRA_FILES())
            end if
            j_hashMap => this%jm_getRequestHashMap_0()
            jdiscardRef => j_hashMap%jm_put_2(this%f_basicItemData%f_ID, this%f_itemInterface%jm_getId_0())
            j_licenseObject => j_hashMap%jm_get_1(DownloadItemData_jstatic_LICENSE_FILE())
            if (associated(j_licenseObject)) then
                associate (jstatic_N81208 => FileItem_jcast(j_licenseObject))
                jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_LICENSE_FILE(), jstatic_N81208%jm_getName_0())
                end associate
            else
                jtemp25 => StringUtil_jm_getInstance_0()
                jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_LICENSE_FILE(), jtemp25%f_EMPTY_STRING)
            end if
            j_fileObject => j_hashMap%jm_get_1(DownloadItemData_jstatic_FILE())
            if (associated(j_fileObject)) then
                associate (jstatic_N81438 => FileItem_jcast(j_fileObject))
                jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_FILE(), jstatic_N81438%jm_getName_0())
                end associate
            else
                jtemp26 => StringUtil_jm_getInstance_0()
                jdiscardRef => j_hashMap%jm_put_2(DownloadItemData_jstatic_FILE(), jtemp26%f_EMPTY_STRING)
            end if
            this%f_downloadableItem => DownloadableItem_jnew_1(j_hashMap)
            j_downloadableItemValidation => DownloadableItemValidation_jnew_1(this%f_downloadableItem)
            if (JR_same(j_downloadableItemValidation%jm_isValid_0(), .false.)) then
                associate (jstatic_N81620 => LogConfigTypes_jstatic_LOGGING())
                jtemp27 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N81620%jm_contains_1(jtemp27%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('DownloadableItem is not valid', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jresult = .true.
            return
  end function

  recursive function AddFileValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(AddFileValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddFileValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(AddFileValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function AddFileValidationView_jm_validationInfo_0(this) result(jresult)
    class(AddFileValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_command
    character(len=:), allocatable :: j_ITEM_NOT_FOUND
    class(BasicItemValidation), pointer :: j_basicItemValidation
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_fullCategory
    class(AbFile), pointer :: j_categoryFile
    class(JObject), pointer :: j_downloadableFileObject
    class(FileItem), pointer :: j_fileItem
    character(len=:), allocatable :: j_fileName
    integer(8) :: j_size
    class(JObject), pointer :: j_licenseFileObject
    class(JObject), pointer :: j_extraFilesObject
    class(DownloadableItemValidation), pointer :: j_downloadableItemValidation
    character(len=:), allocatable :: j_log
    class(HashMap), pointer :: jtemp29
    class(StringValidationUtil), pointer :: jtemp30
    class(StringUtil), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
    class(WeblisketSession), pointer :: jtemp33
    class(StringMaker), pointer :: jtemp34
    class(StringMaker), pointer :: jtemp35
    class(StringMaker), pointer :: jtemp36
    class(StringMaker), pointer :: jtemp37
    class(LogConfigTypeFactory), pointer :: jtemp38
    class(HashMap), pointer :: jtemp39
    class(HttpFileUploadUtil), pointer :: jtemp40
    class(HashMap), pointer :: jtemp41
    class(HttpFileUploadUtil), pointer :: jtemp42
    class(HashMap), pointer :: jtemp43
    class(HttpFileUploadUtil), pointer :: jtemp44
    class(LogConfigTypeFactory), pointer :: jtemp45
    class(LogConfigTypeFactory), pointer :: jtemp46
    logical :: jsc_N82194
    logical :: jsc_N82236
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_stringBuffer => StringMaker_jnew_0()
            jtemp29 => this%jm_getRequestHashMap_0()
            j_command = JR_toString(jtemp29%jm_get_1(GLOBALS2_jstatic_ADMINCOMMAND()))
            jtemp30 => StringValidationUtil_jm_getInstance_0()
            jsc_N82194 = jtemp30%jm_isEmpty_1(j_command)
            if (.not. jsc_N82194) then
                jsc_N82236 = (JR_compareTo(j_command, AddFileValidationView_jstatic_ADDPRODUCT()) /= 0)
                if (jsc_N82236) then
                    jsc_N82236 = (JR_compareTo(j_command, AddFileValidationView_jstatic_ADDANOTHERDOWNLOADABLE()) /= 0)
                end if
                jsc_N82194 = (jsc_N82236)
            end if
            if (jsc_N82194) then
                jtemp31 => StringUtil_jm_getInstance_0()
                jresult = jtemp31%f_EMPTY_STRING
                return
            end if
            if ((.not. associated(this%f_itemInterface))) then
                j_ITEM_NOT_FOUND = 'Item Does Not Exist'
                associate (jstatic_N82438 => LogConfigTypes_jstatic_LOGGING())
                jtemp32 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N82438%jm_contains_1(jtemp32%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(j_ITEM_NOT_FOUND, this, 'validationInfo()')
                end if
                end associate
                jresult = j_ITEM_NOT_FOUND
                return
            end if
            j_basicItemValidation => BasicItemValidation_jnew_1(this%f_itemInterface)
            if (JR_same(j_basicItemValidation%jm_isValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(j_basicItemValidation%jm_validationInfo_0())
                jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
            end if
            jtemp33 => this%jm_getWeblisketSession_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp33%jm_getStoreName_0())
            jtemp37 => StringMaker_jnew_0()
            jtemp36 => jtemp37%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp35 => jtemp36%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
            jtemp34 => jtemp35%jm_append_1(this%f_itemInterface%jm_getCategory_0())
            j_fullCategory = jtemp34%jm_toString_0()
            associate (jstatic_N82919 => LogConfigTypes_jstatic_LOGGING())
            jtemp38 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N82919%jm_contains_1(jtemp38%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Category: ' // j_fullCategory), this, 'validationInfo()')
            end if
            end associate
            j_categoryFile => AbFile_jm_createAbFile_1(j_fullCategory)
            if ((.not. j_categoryFile%jm_isDirectory_0())) then
                jdiscardRef => j_stringBuffer%jm_append_1('Category ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getCategory_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' does not exist.')
                jdiscardRef => j_stringBuffer%jm_append_1('<br />')
            end if
            jtemp39 => this%jm_getRequestHashMap_0()
            j_downloadableFileObject => jtemp39%jm_get_1(DownloadItemData_jstatic_FILE())
            jtemp40 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp40%jm_isValid_1(j_downloadableFileObject)) then
                j_fileItem => FileItem_jcast(j_downloadableFileObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                jdiscardString = this%jm_validationInfo_3(j_stringBuffer, j_fileName, j_size)
            else
                jdiscardRef => j_stringBuffer%jm_append_1('Download File Missing')
                jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
            end if
            jtemp41 => this%jm_getRequestHashMap_0()
            j_licenseFileObject => jtemp41%jm_get_1(DownloadItemData_jstatic_LICENSE_FILE())
            jtemp42 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp42%jm_isValid_1(j_licenseFileObject)) then
                j_fileItem => FileItem_jcast(j_licenseFileObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                jdiscardString = this%jm_validationInfo_3(j_stringBuffer, j_fileName, j_size)
            else
                continue
            end if
            jtemp43 => this%jm_getRequestHashMap_0()
            j_extraFilesObject => jtemp43%jm_get_1(DownloadItemData_jstatic_EXTRA_FILES())
            jtemp44 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp44%jm_isValid_1(j_extraFilesObject)) then
                j_fileItem => FileItem_jcast(j_extraFilesObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                jdiscardString = this%jm_validationInfo_3(j_stringBuffer, j_fileName, j_size)
            else
                continue
            end if
            if (associated(this%f_downloadableItem)) then
                j_downloadableItemValidation => DownloadableItemValidation_jnew_1(this%f_downloadableItem)
                if (JR_same(j_downloadableItemValidation%jm_isValid_0(), .false.)) then
                    j_log = j_downloadableItemValidation%jm_validationInfo_0()
                    associate (jstatic_N84328 => LogConfigTypes_jstatic_LOGGING())
                    jtemp45 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N84328%jm_contains_1(jtemp45%f_VIEW)) then
                        call this%f_logUtil%jm_putF_3(j_log, this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    jdiscardRef => j_stringBuffer%jm_append_1(j_log)
                    jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
                end if
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function AddFileValidationView_jm_isValid_2(this, j_fileName, j_size) result(jresult)
    class(AddFileValidationView), target :: this
    character(len=*), intent(in) :: j_fileName
    integer(8), value :: j_size
    logical :: jresult
    class(FileData), pointer :: j_fileData
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp47
    class(LogConfigTypeFactory), pointer :: jtemp48
    class(StringValidationUtil), pointer :: jtemp49
    class(LogConfigTypeFactory), pointer :: jtemp50
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileData => FileData_jm_getInstance_0()
        if ((j_size > int(j_fileData%f_MINDOWNLOADABLEFILESIZE, 8))) then
            if ((j_size < int(j_fileData%f_MAXDOWNLOADABLEFILESIZE, 8))) then
                jtemp49 => StringValidationUtil_jm_getInstance_0()
                if ((.not. jtemp49%jm_isValidRequired_3(j_fileName, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                    associate (jstatic_N85541 => LogConfigTypes_jstatic_LOGGING())
                    jtemp50 => LogConfigTypeFactory_jm_getInstance_0()
                    if (jstatic_N85541%jm_contains_1(jtemp50%f_VIEW)) then
                        j_stringBuffer => StringMaker_jnew_0()
                        jdiscardRef => j_stringBuffer%jm_append_1('File name is not valid: ')
                        jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
                        call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                    end if
                    end associate
                    jresult = .false.
                    return
                else
                    continue
                end if
            else
                associate (jstatic_N85142 => LogConfigTypes_jstatic_LOGGING())
                jtemp48 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N85142%jm_contains_1(jtemp48%f_VIEW)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('File Size To Large: ')
                    jdiscardRef => j_stringBuffer%jm_appendlong_1(j_size)
                    jdiscardRef => j_stringBuffer%jm_append_1('>')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXDOWNLOADABLEFILESIZE)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
        else
            associate (jstatic_N84789 => LogConfigTypes_jstatic_LOGGING())
            jtemp47 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N84789%jm_contains_1(jtemp47%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('File Size To Small: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_size)
                jdiscardRef => j_stringBuffer%jm_append_1('>')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINDOWNLOADABLEFILESIZE)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive subroutine AddFileValidationView_jm_validationInfo_3(this, j_stringBuffer, j_fileName, j_size)
    class(AddFileValidationView), target :: this
    class(StringMaker), target, optional :: j_stringBuffer
    character(len=*), intent(in) :: j_fileName
    integer(8), value :: j_size
    class(FileData), pointer :: j_fileData
    class(StringValidationUtil), pointer :: jtemp51
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileData => FileData_jm_getInstance_0()
        if ((j_size > int(j_fileData%f_MINDOWNLOADABLEFILESIZE, 8))) then
            if ((j_size < int(j_fileData%f_MAXDOWNLOADABLEFILESIZE, 8))) then
                jtemp51 => StringValidationUtil_jm_getInstance_0()
                if ((.not. jtemp51%jm_isValidRequired_3(j_fileName, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                    jdiscardRef => j_stringBuffer%jm_append_1('File Name must be more than ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINLEN)
                    jdiscardRef => j_stringBuffer%jm_append_1(' and less than ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXLEN)
                    jdiscardRef => j_stringBuffer%jm_append_1(' characters in length: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_fileName)
                    jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
                else
                    continue
                end if
            else
                jdiscardRef => j_stringBuffer%jm_append_1('File Is Not The Right Size. ')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINDOWNLOADABLEFILESIZE)
                jdiscardRef => j_stringBuffer%jm_append_1('< >')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXDOWNLOADABLEFILESIZE)
                jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
            end if
        end if
  end subroutine

  recursive function AddFileValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AddFileValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%DownloadableInventoryItemView%jm_getTransformInfoInterface_0()
        return
  end function
end module AddFileValidationView_m

