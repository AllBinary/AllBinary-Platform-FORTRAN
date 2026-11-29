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
! package admin.taghelpers
module InventoryItemViewParentTagHelper_m
  use JR_m
  use RequestMapInterface_m
  use StringMaker_m
  use TransformInterface_m
  use ValidationViewHelper_m
  use HelperTag_m
  use InventoryItemView_m
  use DownloadableInventoryItemView_m
  use Class_m
  implicit none

  type, extends(JObject) :: InventoryItemViewParentTagHelper
  contains
    procedure :: jm_getInventoryItemView_1 => InventoryItemViewParentTagHelper_jm_getInventoryItemView_1
    procedure :: jm_getDownloadableInventoryItemView_1 => InventoryItemViewParentTagHelper_jm_getDownloadableInv_516a2715
    procedure :: jm_getRequestMapInterface_1 => InventoryItemViewParentTagHelper_jm_getRequestMapInterface_1
    procedure :: jm_checkForValidationViewHelper_1 => InventoryItemViewParentTagHelper_jm_checkForValidation_2c550646
  end type

  class(InventoryItemViewParentTagHelper), pointer, save :: InventoryItemViewParentTagHelper_jcell_instance => null()
  logical, save :: InventoryItemViewParentTagHelper_jset_instance = .false.

contains

  function InventoryItemViewParentTagHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryItemViewParentTagHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryItemViewParentTagHelper)
      jresult => object
    end select
  end function

  function InventoryItemViewParentTagHelper_jstatic_instance() result(jresult)
    class(InventoryItemViewParentTagHelper), pointer :: jresult
    if (.not. InventoryItemViewParentTagHelper_jset_instance) then
      InventoryItemViewParentTagHelper_jset_instance = .true.
      InventoryItemViewParentTagHelper_jcell_instance => InventoryItemViewParentTagHelper_jnew_0()
    end if
    jresult => InventoryItemViewParentTagHelper_jcell_instance
  end function

  subroutine InventoryItemViewParentTagHelper_jsetstatic_instance(jvalue)
    class(InventoryItemViewParentTagHelper), target, optional :: jvalue
    InventoryItemViewParentTagHelper_jset_instance = .true.
    if (present(jvalue)) then
      InventoryItemViewParentTagHelper_jcell_instance => jvalue
    else
      InventoryItemViewParentTagHelper_jcell_instance => null()
    end if
  end subroutine

  function InventoryItemViewParentTagHelper_jnew_0() result(this)
    class(InventoryItemViewParentTagHelper), pointer :: this
    allocate(this)
    this%jclass = 'InventoryItemViewParentTagHelper'
  end function

  recursive function InventoryItemViewParentTagHelper_jm_getInstance_0() result(jresult)
    class(InventoryItemViewParentTagHelper), pointer :: jresult
        jresult => InventoryItemViewParentTagHelper_jstatic_instance()
        return
  end function

  recursive function InventoryItemViewParentTagHelper_jm_getInventoryItemView_1(this, j_inventoryTag) result(jresult)
    class(InventoryItemViewParentTagHelper), target :: this
    class(HelperTag), target, optional :: j_inventoryTag
    class(InventoryItemView), pointer :: jresult
    class(ValidationViewHelper), pointer :: j_validationViewHelper
    class(TransformInterface), pointer :: j_viewObject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp1
    class(JObject), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_inventoryTag)) then
            call this%jm_checkForValidationViewHelper_1(j_inventoryTag%jm_getHelper_0())
            j_validationViewHelper => ValidationViewHelper_jcast(j_inventoryTag%jm_getHelper_0())
            j_viewObject => j_validationViewHelper%jm_getViewObject_0()
            if ((j_viewObject%jm_getTypeId_0() /= InventoryItemView_jstatic_TYPE_ID())) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Must have ')
                jdiscardRef => j_stringBuffer%jm_append_1('InventoryItemView and not: ')
                jtemp2 => j_inventoryTag%jm_getHelper_0()
                jtemp1 = JR_className(jtemp2)
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp1)
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult => InventoryItemView_jcast(j_viewObject)
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function InventoryItemViewParentTagHelper_jm_getDownloadableInv_516a2715(this, j_inventoryTag) result(jresult)
    class(InventoryItemViewParentTagHelper), target :: this
    class(HelperTag), target, optional :: j_inventoryTag
    class(DownloadableInventoryItemView), pointer :: jresult
    class(ValidationViewHelper), pointer :: j_validationViewHelper
    class(TransformInterface), pointer :: j_viewObject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp3
    class(JObject), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_inventoryTag)) then
            call this%jm_checkForValidationViewHelper_1(j_inventoryTag%jm_getHelper_0())
            j_validationViewHelper => ValidationViewHelper_jcast(j_inventoryTag%jm_getHelper_0())
            j_viewObject => j_validationViewHelper%jm_getViewObject_0()
            if ((j_viewObject%jm_getTypeId_0() /= DownloadableInventoryItemView_jstatic_TYPE_ID())) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Must have ')
                jdiscardRef => j_stringBuffer%jm_append_1('DownloadableInventoryItemView and not: ')
                jtemp4 => j_inventoryTag%jm_getHelper_0()
                jtemp3 = JR_className(jtemp4)
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp3)
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult => DownloadableInventoryItemView_jcast(j_viewObject)
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function InventoryItemViewParentTagHelper_jm_getRequestMapInterface_1(this, j_inventoryTag) result(jresult)
    class(InventoryItemViewParentTagHelper), target :: this
    class(HelperTag), target, optional :: j_inventoryTag
    class(RequestMapInterface), pointer :: jresult
    class(ValidationViewHelper), pointer :: j_validationViewHelper
    class(TransformInterface), pointer :: j_viewObject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp5
    class(JObject), pointer :: jtemp6
    logical :: jsc_N70710
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_inventoryTag)) then
            call this%jm_checkForValidationViewHelper_1(j_inventoryTag%jm_getHelper_0())
            j_validationViewHelper => ValidationViewHelper_jcast(j_inventoryTag%jm_getHelper_0())
            j_viewObject => j_validationViewHelper%jm_getViewObject_0()
            jsc_N70710 = (j_viewObject%jm_getTypeId_0() /= InventoryItemView_jstatic_TYPE_ID())
            if (jsc_N70710) then
                jsc_N70710 = (j_viewObject%jm_getTypeId_0() /= DownloadableInventoryItemView_jstatic_TYPE_ID())
            end if
            if (jsc_N70710) then
                j_stringBuffer => StringMaker_jnew_0()
                jdiscardRef => j_stringBuffer%jm_append_1('Must have ')
                jdiscardRef => j_stringBuffer%jm_append_1('specific TYPE_ID and not: ')
                jtemp6 => j_inventoryTag%jm_getHelper_0()
                jtemp5 = JR_className(jtemp6)
                jdiscardRef => j_stringBuffer%jm_append_1(jtemp5)
                error stop JR_toString(JR_newJObject('Exception'))
            end if
            jresult => RequestMapInterface_jcast(j_viewObject)
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive subroutine InventoryItemViewParentTagHelper_jm_checkForValidation_2c550646(this, j_helperObject)
    class(InventoryItemViewParentTagHelper), target :: this
    class(JObject), target, optional :: j_helperObject
    class(StringMaker), pointer :: j_stringBuffer
    character(len=:), allocatable :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if ((.not. ((JR_className(j_helperObject) == 'ValidationViewHelper')))) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Must have ')
            jdiscardRef => j_stringBuffer%jm_append_1('ValidationViewHelper')
            jdiscardRef => j_stringBuffer%jm_append_1('and not: ')
            jtemp7 = JR_className(j_helperObject)
            jdiscardRef => j_stringBuffer%jm_append_1(jtemp7)
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end subroutine
end module InventoryItemViewParentTagHelper_m

