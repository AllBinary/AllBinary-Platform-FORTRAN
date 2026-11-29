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
! package tags.admin.storefront
module StoreFrontTag_m
  use JR_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: StoreFrontTag
  contains
    procedure :: jm_doStartTag_0 => StoreFrontTag_jm_doStartTag_0
  end type


contains

  function StoreFrontTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontTag)
      jresult => object
    end select
  end function

  recursive function StoreFrontTag_jnew_0() result(this)
    class(StoreFrontTag), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontTag'
        continue
  end function

  recursive function StoreFrontTag_jm_doStartTag_0(this) result(jresult)
    class(StoreFrontTag), target :: this
    integer(4) :: jresult
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    character(len=:), allocatable :: jtemp5
    character(len=:), allocatable :: jtemp6
    character(len=:), allocatable :: jtemp7
    character(len=:), allocatable :: jtemp8
    character(len=:), allocatable :: jtemp9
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
                if ((JR_compareTo(jtemp1, this%f_commonStrings%f_INSERT) == 0)) then
                    call this%jm_setName_1('Add Validation StoreFront View')
                    call this%jm_setObjectFile_1('views.admin.storefront.AddValidationStoreFrontView')
                else
                    jtemp2 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp2, GLOBALS2_jstatic_VIEW()) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, GLOBALS2_jstatic_EDIT()) == 0)) then
                    call this%jm_setName_1('Edit Validation StoreFront View')
                    call this%jm_setObjectFile_1('views.admin.storefront.EditValidationStoreFrontView')
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, this%f_commonStrings%f_UPDATE) == 0)) then
                    call this%jm_setName_1('Update Validation StoreFront View')
                    call this%jm_setObjectFile_1('views.admin.storefront.UpdateValidationStoreFrontView')
                else
                    jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, this%f_commonStrings%f_DELETE) == 0)) then
                    call this%jm_setName_1('Delete Validation StoreFront View')
                    call this%jm_setObjectFile_1('views.admin.storefront.DeleteValidationStoreFrontView')
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, GLOBALS2_jstatic_BACKUP()) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp7 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp7, GLOBALS2_jstatic_RESTORE()) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp8 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp8, this%f_commonStrings%f_DROP) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    jtemp9 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp9, this%f_commonStrings%f_CREATE) == 0)) then
                    error stop JR_toString(JR_newJObject('Exception'))
                else
                    error stop JR_toString(JR_newJObject('Exception'))
                end if
                end if
                end if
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
end module StoreFrontTag_m

function StoreFrontTag_jnew_0_jext() result(this)
  use StoreFrontTag_m, only: JObject, StoreFrontTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StoreFrontTag_jnew_0()
end function

