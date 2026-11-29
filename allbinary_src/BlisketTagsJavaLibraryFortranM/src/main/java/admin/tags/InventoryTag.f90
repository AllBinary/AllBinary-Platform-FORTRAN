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
module InventoryTag_m
  use JR_m
  use InventoryHelperFactory_m
  use InventoryRequestHelperFactory_m
  use StoreFrontData_m
  use AbResponseHandler_m
  use GLOBALS2_m
  use TableTag_m
  use ParentInventoryTagHelper_m
  use AbTagData_m
  use String_m
  implicit none

  type, extends(TableTag) :: InventoryTag
    character(len=:), allocatable :: f_storeName
  contains
    procedure :: jm_setStoreName_1 => InventoryTag_jm_setStoreName_1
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
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'InventoryTag'
    this%f_storeName = ''
    
        continue ! super()
        call this%jm_setTagHelperFactory_1(InventoryHelperFactory_jas_TagHelperFactoryInterface_jnew(InventoryHelperFactory_jnew_0()))
        call this%jm_setTagRequestHelperFactory_1(InventoryRequestHelperFactory_jas_TagHelperFactoryInte_8f4638f7(InventoryRequestHelperFactory_jnew_0()))
  end function

  recursive subroutine InventoryTag_jm_setStoreName_1(this, j_value)
    class(InventoryTag), target :: this
    character(len=*), intent(in) :: j_value
        this%f_storeName = j_value
  end subroutine

  recursive function InventoryTag_jm_doStartTag_0(this) result(jresult)
    class(InventoryTag), target :: this
    integer(4) :: jresult
    class(Tag), pointer :: j_parentTag
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
    character(len=:), allocatable :: jtemp3
    character(len=:), allocatable :: jtemp4
    class(ParentInventoryTagHelper), pointer :: jtemp5
    class(HashMap), pointer :: jtemp6
    class(HashMap), pointer :: jtemp7
    class(StoreFrontData), pointer :: jtemp8
    logical :: jsc_N68758
    logical :: jsc_N68762
    logical :: jsc_N68766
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
                    jsc_N68766 = (JR_compareTo(jtemp1, GLOBALS2_jstatic_BACKUP()) /= 0)
                    if (jsc_N68766) then
                        jtemp2 = this%jm_getCommand_0()
                        jsc_N68766 = (JR_compareTo(jtemp2, GLOBALS2_jstatic_RESTORE()) /= 0)
                    end if
                    jsc_N68762 = jsc_N68766
                    if (jsc_N68762) then
                        jtemp3 = this%jm_getCommand_0()
                        jsc_N68762 = (JR_compareTo(jtemp3, this%f_commonStrings%f_CREATE) /= 0)
                    end if
                    jsc_N68758 = jsc_N68762
                    if (jsc_N68758) then
                        jtemp4 = this%jm_getCommand_0()
                        jsc_N68758 = (JR_compareTo(jtemp4, this%f_commonStrings%f_DROP) /= 0)
                    end if
                    if (jsc_N68758) then
                        j_parentTag => this%jm_getParent_0()
                        jtemp5 => ParentInventoryTagHelper_jm_getInstance_0()
                        call jtemp5%jm_isValid_2(this, j_parentTag)
                        jtemp6 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp6%jm_put_2(AbTagData_jstatic_PARENT(), j_parentTag)
                        jtemp8 => StoreFrontData_jm_getInstance_0()
                        jtemp7 => this%jm_getPropertiesHashMap_0()
                        jdiscardRef => jtemp7%jm_put_2(jtemp8%f_NAME, this%f_storeName)
                    end if
                    jresult = this%TableTag%jm_doStartTag_0()
                    return
                end if
            end if
            jresult = TableTag_jstatic_SKIP_BODY()
            return
  end function
end module InventoryTag_m

function InventoryTag_jnew_0_jext() result(this)
  use InventoryTag_m, only: JObject, InventoryTag_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InventoryTag_jnew_0()
end function

