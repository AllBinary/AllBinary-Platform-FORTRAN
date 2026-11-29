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
module DeleteFileValidationView_m
  use JR_m
  use HashMap_m
  use InventoryEntityFactory_m
  use RequestParams_m
  use ValidationComponentInterface_m
  use StringMaker_m
  use StringUtil_m
  use StringValidationUtil_m
  use TransformInfoInterface_m
  use Document_m
  use Node_m
  use Boolean_m
  use InventoryItemView_m
  use InventoryEntity_m
  implicit none

  type, extends(InventoryItemView) :: DeleteFileValidationView
    character(len=:), allocatable :: f_id
  contains
    procedure :: jm_getFormData_0 => DeleteFileValidationView_jm_getFormData_0
    procedure :: jm_isValid_0 => DeleteFileValidationView_jm_isValid_0
    procedure :: jm_toValidationInfoDoc_0 => DeleteFileValidationView_jm_toValidationInfoDoc_0
    procedure :: jm_toValidationInfoNode_1 => DeleteFileValidationView_jm_toValidationInfoNode_1
    procedure :: jm_validationInfo_0 => DeleteFileValidationView_jm_validationInfo_0
    procedure :: jm_getTransformInfoInterface_0 => DeleteFileValidationView_jm_getTransformInfoInterface_0
  end type

  ! DeleteFileValidationView used as a ValidationComponentInterface
  type, extends(ValidationComponentInterface) :: DeleteFileValidationView_jas_ValidationComponentInterface
    class(DeleteFileValidationView), pointer :: jtarget => null()
  end type


contains

  function DeleteFileValidationView_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DeleteFileValidationView), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DeleteFileValidationView)
      jresult => object
    class is (DeleteFileValidationView_jas_ValidationComponentInterface)
      jresult => object%jtarget
    end select
  end function

  function DeleteFileValidationView_jas_ValidationComponentInterface_jnew(object) result(jresult)
    class(DeleteFileValidationView), target :: object
    class(DeleteFileValidationView_jas_ValidationComponentInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'DeleteFileValidationView'
    jresult%jtarget => object
  end function

  recursive function DeleteFileValidationView_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(DeleteFileValidationView), pointer :: this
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
    this%jclass = 'DeleteFileValidationView'
    this%f_id = ''
    
        jtemp1 => StringUtil_jm_getInstance_0()
        continue ! super()
        call this%jm_getFormData_0()
  end function

  recursive subroutine DeleteFileValidationView_jm_getFormData_0(this)
    class(DeleteFileValidationView), target :: this
    class(HashMap), pointer :: j_hashMap
    class(RequestParams), pointer :: jtemp2
        jtemp2 => RequestParams_jnew_1(this%f_request)
        j_hashMap => jtemp2%jm_toHashMap_0()
        if ((.not. associated(j_hashMap))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        this%f_id = JR_toString(j_hashMap%jm_get_1(this%f_basicItemData%f_ID_u2))
  end subroutine

  recursive function DeleteFileValidationView_jm_isValid_0(this) result(jresult)
    class(DeleteFileValidationView), target :: this
    logical :: jresult
    class(StringValidationUtil), pointer :: jtemp3
    class(InventoryEntity), pointer :: jtemp4
    class(InventoryEntityFactory), pointer :: jtemp5
    logical :: jsc_N71070
        continue ! try
            jsc_N71070 = .false.
            if (.not. jsc_N71070) then
                jtemp3 => StringValidationUtil_jm_getInstance_0()
                jsc_N71070 = (.not. jtemp3%jm_isNumber_1(this%f_id))
            end if
            if (jsc_N71070) then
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
            jresult = .true.
            return
  end function

  recursive function DeleteFileValidationView_jm_toValidationInfoDoc_0(this) result(jresult)
    class(DeleteFileValidationView), target :: this
    class(Document), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DeleteFileValidationView_jm_toValidationInfoNode_1(this, j_document) result(jresult)
    class(DeleteFileValidationView), target :: this
    class(Document), target, optional :: j_document
    class(Node), pointer :: jresult
        jresult => null()
        return
  end function

  recursive function DeleteFileValidationView_jm_validationInfo_0(this) result(jresult)
    class(DeleteFileValidationView), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(StringValidationUtil), pointer :: jtemp6
    class(InventoryEntity), pointer :: jtemp7
    class(InventoryEntityFactory), pointer :: jtemp8
    logical :: jsc_N71522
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
            jsc_N71522 = .false.
            if (.not. jsc_N71522) then
                jtemp6 => StringValidationUtil_jm_getInstance_0()
                jsc_N71522 = (.not. jtemp6%jm_isNumber_1(this%f_id))
            end if
            if (jsc_N71522) then
                jdiscardRef => j_stringBuffer%jm_append_1('Id is not valid.<br />')
            end if
            jtemp8 => InventoryEntityFactory_jm_getInstance_0()
            jtemp7 => jtemp8%jm_getInventoryEntityInstance_0()
            if ((.not. associated(jtemp7%jm_getItem_1(this%f_id)))) then
                jdiscardRef => j_stringBuffer%jm_append_1('Item does not exist.<br />')
            end if
            jresult = j_stringBuffer%jm_toString_0()
            return
  end function

  recursive function DeleteFileValidationView_jm_getTransformInfoInterface_0(this) result(jresult)
    class(DeleteFileValidationView), target :: this
    class(TransformInfoInterface), pointer :: jresult
        jresult => this%InventoryItemView%jm_getTransformInfoInterface_0()
        return
  end function
end module DeleteFileValidationView_m

