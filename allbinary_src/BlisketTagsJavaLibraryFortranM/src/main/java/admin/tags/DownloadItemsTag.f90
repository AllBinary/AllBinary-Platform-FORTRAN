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
! package admin.tags
module DownloadItemsTag_m
  use JR_m
  use DownloadItemsHelperFactory_m
  use DownloadItemsRequestHelperFactory_m
  use AbResponseHandler_m
  use GLOBALS2_m
  use TableTag_m
  use ParentInventoryTagHelper_m
  use AbTagData_m
  use String_m
  implicit none

  type, extends(TableTag) :: DownloadItemsTag
  contains
    procedure :: jm_doStartTag_0 => DownloadItemsTag_jm_doStartTag_0
  end type


contains

  function DownloadItemsTag_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DownloadItemsTag), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DownloadItemsTag)
      jresult => object
    end select
  end function

  recursive function DownloadItemsTag_jnew_0() result(this)
    class(DownloadItemsTag), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'DownloadItemsTag'
        call this%jm_setTagHelperFactory_1(DownloadItemsHelperFactory_jas_TagHelperFactoryInterface_jnew(DownloadItemsHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(DownloadItemsRequestHelperFactory_jas_TagHelperFactory_5e049abb(DownloadItemsRequestHelperFactory_jnew_0()))
  end function

  recursive function DownloadItemsTag_jm_doStartTag_0(this) result(jresult)
    class(DownloadItemsTag), target :: this
    integer(4) :: jresult
    class(Tag), pointer :: j_parentTag
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(ParentInventoryTagHelper), pointer :: jtemp5
    class(HashMap), pointer :: jtemp6
    logical :: jsc_N68411
    logical :: jsc_N68415
    logical :: jsc_N68419
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (this%jm_isEnabled_0()) then
                if (associated(this%jm_getCommand_0())) then
                    jtemp1 = this%jm_getCommand_0()
                    jsc_N68419 = (JR_compareTo(jtemp1, GLOBALS2_jstatic_BACKUP()) /= 0)
                    if (jsc_N68419) then
                        jtemp2 = this%jm_getCommand_0()
                        jsc_N68419 = (JR_compareTo(jtemp2, GLOBALS2_jstatic_RESTORE()) /= 0)
                    end if
                    jsc_N68415 = jsc_N68419
                    if (jsc_N68415) then
                        jtemp3 = this%jm_getCommand_0()
                        jsc_N68415 = (JR_compareTo(jtemp3, this%f_commonStrings%f_CREATE) /= 0)
                    end if
                    jsc_N68411 = jsc_N68415
                    if (jsc_N68411) then
                        jtemp4 = this%jm_getCommand_0()
                        jsc_N68411 = (JR_compareTo(jtemp4, this%f_commonStrings%f_DROP) /= 0)
                    end if
                    if (jsc_N68411) then
                        j_parentTag => this%jm_getParent_0()
                        jtemp5 => ParentInventoryTagHelper_jm_getInstance_0()
                        call jtemp5%jm_isValid_2(this, j_parentTag)
                        jtemp6 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp6%jm_put_2(AbTagData_jstatic_PARENT(), j_parentTag)
                    end if
                    jresult = this%TableTag%jm_doStartTag_0()
                    return
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module DownloadItemsTag_m

function DownloadItemsTag_jnew_0_jext() result(this)
  use DownloadItemsTag_m, only: JObject, DownloadItemsTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => DownloadItemsTag_jnew_0()
end function

