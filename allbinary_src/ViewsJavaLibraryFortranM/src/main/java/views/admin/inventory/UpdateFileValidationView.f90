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
! package views.admin.inventory
module UpdateFileValidationView_m
  use JR_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasicItemValidation_m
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
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use CommonSeps_m
  use CommonStrings_m
  use FileItem_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use InventoryItemView_m
  use WeblisketSession_m
  implicit none

  type, extends(InventoryItemView) :: UpdateFileValidationView
  contains
    procedure :: jm_isValid_0 => UpdateFileValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => UpdateFileValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => UpdateFileValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => UpdateFileValidationView_jm_validationInfo_0
    procedure :: jm_isValid_2 => UpdateFileValidationView_jm_isValid_2
    procedure :: jm_validationInfo_4 => UpdateFileValidationView_jm_validationInfo_4
    procedure :: jm_getTransformInfoInterface_0 => UpdateFileValidationView_jm_getTransformInfoInterface_0
  end type

  ! UpdateFileValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: UpdateFileValidationView_jas_ValidationComponentInterface
    class(UpdateFileValidationView), pointer :: jtarget => null()
  end type

  character(len=:), allocatable, save :: UpdateFileValidationView_jcell_UPDATEPRODUCT
  logical, save :: UpdateFileValidationView_jset_UPDATEPRODUCT = .false.

contains

  function UpdateFileValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpdateFileValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpdateFileValidationView)
      jresult => object
    class is (UpdateFileValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function UpdateFileValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(UpdateFileValidationView), target :: object
    class(UpdateFileValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'UpdateFileValidationView'
    jresult%jtarget => object
  end function

  function UpdateFileValidationView_jstatic_UPDATEPRODUCT() result(jresult)
    character(len=:), allocatable :: jresult
    class(CommonStrings), pointer :: jtemp1
    if (.not. UpdateFileValidationView_jset_UPDATEPRODUCT) then
      UpdateFileValidationView_jset_UPDATEPRODUCT = .true.
      jtemp1 => CommonStrings_jm_getInstance_0()
    UpdateFileValidationView_jcell_UPDATEPRODUCT = jtemp1%f_UPDATE
    end if
    jresult = UpdateFileValidationView_jcell_UPDATEPRODUCT
  end function

  subroutine UpdateFileValidationView_jsetstatic_UPDATEPRODUCT(jvalue)
    character(len=*), intent(in) :: jvalue
    UpdateFileValidationView_jset_UPDATEPRODUCT = .true.
    UpdateFileValidationView_jcell_UPDATEPRODUCT = jvalue
  end subroutine

  recursive function UpdateFileValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UpdateFileValidationView), pointer :: this
    allocate(this)
    this%jclass = 'UpdateFileValidationView'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
  end function

  recursive function UpdateFileValidationView_jm_isValid_0(this) result(jresult)
    class(UpdateFileValidationView), target :: this
    logical :: jresult
    character(len=:), allocatable :: j_command
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_fullCategory
    class(AbFile), pointer :: j_categoryFile
    class(InventoryEntity), pointer :: j_inventoryEntity
    class(JObject), pointer :: j_anyType
    class(FileItem), pointer :: j_fileItem
    integer(8) :: j_size
    character(len=:), allocatable :: j_fileName
    class(HashMap), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(BasicItemValidation), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(WeblisketSession), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(InventoryEntityFactory), pointer :: jtemp8
    class(HashMap), pointer :: jtemp9
    class(HttpFileUploadUtil), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    logical :: jsc_N77679
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp2 => this%jm_getRequestHashMap_0()
            j_command = JR_toString(jtemp2%jm_get_1(GLOBALS2_jstatic_ADMINCOMMAND()))
            jsc_N77679 = .false.
            if (.not. jsc_N77679) then
                jsc_N77679 = (JR_compareTo(j_command, UpdateFileValidationView_jstatic_UPDATEPRODUCT()) /= 0)
            end if
            if (jsc_N77679) then
                associate (jstatic_N77759 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77759%jm_contains_1(jtemp3%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('Invalid AdminCommand=' // j_command), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp4 => BasicItemValidation_jnew_1(this%f_itemInterface)
            if (JR_same(jtemp4%jm_isValid_0(), .false.)) then
                associate (jstatic_N77972 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77972%jm_contains_1(jtemp5%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('BasicItem is not valid', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp6 => this%jm_getWeblisketSession_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp6%jm_getStoreName_0())
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jdiscardRef => j_stringBuffer%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
            jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getCategory_0())
            j_fullCategory = j_stringBuffer%jm_toString_0()
            j_categoryFile => AbFile_jm_createAbFile_1(j_fullCategory)
            if ((.not. j_categoryFile%jm_isDirectory_0())) then
                associate (jstatic_N78463 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N78463%jm_contains_1(jtemp7%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('Category Does Not Exist: ' // j_fullCategory), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp8 => InventoryEntityFactory_jm_getInstance_0()
            j_inventoryEntity => jtemp8%jm_getInventoryEntityInstance_0()
            if ((.not. associated(j_inventoryEntity%jm_getItem_1(this%f_itemInterface%jm_getId_0())))) then
                jresult = .false.
                return
            end if
            jtemp9 => this%jm_getRequestHashMap_0()
            j_anyType => jtemp9%jm_get_1(this%f_basicItemData%f_IMAGE)
            jtemp10 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp10%jm_isValid_1(j_anyType)) then
                j_fileItem => FileItem_jcast(j_anyType)
                j_size = j_fileItem%jm_getSize_0()
                j_fileName = j_fileItem%jm_getName_0()
                call HttpFileUploadUtil_jm_log_1(j_fileItem)
                if (JR_same(this%jm_isValid_2(j_fileName, j_size), .false.)) then
                    jresult = .false.
                    return
                end if
            end if
            jresult = .true.
            return
  end function

  recursive function UpdateFileValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(UpdateFileValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateFileValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(UpdateFileValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function UpdateFileValidationView_jm_validationInfo_0(this) result(jresult)
    class(UpdateFileValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: j_command
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_fullCategory
    class(JObject), pointer :: j_anyType
    class(FileItem), pointer :: j_fileItem
    integer(8) :: j_size
    character(len=:), allocatable :: j_fileName
    character(len=:), allocatable :: j_fileItemFieldName
    class(HashMap), pointer :: jtemp12
    class(CommonSeps), pointer :: jtemp13
    class(BasicItemValidation), pointer :: jtemp14
    class(WeblisketSession), pointer :: jtemp15
    class(LogConfigTypeFactory), pointer :: jtemp16
    class(InventoryEntity), pointer :: jtemp17
    class(InventoryEntityFactory), pointer :: jtemp18
    class(LogConfigTypeFactory), pointer :: jtemp19
    class(HashMap), pointer :: jtemp20
    class(HttpFileUploadUtil), pointer :: jtemp21
    logical :: jsc_N79523
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jtemp12 => this%jm_getRequestHashMap_0()
        j_command = JR_toString(jtemp12%jm_get_1(GLOBALS2_jstatic_ADMINCOMMAND()))
        jsc_N79523 = .false.
        if (.not. jsc_N79523) then
            jsc_N79523 = (JR_compareTo(j_command, UpdateFileValidationView_jstatic_UPDATEPRODUCT()) /= 0)
        end if
        if (jsc_N79523) then
            jtemp13 => CommonSeps_jm_getInstance_0()
            jresult = jtemp13%f_SPACE
            return
        end if
        jtemp14 => BasicItemValidation_jnew_1(this%f_itemInterface)
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp14%jm_validationInfo_0())
        jtemp15 => this%jm_getWeblisketSession_0()
        j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp15%jm_getStoreName_0())
        j_fullCategory = ((JR_toString(URLGLOBALS_jm_getWebappPath_0()) // j_storeFrontInterface%jm_getCurrentHostNamePath_0()) // this%f_itemInterface%jm_getCategory_0())
        associate (jstatic_N79860 => LogConfigTypes_jstatic_LOGGING())
        jtemp16 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N79860%jm_contains_1(jtemp16%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Category: ' // j_fullCategory), this, 'validationInfo()')
        end if
        end associate
        continue ! try
            jtemp18 => InventoryEntityFactory_jm_getInstance_0()
            jtemp17 => jtemp18%jm_getInventoryEntityInstance_0()
            if ((.not. associated(jtemp17%jm_getItem_1(this%f_itemInterface%jm_getId_0())))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Item does not exist.<br>')
            end if
        jtemp20 => this%jm_getRequestHashMap_0()
        j_anyType => jtemp20%jm_get_1(this%f_basicItemData%f_IMAGE)
        jtemp21 => HttpFileUploadUtil_jm_getInstance_0()
        if (jtemp21%jm_isValid_1(j_anyType)) then
            j_fileItem => FileItem_jcast(j_anyType)
            j_size = j_fileItem%jm_getSize_0()
            j_fileName = j_fileItem%jm_getName_0()
            j_fileItemFieldName = j_fileItem%jm_getFieldName_0()
            jdiscardString = this%jm_validationInfo_4(j_stringBuffer, j_fileName, j_fileItemFieldName, j_size)
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function UpdateFileValidationView_jm_isValid_2(this, j_fileName, j_size) result(jresult)
    class(UpdateFileValidationView), target :: this
    character(len=*), intent(in) :: j_fileName
    integer(8), value :: j_size
    logical :: jresult
    class(FileData), pointer :: j_fileData
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp22
    class(StringValidationUtil), pointer :: jtemp23
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileData => FileData_jm_getInstance_0()
        if ((j_size > int(j_fileData%f_MINIMAGEFILESIZE, 8))) then
            if ((j_size < int(j_fileData%f_MAXIMAGEFILESIZE, 8))) then
                jtemp23 => StringValidationUtil_jm_getInstance_0()
                if ((.not. jtemp23%jm_isValidRequired_3(j_fileName, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                    jresult = .false.
                    return
                end if
            else
                associate (jstatic_N80728 => LogConfigTypes_jstatic_LOGGING())
                jtemp22 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N80728%jm_contains_1(jtemp22%f_VIEW)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('File Size To Large: ')
                    jdiscardRef => j_stringBuffer%jm_appendlong_1(j_size)
                    jdiscardRef => j_stringBuffer%jm_append_1('>')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXIMAGEFILESIZE)
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            call this%jm_processImageFiles_0()
        end if
        jresult = .true.
        return
  end function

  recursive subroutine UpdateFileValidationView_jm_validationInfo_4(this, j_stringBuffer, j_fileName, j_fileItemFieldName, j_size)
    class(UpdateFileValidationView), target :: this
    class(StringMaker), target, optional :: j_stringBuffer
    character(len=*), intent(in) :: j_fileName
    character(len=*), intent(in) :: j_fileItemFieldName
    integer(8), value :: j_size
    class(FileData), pointer :: j_fileData
    class(StringValidationUtil), pointer :: jtemp24
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_fileData => FileData_jm_getInstance_0()
        if ((j_size > int(j_fileData%f_MINIMAGEFILESIZE, 8))) then
            if ((JR_compareTo(j_fileItemFieldName, this%f_basicItemData%f_IMAGE) == 0)) then
                if ((j_size < int(j_fileData%f_MAXIMAGEFILESIZE, 8))) then
                    jtemp24 => StringValidationUtil_jm_getInstance_0()
                    if ((.not. jtemp24%jm_isValidRequired_3(j_fileName, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                        jdiscardRef => j_stringBuffer%jm_append_1('FileName must be >')
                        jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINLEN)
                        jdiscardRef => j_stringBuffer%jm_append_1('and <')
                        jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXLEN)
                        jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                    end if
                else
                    jdiscardRef => j_stringBuffer%jm_append_1('Image File Is Not The Right Size. ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINIMAGEFILESIZE)
                    jdiscardRef => j_stringBuffer%jm_append_1('< > ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXIMAGEFILESIZE)
                    jdiscardRef => j_stringBuffer%jm_append_1('<br />')
                end if
            end if
        end if
  end subroutine

  recursive function UpdateFileValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(UpdateFileValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%InventoryItemView%jm_getTransformInfoInterface_0()
        return
  end function
end module UpdateFileValidationView_m

