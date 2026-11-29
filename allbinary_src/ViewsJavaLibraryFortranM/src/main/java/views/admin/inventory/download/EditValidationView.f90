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
module EditValidationView_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  use DownloadItemData_m
  use DownloadableItem_m
  use MoneyException_m
  use InventoryEntityFactory_m
  use DownloadItemsEntity_m
  use DownloadItemsEntityFactory_m
  use RequestParams_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Integer_m
  use Boolean_m
  use DownloadableInventoryItemView_m
  use InventoryEntity_m
  implicit none

  type, extends(DownloadableInventoryItemView) :: EditValidationView
    character(len=:), allocatable :: f_downloadItemId
  contains
    procedure :: jm_getFormData_0 => EditValidationView_jm_getFormData_0
    procedure :: jm_isValid_0 => EditValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => EditValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => EditValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => EditValidationView_jm_validationInfo_0
    procedure :: jm_getTransformInfoInterface_0 => EditValidationView_jm_getTransformInfoInterface_0
  end type

  ! EditValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: EditValidationView_jas_ValidationComponentInterface
    class(EditValidationView), pointer :: jtarget => null()
  end type


contains

  function EditValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(EditValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (EditValidationView)
      jresult => object
    class is (EditValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function EditValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(EditValidationView), target :: object
    class(EditValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'EditValidationView'
    jresult%jtarget => object
  end function

  recursive function EditValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(EditValidationView), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'EditValidationView'
    this%f_downloadItemId = ''
    
        jtemp1 => StringUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_getFormData_0()
  end function

  recursive subroutine EditValidationView_jm_getFormData_0(this)
    class(EditValidationView), target :: this
    class(HashMap), pointer :: j_hashMap
    class(RequestParams), pointer :: jtemp2
        jtemp2 => RequestParams_jnew_1(this%f_request)
        j_hashMap => jtemp2%jm_toHashMap_0()
        if ((.not. associated(j_hashMap))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        this%f_id = JR_toString(j_hashMap%jm_get_1(this%f_basicItemData%f_ID))
        this%f_downloadItemId = JR_toString(j_hashMap%jm_get_1(DownloadItemData_jstatic_ID()))
  end subroutine

  recursive function EditValidationView_jm_isValid_0(this) result(jresult)
    class(EditValidationView), target :: this
    logical :: jresult
    integer(4) :: j_downloadable
    class(DownloadItemsEntity), pointer :: j_downloadItemsEntity
    class(BasicArrayList), pointer :: j_vector
    class(StringValidationUtil), pointer :: jtemp3
    class(InventoryEntity), pointer :: jtemp4
    class(InventoryEntityFactory), pointer :: jtemp5
    class(DownloadItemsEntityFactory), pointer :: jtemp6
    logical :: jsc_N74414
        jsc_N74414 = (.not. associated(this%f_id))
        if (.not. jsc_N74414) then
            jtemp3 => StringValidationUtil_jm_getInstance_0()
            jsc_N74414 = (.not. jtemp3%jm_isNumber_1(this%f_id))
        end if
        if (jsc_N74414) then
            jresult = .false.
            return
        end if
        jtemp5 => InventoryEntityFactory_jm_getInstance_0()
        jtemp4 => jtemp5%jm_getInventoryEntityInstance_0()
        this%f_itemInterface => jtemp4%jm_getItem_1(this%f_id)
        if ((.not. associated(this%f_itemInterface))) then
            jresult = .false.
            return
        end if
        j_downloadable = Integer_jm_parseInt_1(this%f_itemInterface%jm_getDownloads_0())
        if ((j_downloadable /= 0)) then
            jtemp6 => DownloadItemsEntityFactory_jm_getInstance_0()
            j_downloadItemsEntity => jtemp6%jm_getDownloadItemsEntityInstance_0()
            j_vector => j_downloadItemsEntity%jm_getForItem_2(this%f_id, this%f_downloadItemId)
            if ((j_vector%jm_size_0() /= 1)) then
                jresult = .false.
                return
            end if
            this%f_downloadableItem => DownloadableItem_jcast(j_vector%jm_get_1(0))
        else
            jresult = .false.
            return
        end if
        jresult = .true.
        return
  end function

  recursive function EditValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(EditValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(EditValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function EditValidationView_jm_validationInfo_0(this) result(jresult)
    class(EditValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    integer(4) :: j_downloadable
    class(StringValidationUtil), pointer :: jtemp7
    class(InventoryEntity), pointer :: jtemp8
    class(InventoryEntityFactory), pointer :: jtemp9
    logical :: jsc_N75169
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jsc_N75169 = (.not. associated(this%f_id))
        if (.not. jsc_N75169) then
            jtemp7 => StringValidationUtil_jm_getInstance_0()
            jsc_N75169 = (.not. jtemp7%jm_isNumber_1(this%f_id))
        end if
        if (jsc_N75169) then
            jdiscardRef => j_stringBuffer%jm_append_1('Id is not valid.<br />')
        end if
        jtemp9 => InventoryEntityFactory_jm_getInstance_0()
        jtemp8 => jtemp9%jm_getInventoryEntityInstance_0()
        if ((.not. associated(jtemp8%jm_getItem_1(this%f_id)))) then
            jdiscardRef => j_stringBuffer%jm_append_1('Item does not exist.<br />')
        end if
        j_downloadable = Integer_jm_parseInt_1(this%f_itemInterface%jm_getDownloads_0())
        if ((j_downloadable /= 0)) then
            if ((.not. associated(this%f_downloadableItem))) then
                jdiscardRef => j_stringBuffer%jm_append_1('DownloadableItem does not exist for item.<br />')
            end if
        else
            jdiscardRef => j_stringBuffer%jm_append_1('Item should not have DownloadableItem.<br />')
        end if
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function EditValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(EditValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%DownloadableInventoryItemView%jm_getTransformInfoInterface_0()
        return
  end function
end module EditValidationView_m

