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
! package org.allbinary.business.user
module NewUserFactory_m
  use JR_m
  use HashMap_m
  use User_m
  use UserRoleData_m
  use RequestParams_m
  use TransformInfoHttpInterface_m
  use TransformInfoInterface_m
  use UserInterface_m
  use CreateUserFactory_m
  implicit none

  type, extends(JObject) :: NewUserFactory
  end type


contains

  function NewUserFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NewUserFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NewUserFactory)
      jresult => object
    end select
  end function

  recursive function NewUserFactory_jnew_0() result(this)
    class(NewUserFactory), pointer :: this
    allocate(this)
    this%jclass = 'NewUserFactory'
        continue
  end function

  recursive function NewUserFactory_jm_getInstance_0() result(jresult)
    class(UserInterface), pointer :: jresult
        jresult => User_jnew_0()
        return
  end function

  recursive function NewUserFactory_jm_getInstance_1(j_transformInfoInterface) result(jresult)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(UserInterface), pointer :: jresult
    class(TransformInfoHttpInterface), pointer :: j_httpTransformInfoInterface
    class(HttpServletRequest), pointer :: j_httpServletRequest
    class(HashMap), pointer :: j_hashMap
    character(len=:), allocatable :: j_role
    class(PageContext), pointer :: jtemp1
    class(RequestParams), pointer :: jtemp2
    class(HashMap), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_httpTransformInfoInterface => TransformInfoHttpInterface_jcast(j_transformInfoInterface)
        jtemp1 => j_httpTransformInfoInterface%jm_getPageContext_0()
        j_httpServletRequest => HttpServletRequest_jcast(jtemp1%jm_getRequest_0())
        jtemp2 => RequestParams_jnew_1(j_httpServletRequest)
        j_hashMap => jtemp2%jm_toHashMap_0()
        associate (jstatic_N71102 => UserRoleData_jstatic_NAME())
        jtemp3 => j_httpTransformInfoInterface%jm_getPropertiesHashMap_0()
        j_role = JR_toString(jtemp3%jm_get_1(JR_toString(jstatic_N71102)))
        end associate
        associate (jstatic_N71173 => UserRoleData_jstatic_NAME())
        jdiscardRef => j_hashMap%jm_put_2(JR_toString(jstatic_N71173), j_role)
        end associate
        jresult => CreateUserFactory_jm_getInstance_1(j_hashMap)
        return
  end function

  recursive function NewUserFactory_jm_getInstance_2(j_httpServletRequest, j_propertiesHashMap) result(jresult)
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    class(HashMap), target, optional :: j_propertiesHashMap
    class(UserInterface), pointer :: jresult
    class(HashMap), pointer :: j_requestHashMap
    character(len=:), allocatable :: j_roleString
    class(RequestParams), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (present(j_propertiesHashMap)) then
            jtemp4 => RequestParams_jnew_1(j_httpServletRequest)
            j_requestHashMap => jtemp4%jm_toHashMap_0()
            associate (jstatic_N71451 => UserRoleData_jstatic_NAME())
            j_roleString = JR_toString(j_propertiesHashMap%jm_get_1(JR_toString(jstatic_N71451)))
            end associate
            associate (jstatic_N71522 => UserRoleData_jstatic_NAME())
            jdiscardRef => j_requestHashMap%jm_put_2(JR_toString(jstatic_N71522), j_roleString)
            end associate
            jresult => CreateUserFactory_jm_getInstance_1(j_requestHashMap)
            return
        else
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function
end module NewUserFactory_m

