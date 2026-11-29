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
module DownloadItemTag_m
  use JR_m
  use AbResponseHandler_m
  use LicensingException_m
  use StoreValidationTransformTag_m
  use GLOBALS2_m
  use String_m
  implicit none

  type, extends(StoreValidationTransformTag) :: DownloadItemTag
  contains
    procedure :: jm_doStartTag_0 => DownloadItemTag_jm_doStartTag_0
  end type


contains

  function DownloadItemTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemTag)
      jresult => object
    end select
  end function

  recursive function DownloadItemTag_jnew_0() result(this)
    class(DownloadItemTag), pointer :: this
    allocate(this)
    this%jclass = 'DownloadItemTag'
        continue
  end function

  recursive function DownloadItemTag_jm_doStartTag_0(this) result(jresult)
    class(DownloadItemTag), target :: this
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
                    call this%jm_setObjectFile_1('views.admin.inventory.download.AddFileValidationView')
                else
                    jtemp3 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp3, this%f_commonStrings%f_DELETE) == 0)) then
                    call this%jm_setName_1('Delete Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.download.DeleteFileValidationView')
                else
                    jtemp4 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp4, GLOBALS2_jstatic_EDIT()) == 0)) then
                    call this%jm_setName_1('Edit Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.download.EditValidationView')
                else
                    jtemp5 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp5, GLOBALS2_jstatic_NEW()) == 0)) then
                    call this%jm_setName_1('New Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.download.NewValidationView')
                else
                    jtemp6 = this%jm_getCommand_0()
                if ((JR_compareTo(jtemp6, this%f_commonStrings%f_UPDATE) == 0)) then
                    call this%jm_setName_1('Update Inventory Item Validation View')
                    call this%jm_setObjectFile_1('views.admin.inventory.download.UpdateFileValidationView')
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
end module DownloadItemTag_m

function DownloadItemTag_jnew_0_jext() result(this)
  use DownloadItemTag_m, only: JObject, DownloadItemTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DownloadItemTag_jnew_0()
end function

