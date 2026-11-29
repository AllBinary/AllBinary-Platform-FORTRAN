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
! package org.allbinary.business.context.modules.storefronts
module BasicStoreFrontsEntity_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use InitSql_m
  use UserDbInitInfo_m
  use StdUtil_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicStoreFront_m
  use BasicStoreFrontInterface_m
  implicit none

  type, extends(InitSql) :: BasicStoreFrontsEntity
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getStoreFrontInterface_1 => BasicStoreFrontsEntity_jm_getStoreFrontInterface_1
  end type


contains

  function BasicStoreFrontsEntity_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicStoreFrontsEntity), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicStoreFrontsEntity)
      jresult => object
    end select
  end function

  recursive function BasicStoreFrontsEntity_jnew_0() result(this)
    class(BasicStoreFrontsEntity), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicStoreFrontsEntity'
    this%f_tableName = ''
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_tableName = 'storefronts'
        continue ! super()
        call this%jm_setTable_1(this%f_tableName)
  end function

  recursive function BasicStoreFrontsEntity_jm_getStoreFrontInterface_1(this, j_name) result(jresult)
    class(BasicStoreFrontsEntity), target :: this
    character(len=*), intent(in) :: j_name
    class(BasicStoreFrontInterface), pointer :: jresult
    class(HashMap), pointer :: j_keysAndValues
    class(HashMap), pointer :: j_storeHashMap
    class(StdUtil), pointer :: jtemp1
    class(StoreFrontData), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp1 => StdUtil_jm_getInstance_0()
        j_keysAndValues => jtemp1%jm_createHashMap_0()
        jtemp2 => StoreFrontData_jm_getInstance_0()
        jdiscardRef => j_keysAndValues%jm_put_2(jtemp2%f_NAME, j_name)
        j_storeHashMap => this%InitSql%jm_getRow_1(j_keysAndValues)
        if ((.not. associated(j_storeHashMap))) then
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        associate (jstatic_N72822 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N72822%jm_contains_1(jtemp3%f_FACTORYERROR)) then
            call this%f_logUtil%jm_putF_3(('StoreFront: ' // j_storeHashMap%jm_toString_0()), this, 'getStore()')
        end if
        end associate
        jresult => BasicStoreFrontInterface_jcast(BasicStoreFront_jnew_1(j_storeHashMap))
        return
  end function
end module BasicStoreFrontsEntity_m

function BasicStoreFrontsEntity_jnew_0_jext() result(this)
  use BasicStoreFrontsEntity_m, only: JObject, BasicStoreFrontsEntity_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => BasicStoreFrontsEntity_jnew_0()
end function

