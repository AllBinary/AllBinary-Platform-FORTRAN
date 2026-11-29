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
! package org.allbinary.logic.java.proxy
module InterfaceCastProxy_m
  use JR_m
  use Class_m
  implicit none

  type, extends(InvocationHandler) :: InterfaceCastProxy
    class(JObject), pointer :: f_anyType => null()
  contains
    procedure :: jm_invoke_3 => InterfaceCastProxy_jm_invoke_3
  end type


contains

  function InterfaceCastProxy_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InterfaceCastProxy), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InterfaceCastProxy)
      jresult => object
    end select
  end function

  recursive function InterfaceCastProxy_jnew_1(j_anyType) result(this)
    class(JObject), target, optional :: j_anyType
    class(InterfaceCastProxy), pointer :: this
    allocate(this)
    this%jclass = 'InterfaceCastProxy'
    
        this%f_anyType => j_anyType
  end function

  recursive function InterfaceCastProxy_jm_newInstance_1(j_anyType) result(jresult)
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
        jtemp1 = JR_className(j_anyType)
        jtemp2 = JR_className(j_anyType)
        jresult => Proxy_jm_newProxyInstance_3(jtemp1%jm_getClassLoader_0(), jtemp2%jm_getInterfaces_0(), InterfaceCastProxy_jnew_1(j_anyType))
        return
  end function

  recursive function InterfaceCastProxy_jm_invoke_3(this, j_proxyObject, j_proxyMethod, j_proxyArgs) result(jresult)
    class(InterfaceCastProxy), target :: this
    class(JObject), target, optional :: j_proxyObject
    class(Method), target, optional :: j_proxyMethod
    type(JRef) :: j_proxyArgs(:)
    class(JObject), pointer :: jresult
    character(len=:), allocatable :: j_methodName
    class(Method), pointer :: j_realMethod
    character(len=:), allocatable :: jtemp3
        j_methodName = j_proxyMethod%jm_getName_0()
        jtemp3 = JR_className(this%f_anyType)
        j_realMethod => jtemp3%jm_getMethod_2(j_methodName, j_proxyMethod%jm_getParameterTypes_0())
        if ((.not. j_realMethod%jm_isAccessible_0())) then
            call j_realMethod%jm_setAccessible_1(.true.)
        end if
        jresult => j_proxyMethod%jm_invoke_2(this%f_anyType, j_proxyArgs)
        return
  end function
end module InterfaceCastProxy_m

