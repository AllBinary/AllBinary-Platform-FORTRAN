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
module InventoryItemView_m
  use JR_m
  use HashMap_m
  use Set_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use StoreFrontFactory_m
  use StoreFrontInterface_m
  use BasicItem_m
  use BasicItemData_m
  use BasicItemView_m
  use ItemInterface_m
  use DownloadableItem_m
  use DownloadableItemView_m
  use HttpFileUploadUtil_m
  use HttpRequestUtil_m
  use MultipartRequestParams_m
  use RequestMapInterface_m
  use LogUtil_m
  use AbPathData_m
  use PathUtil_m
  use StringMaker_m
  use MediaData_m
  use TransformInfoInterface_m
  use FileItem_m
  use HttpStoreComponentView_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use InventoryUploadMediaUtil_m
  use WeblisketSession_m
  implicit none

  type, extends(HttpStoreComponentView) :: InventoryItemView
    class(BasicItemData), pointer :: f_basicItemData => null()
    class(HttpServletRequest), pointer :: f_request => null()
    character(len=:), allocatable :: f_imageFileName
    class(MediaData), pointer :: f_mediaData => null()
    class(ItemInterface), pointer :: f_itemInterface => null()
    class(BasicArrayList), pointer :: f_downloadableItemVector => null()
    class(HashMap), pointer :: f_requestHashMap => null()
  contains
    procedure :: jm_getTypeId_0 => InventoryItemView_jm_getTypeId_0
    procedure :: jm_getFormData_0 => InventoryItemView_jm_getFormData_0
    procedure :: jm_addDomNodeInterfaces_0 => InventoryItemView_jm_addDomNodeInterfaces_0
    procedure :: jm_getItemInterface_0 => InventoryItemView_jm_getItemInterface_0
    procedure :: jm_view_0 => InventoryItemView_jm_view_0
    procedure :: jm_processImageFiles_0 => InventoryItemView_jm_processImageFiles_0
    procedure :: jm_setRequestHashMap_1 => InventoryItemView_jm_setRequestHashMap_1
    procedure :: jm_getRequestHashMap_0 => InventoryItemView_jm_getRequestHashMap_0
  end type

  ! InventoryItemView used as a RequestMapInterface
  type, extends(RequestMapInterface) :: InventoryItemView_jas_RequestMapInterface
    class(InventoryItemView), pointer :: jtarget => null()
  contains
    procedure :: jm_getRequestHashMap_0 => InventoryItemView_jas_RequestMapInterface_jm_getReques_0d011c8b
  end type

  integer(4), save :: InventoryItemView_jcell_TYPE_ID
  logical, save :: InventoryItemView_jset_TYPE_ID = .false.

contains

  function InventoryItemView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryItemView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryItemView)
      jresult => object
    class is (InventoryItemView_jas_RequestMapInterface)
      jresult => object%jtarget
    end select
  end function

  function InventoryItemView_jas_RequestMapInterface_jnew(object) result(jresult)
    class(InventoryItemView), target :: object
    class(InventoryItemView_jas_RequestMapInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'InventoryItemView'
    jresult%jtarget => object
  end function

  recursive function InventoryItemView_jas_RequestMapInterface_jm_getReques_0d011c8b(this) result(jresult)
    class(InventoryItemView_jas_RequestMapInterface), target :: this
    class(HashMap), pointer :: jresult
    jresult => this%jtarget%jm_getRequestHashMap_0()
  end function

  function InventoryItemView_jstatic_TYPE_ID() result(jresult)
    integer(4) :: jresult
    if (.not. InventoryItemView_jset_TYPE_ID) then
      InventoryItemView_jset_TYPE_ID = .true.
      InventoryItemView_jcell_TYPE_ID = 10
    end if
    jresult = InventoryItemView_jcell_TYPE_ID
  end function

  subroutine InventoryItemView_jsetstatic_TYPE_ID(jvalue)
    integer(4), value :: jvalue
    InventoryItemView_jset_TYPE_ID = .true.
    InventoryItemView_jcell_TYPE_ID = jvalue
  end subroutine

  recursive function InventoryItemView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(InventoryItemView), pointer :: this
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
    this%jclass = 'InventoryItemView'
    this%f_imageFileName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
        continue ! super()
        jtemp1 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        call this%jm_getFormData_0()
  end function

  recursive function InventoryItemView_jnew_2(j_transformInfoInterface, j_empty) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    character(len=*), intent(in) :: j_empty
    class(InventoryItemView), pointer :: this
    class(PageContext), pointer :: jtemp2
    allocate(this)
    this%jclass = 'InventoryItemView'
    this%f_imageFileName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicItemData => BasicItemData_jm_getInstance_0()
    
    
    
    
    
    
        continue ! super()
        jtemp2 => this%jm_getPageContext_0()
        this%f_request => HttpServletRequest_jcast(jtemp2%jm_getRequest_0())
  end function

  recursive function InventoryItemView_jm_getTypeId_0(this) result(jresult)
    class(InventoryItemView), target :: this
    integer(4) :: jresult
        jresult = InventoryItemView_jstatic_TYPE_ID()
        return
  end function

  recursive subroutine InventoryItemView_jm_getFormData_0(this)
    class(InventoryItemView), target :: this
    class(JObject), pointer :: j_imageFileItemObject
    class(FileItem), pointer :: j_fileItem
    class(AbPathData), pointer :: j_pathData
    class(PathUtil), pointer :: j_pathUtil
    class(StringMaker), pointer :: j_stringBuffer
    class(MultipartRequestParams), pointer :: jtemp3
    class(HashMap), pointer :: jtemp4
    class(HttpFileUploadUtil), pointer :: jtemp5
    class(HttpRequestUtil), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    logical :: jsc_N75716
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
        j_imageFileItemObject => jtemp4%jm_get_1(this%f_basicItemData%f_IMAGE)
        jtemp5 => HttpFileUploadUtil_jm_getInstance_0()
        if (jtemp5%jm_isValid_1(j_imageFileItemObject)) then
            j_fileItem => FileItem_jcast(j_imageFileItemObject)
            jsc_N75716 = associated(j_fileItem)
            if (jsc_N75716) then
                jsc_N75716 = (j_fileItem%jm_getSize_0() > 1)
            end if
            if (jsc_N75716) then
                jtemp6 => HttpRequestUtil_jm_getInstance_0()
                this%f_imageFileName = jtemp6%jm_generateFileName_1(j_fileItem%jm_getName_0())
                j_pathData => AbPathData_jm_getInstance_0()
                j_pathUtil => PathUtil_jm_getInstance_0()
                this%f_mediaData => MediaData_jm_get_1(j_pathData%jm_getExtension_1(this%f_imageFileName))
                this%f_imageFileName = j_pathUtil%jm_getWithoutExtension_1(this%f_imageFileName)
                associate (jstatic_N76059 => LogConfigTypes_jstatic_LOGGING())
                jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N76059%jm_contains_1(jtemp7%f_VIEWERROR)) then
                    j_stringBuffer => StringMaker_jnew_0()
                    jdiscardRef => j_stringBuffer%jm_append_1('Uploaded File Data: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_imageFileName)
                    jdiscardRef => j_stringBuffer%jm_append_1(' Extension: ')
                    jdiscardRef => j_stringBuffer%jm_append_1(this%f_mediaData%jm_getName_0())
                    call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, 'getFormData()')
                end if
                end associate
            end if
        end if
        this%f_itemInterface => ItemInterface_jcast(BasicItem_jnew_1(this%jm_getRequestHashMap_0()))
  end subroutine

  recursive subroutine InventoryItemView_jm_addDomNodeInterfaces_0(this)
    class(InventoryItemView), target :: this
    class(BasicArrayList), pointer :: j_vector
    class(DownloadableItem), pointer :: j_downloadableItem
    integer(4) :: j_size
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        continue
        j_size = this%f_downloadableItemVector%jm_size_0()
        j_index = 0
        do while ((j_index < j_size))
            j_downloadableItem => DownloadableItem_jcast(this%f_downloadableItemVector%jm_get_1(j_index))
            jdiscardBoolean = j_vector%jm_add_1(DownloadableItemView_jnew_1(j_downloadableItem))
            j_index = j_index + 1
        end do
        call this%jm_addDomNodeInterface_1(BasicItemView_jnew_2(this%f_itemInterface, j_vector))
  end subroutine

  recursive function InventoryItemView_jm_getItemInterface_0(this) result(jresult)
    class(InventoryItemView), target :: this
    class(ItemInterface), pointer :: jresult
        jresult => this%f_itemInterface
        return
  end function

  recursive function InventoryItemView_jm_view_0(this) result(jresult)
    class(InventoryItemView), target :: this
    character(len=:), allocatable :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp8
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

  recursive subroutine InventoryItemView_jm_processImageFiles_0(this)
    class(InventoryItemView), target :: this
    class(JObject), pointer :: j_set
    type(JRef), allocatable :: j_fieldNameArray(:)
    integer(4) :: j_size
    character(len=:), allocatable :: j_fieldName
    class(StoreFrontInterface), pointer :: j_storeFrontInterface
    class(InventoryUploadMediaUtil), pointer :: j_inventoryUploadMediaUtil
    class(FileItem), pointer :: j_fileItem
    integer(4) :: j_index
    class(HashMap), pointer :: jtemp9
    class(WeblisketSession), pointer :: jtemp10
    class(HashMap), pointer :: jtemp11
        jtemp9 => this%jm_getRequestHashMap_0()
        j_set => jtemp9%jm_keySet_0()
        j_fieldNameArray = j_set%jm_toArray_0()
        j_size = size(j_fieldNameArray, 1)
        j_index = 0
        do while ((j_index < j_size))
            j_fieldName = JR_toString(j_fieldNameArray((j_index) + 1)%v)
            if ((JR_compareTo(j_fieldName, this%f_basicItemData%f_IMAGE) == 0)) then
                jtemp10 => this%jm_getWeblisketSession_0()
                j_storeFrontInterface => StoreFrontFactory_jm_getInstance_1(jtemp10%jm_getStoreName_0())
                j_inventoryUploadMediaUtil => InventoryUploadMediaUtil_jnew_2(j_storeFrontInterface, this%f_itemInterface)
                jtemp11 => this%jm_getRequestHashMap_0()
                j_fileItem => FileItem_jcast(jtemp11%jm_get_1(this%f_basicItemData%f_IMAGE))
                this%f_itemInterface => j_inventoryUploadMediaUtil%jm_saveFiles_3(j_fileItem%jm_get_0(), this%f_imageFileName, this%f_mediaData)
            end if
            j_index = j_index + 1
        end do
  end subroutine

  recursive subroutine InventoryItemView_jm_setRequestHashMap_1(this, j_requestHashMap)
    class(InventoryItemView), target :: this
    class(HashMap), target, optional :: j_requestHashMap
        this%f_requestHashMap => j_requestHashMap
  end subroutine

  recursive function InventoryItemView_jm_getRequestHashMap_0(this) result(jresult)
    class(InventoryItemView), target :: this
    class(HashMap), pointer :: jresult
        jresult => this%f_requestHashMap
        return
  end function
end module InventoryItemView_m

