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
module AddFileValidationView_m
  use JR_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasicItemData_m
  use BasicItemValidation_m
  use MoneyException_m
  use InventoryEntityFactory_m
  use GLOBALS2_m
  use URLGLOBALS_m
  use HttpFileUploadUtil_m
  use UploadMediaSingleton_m
  use LogUtil_m
  use ValidationComponentInterface_m
  use AbFile_m
  use FileData_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use CommonLabels_m
  use FileItem_m
  use Document_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use Boolean_m
  use InventoryItemView_m
  use WeblisketSession_m
  use InventoryEntity_m
  implicit none

  type, extends(InventoryItemView) :: AddFileValidationView
  contains
    procedure :: jm_isValid_0 => AddFileValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => AddFileValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => AddFileValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => AddFileValidationView_jm_validationInfo_0
    procedure :: jm_isValid_2 => AddFileValidationView_jm_isValid_2
    procedure :: jm_validationInfo_4 => AddFileValidationView_jm_validationInfo_4
    procedure :: jm_getTransformInfoInterface_0 => AddFileValidationView_jm_getTransformInfoInterface_0
  end type

  ! AddFileValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: AddFileValidationView_jas_ValidationComponentInterface
    class(AddFileValidationView), pointer :: jtarget => null()
  end type

  character(len=:), allocatable, save :: AddFileValidationView_jcell_ADDPRODUCT
  logical, save :: AddFileValidationView_jset_ADDPRODUCT = .false.
  character(len=:), allocatable, save :: AddFileValidationView_jcell_NEXTSTEP
  logical, save :: AddFileValidationView_jset_NEXTSTEP = .false.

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
      AddFileValidationView_jcell_ADDPRODUCT = 'Add Product'
    end if
    jresult = AddFileValidationView_jcell_ADDPRODUCT
  end function

  subroutine AddFileValidationView_jsetstatic_ADDPRODUCT(jvalue)
    character(len=*), intent(in) :: jvalue
    AddFileValidationView_jset_ADDPRODUCT = .true.
    AddFileValidationView_jcell_ADDPRODUCT = jvalue
  end subroutine

  function AddFileValidationView_jstatic_NEXTSTEP() result(jresult)
    character(len=:), allocatable :: jresult
    class(CommonLabels), pointer :: jtemp1
    if (.not. AddFileValidationView_jset_NEXTSTEP) then
      AddFileValidationView_jset_NEXTSTEP = .true.
      jtemp1 => CommonLabels_jm_getInstance_0()
    AddFileValidationView_jcell_NEXTSTEP = (jtemp1%f_NEXT // ' Step')
    end if
    jresult = AddFileValidationView_jcell_NEXTSTEP
  end function

  subroutine AddFileValidationView_jsetstatic_NEXTSTEP(jvalue)
    character(len=*), intent(in) :: jvalue
    AddFileValidationView_jset_NEXTSTEP = .true.
    AddFileValidationView_jcell_NEXTSTEP = jvalue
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
    class(StringMaker), pointer :: j_stringBuffer
    class(BasicItemValidation), pointer :: j_basicItemValidation
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_fullCategory
    class(AbFile), pointer :: j_categoryFile
    class(JObject), pointer :: j_imageFileItemObject
    class(FileItem), pointer :: j_fileItem
    character(len=:), allocatable :: j_fileName
    integer(8) :: j_size
    class(HashMap), pointer :: jtemp2
    class(StringValidationUtil), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(WeblisketSession), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(InventoryEntity), pointer :: jtemp12
    class(InventoryEntityFactory), pointer :: jtemp13
    class(LogConfigTypeFactory), pointer :: jtemp14
    class(HashMap), pointer :: jtemp15
    class(HttpFileUploadUtil), pointer :: jtemp16
    class(LogConfigTypeFactory), pointer :: jtemp17
    logical :: jsc_N75658
    logical :: jsc_N75700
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
            jtemp3 => StringValidationUtil_jm_getInstance_0()
            jsc_N75658 = jtemp3%jm_isEmpty_1(j_command)
            if (.not. jsc_N75658) then
                jsc_N75700 = (JR_compareTo(j_command, AddFileValidationView_jstatic_ADDPRODUCT()) /= 0)
                if (jsc_N75700) then
                    jsc_N75700 = (JR_compareTo(j_command, AddFileValidationView_jstatic_NEXTSTEP()) /= 0)
                end if
                jsc_N75658 = (jsc_N75700)
            end if
            if (jsc_N75658) then
                associate (jstatic_N75802 => LogConfigTypes_jstatic_LOGGING())
                jtemp4 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N75802%jm_contains_1(jtemp4%f_VIEW)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Invalid AdminCommand: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(j_command)
                    jdiscardRef => j_stringBuffer%jm_append_1(' must be: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(AddFileValidationView_jstatic_ADDPRODUCT())
                    jdiscardRef => j_stringBuffer%jm_append_1(' or ')
                    jdiscardRef => j_stringBuffer%jm_append_1(AddFileValidationView_jstatic_NEXTSTEP())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            j_basicItemValidation => BasicItemValidation_jnew_1(this%f_itemInterface)
            if (JR_same(j_basicItemValidation%jm_isValid_0(), .false.)) then
                associate (jstatic_N76278 => LogConfigTypes_jstatic_LOGGING())
                jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76278%jm_contains_1(jtemp5%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(j_basicItemValidation%jm_validationInfo_0(), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp6 => this%jm_getWeblisketSession_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp6%jm_getStoreName_0())
            call this%f_itemInterface%jm_setCategory_1((j_storeFrontInterface%jm_getCategoryPath_0() // this%f_itemInterface%jm_getCategory_0()))
            jtemp10 => StringMaker_jnew_0()
            jtemp9 => jtemp10%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp8 => jtemp9%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
            jtemp7 => jtemp8%jm_append_1(this%f_itemInterface%jm_getCategory_0())
            j_fullCategory = jtemp7%jm_toString_0()
            j_categoryFile => AbFile_jm_createAbFile_1(j_fullCategory)
            if ((.not. j_categoryFile%jm_isDirectory_0())) then
                associate (jstatic_N76780 => LogConfigTypes_jstatic_LOGGING())
                jtemp11 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76780%jm_contains_1(jtemp11%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3(('Category Does Not Exist: ' // j_fullCategory), this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp13 => InventoryEntityFactory_jm_getInstance_0()
            jtemp12 => jtemp13%jm_getInventoryEntityInstance_0()
            if (associated(jtemp12%jm_getItem_1(this%f_itemInterface%jm_getId_0()))) then
                associate (jstatic_N77000 => LogConfigTypes_jstatic_LOGGING())
                jtemp14 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N77000%jm_contains_1(jtemp14%f_VIEW)) then
                    call this%f_logUtil%jm_putF_3('Item Already Exists', this, this%f_commonStrings%f_IS_VALID)
                end if
                end associate
                jresult = .false.
                return
            end if
            jtemp15 => this%jm_getRequestHashMap_0()
            j_imageFileItemObject => jtemp15%jm_get_1(this%f_basicItemData%f_IMAGE)
            jtemp16 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp16%jm_isValid_1(j_imageFileItemObject)) then
                j_fileItem => FileItem_jcast(j_imageFileItemObject)
                j_fileName = j_fileItem%jm_getName_0()
                j_size = j_fileItem%jm_getSize_0()
                call HttpFileUploadUtil_jm_log_1(j_fileItem)
                if (JR_same(this%jm_isValid_2(j_fileName, j_size), .false.)) then
                    jresult = .false.
                    return
                end if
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
    class(BasicItemValidation), pointer :: j_basicItemValidation
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    character(len=:), allocatable :: j_fullCategory
    class(AbFile), pointer :: j_categoryFile
    class(JObject), pointer :: j_anyType
    class(FileItem), pointer :: j_fileItem
    character(len=:), allocatable :: j_fileName
    character(len=:), allocatable :: j_fileItemFieldName
    integer(8) :: j_size
    class(HashMap), pointer :: jtemp18
    class(StringValidationUtil), pointer :: jtemp19
    class(StringUtil), pointer :: jtemp20
    class(WeblisketSession), pointer :: jtemp21
    class(StringMaker), pointer :: jtemp22
    class(StringMaker), pointer :: jtemp23
    class(StringMaker), pointer :: jtemp24
    class(StringMaker), pointer :: jtemp25
    class(LogConfigTypeFactory), pointer :: jtemp26
    class(InventoryEntity), pointer :: jtemp27
    class(InventoryEntityFactory), pointer :: jtemp28
    class(LogConfigTypeFactory), pointer :: jtemp29
    class(HashMap), pointer :: jtemp30
    class(HttpFileUploadUtil), pointer :: jtemp31
    class(LogConfigTypeFactory), pointer :: jtemp32
    logical :: jsc_N77927
    logical :: jsc_N77969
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
            jtemp18 => this%jm_getRequestHashMap_0()
            j_command = JR_toString(jtemp18%jm_get_1(GLOBALS2_jstatic_ADMINCOMMAND()))
            jtemp19 => StringValidationUtil_jm_getInstance_0()
            jsc_N77927 = jtemp19%jm_isEmpty_1(j_command)
            if (.not. jsc_N77927) then
                jsc_N77969 = (JR_compareTo(j_command, AddFileValidationView_jstatic_ADDPRODUCT()) /= 0)
                if (jsc_N77969) then
                    jsc_N77969 = (JR_compareTo(j_command, AddFileValidationView_jstatic_NEXTSTEP()) /= 0)
                end if
                jsc_N77927 = (jsc_N77969)
            end if
            if (jsc_N77927) then
                jtemp20 => StringUtil_jm_getInstance_0()
                jresult = jtemp20%f_EMPTY_STRING
                return
            end if
            j_basicItemValidation => BasicItemValidation_jnew_1(this%f_itemInterface)
            if (JR_same(j_basicItemValidation%jm_isValid_0(), .false.)) then
                jdiscardRef => j_stringBuffer%jm_append_1(j_basicItemValidation%jm_validationInfo_0())
                jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
            end if
            jtemp21 => this%jm_getWeblisketSession_0()
            j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp21%jm_getStoreName_0())
            jtemp25 => StringMaker_jnew_0()
            jtemp24 => jtemp25%jm_append_1(URLGLOBALS_jm_getWebappPath_0())
            jtemp23 => jtemp24%jm_append_1(j_storeFrontInterface%jm_getCurrentHostNamePath_0())
            jtemp22 => jtemp23%jm_append_1(this%f_itemInterface%jm_getCategory_0())
            j_fullCategory = jtemp22%jm_toString_0()
            associate (jstatic_N78465 => LogConfigTypes_jstatic_LOGGING())
            jtemp26 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N78465%jm_contains_1(jtemp26%f_VIEW)) then
                call this%f_logUtil%jm_putF_3(('Category: ' // j_fullCategory), this, 'validationInfo()')
            end if
            end associate
            j_categoryFile => AbFile_jm_createAbFile_1(j_fullCategory)
            if ((.not. j_categoryFile%jm_isDirectory_0())) then
                jdiscardRef => j_stringBuffer%jm_append_1('Category ')
                jdiscardRef => j_stringBuffer%jm_append_1(this%f_itemInterface%jm_getCategory_0())
                jdiscardRef => j_stringBuffer%jm_append_1(' does not exist.<br />')
            end if
            continue ! try
                jtemp28 => InventoryEntityFactory_jm_getInstance_0()
                jtemp27 => jtemp28%jm_getInventoryEntityInstance_0()
                if (associated(jtemp27%jm_getItem_1(this%f_itemInterface%jm_getId_0()))) then
                    jdiscardRef => j_stringBuffer%jm_append_1('Id is already in use. Refresh the page for a valid id.<br/>')
                end if
            jtemp30 => this%jm_getRequestHashMap_0()
            j_anyType => jtemp30%jm_get_1(this%f_basicItemData%f_IMAGE)
            jtemp31 => HttpFileUploadUtil_jm_getInstance_0()
            if (jtemp31%jm_isValid_1(j_anyType)) then
                j_fileItem => FileItem_jcast(j_anyType)
                j_fileName = j_fileItem%jm_getName_0()
                j_fileItemFieldName = j_fileItem%jm_getFieldName_0()
                j_size = j_fileItem%jm_getSize_0()
                jdiscardString = this%jm_validationInfo_4(j_stringBuffer, j_fileName, j_fileItemFieldName, j_size)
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
    class(AbPathData), pointer :: j_pathData
    character(len=:), allocatable :: j_extension
    class(UploadMediaSingleton), pointer :: j_uploadMedia
    class(LogConfigTypeFactory), pointer :: jtemp33
    class(LogConfigTypeFactory), pointer :: jtemp34
    class(StringValidationUtil), pointer :: jtemp35
    logical :: jsc_N80536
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
                jtemp35 => StringValidationUtil_jm_getInstance_0()
                if ((.not. jtemp35%jm_isValidRequired_3(j_fileName, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                    jresult = .false.
                    return
                else
                    j_pathData => AbPathData_jm_getInstance_0()
                    j_extension = j_pathData%jm_getExtension_1(j_fileName)
                    j_uploadMedia => UploadMediaSingleton_jm_getInstance_0()
                    jsc_N80536 = (.not. j_uploadMedia%jm_isWriterSupported_1(j_extension))
                    if (jsc_N80536) then
                        jsc_N80536 = (.not. j_uploadMedia%jm_isReaderSupported_1(j_extension))
                    end if
                    if (jsc_N80536) then
                        jresult = .false.
                        return
                    end if
                end if
            else
                associate (jstatic_N79979 => LogConfigTypes_jstatic_LOGGING())
                jtemp34 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N79979%jm_contains_1(jtemp34%f_VIEW)) then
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
        else
            associate (jstatic_N79619 => LogConfigTypes_jstatic_LOGGING())
            jtemp33 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N79619%jm_contains_1(jtemp33%f_VIEW)) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('File Size To Small: ')
                jdiscardRef => j_stringBuffer%jm_appendlong_1(j_size)
                jdiscardRef => j_stringBuffer%jm_append_1('>')
                jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINIMAGEFILESIZE)
                call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
            end if
            end associate
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive subroutine AddFileValidationView_jm_validationInfo_4(this, j_stringBuffer, j_fileName, j_fileItemFieldName, j_size)
    class(AddFileValidationView), target :: this
    class(StringMaker), target, optional :: j_stringBuffer
    character(len=*), intent(in) :: j_fileName
    character(len=*), intent(in) :: j_fileItemFieldName
    integer(8), value :: j_size
    class(FileData), pointer :: j_fileData
    class(AbPathData), pointer :: j_pathData
    character(len=:), allocatable :: j_extension
    class(UploadMediaSingleton), pointer :: j_uploadMedia
    class(StringValidationUtil), pointer :: jtemp36
    logical :: jsc_N81523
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
                    jtemp36 => StringValidationUtil_jm_getInstance_0()
                    if ((.not. jtemp36%jm_isValidRequired_3(j_fileName, j_fileData%f_MINLEN, j_fileData%f_MAXLEN))) then
                        jdiscardRef => j_stringBuffer%jm_append_1('FileName must be >')
                        jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINLEN)
                        jdiscardRef => j_stringBuffer%jm_append_1(' and <')
                        jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXLEN)
                        jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
                    else
                        j_pathData => AbPathData_jm_getInstance_0()
                        j_extension = j_pathData%jm_getExtension_1(j_fileName)
                        j_uploadMedia => UploadMediaSingleton_jm_getInstance_0()
                        jsc_N81523 = (.not. j_uploadMedia%jm_isWriterSupported_1(j_extension))
                        if (jsc_N81523) then
                            jsc_N81523 = (.not. j_uploadMedia%jm_isReaderSupported_1(j_extension))
                        end if
                        if (jsc_N81523) then
                            jdiscardRef => j_stringBuffer%jm_append_1('Image type: ')
                            jdiscardRef => j_stringBuffer%jm_append_1(j_extension)
                            jdiscardRef => j_stringBuffer%jm_append_1(' not supported.<br />')
                        end if
                    end if
                else
                    jdiscardRef => j_stringBuffer%jm_append_1('Image File Is To Large. ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINIMAGEFILESIZE)
                    jdiscardRef => j_stringBuffer%jm_append_1(' < > ')
                    jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXIMAGEFILESIZE)
                    jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
                end if
            end if
        else
            jdiscardRef => j_stringBuffer%jm_append_1('Image File Is To Small. ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MINIMAGEFILESIZE)
            jdiscardRef => j_stringBuffer%jm_append_1(' < > ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_fileData%f_MAXIMAGEFILESIZE)
            jdiscardRef => j_stringBuffer%jm_append_1('<br/>')
        end if
  end subroutine

  recursive function AddFileValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(AddFileValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%InventoryItemView%jm_getTransformInfoInterface_0()
        return
  end function
end module AddFileValidationView_m

