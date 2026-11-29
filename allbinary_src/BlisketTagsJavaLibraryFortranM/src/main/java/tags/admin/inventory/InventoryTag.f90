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
! package tags.admin.inventory
module InventoryTag_m
  use JR_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: InventoryTag
  contains
    procedure :: jm_doStartTag_0 => InventoryTag_jm_doStartTag_0
  end type


contains

  function InventoryTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryTag)
      jresult => object
    end select
  end function

  recursive function InventoryTag_jnew_0() result(this)
    class(InventoryTag), pointer :: this
    allocate(this)
    this%jclass = 'InventoryTag'
        continue
  end function

  recursive function InventoryTag_jm_doStartTag_0(this) result(jresult)
    class(InventoryTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (associated(this%jm_getCommand_0())) then
                jtemp1 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp1, GLOBALS2_jstatic_VIEW()) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, this%f_commonStrings%f_INSERT) == 0)) then
                    call this%jm_setName_1('Add Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.AddFileValidationView')
                else
                    jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, this%f_commonStrings%f_DELETE) == 0)) then
                    call this%jm_setName_1('Delete Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.DeleteFileValidationView')
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, GLOBALS2_jstatic_EDIT()) == 0)) then
                    call this%jm_setName_1('Edit Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.EditValidationView')
                else
                    jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, GLOBALS2_jstatic_NEW()) == 0)) then
                    call this%jm_setName_1('New Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.NewValidationView')
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, this%f_commonStrings%f_UPDATE) == 0)) then
                    call this%jm_setName_1('Update Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.UpdateFileValidationView')
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
                end if
                end if
                end if
                jresult = this%StoreValidationTransformTag%jm_doStartTag_0()
                return
            end if
            error stop JR_toString(JR_newJObject('Exception'))
  end function
end module InventoryTag_m

function InventoryTag_jnew_0_jext() result(this)
  use InventoryTag_m, only: JObject, InventoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InventoryTag_jnew_0()
end function

