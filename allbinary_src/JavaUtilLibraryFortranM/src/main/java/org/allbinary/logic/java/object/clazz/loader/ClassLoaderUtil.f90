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
! package org.allbinary.logic.java.anyType.clazz.loader
module ClassLoaderUtil_m
  use JR_m
  use ClassLoader_m
  use Class_m
  implicit none

  type, extends(JObject) :: ClassLoaderUtil
  end type


contains

  function ClassLoaderUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ClassLoaderUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ClassLoaderUtil)
      jresult => object
    end select
  end function

  recursive function ClassLoaderUtil_jnew_0() result(this)
    class(ClassLoaderUtil), pointer :: this
    allocate(this)
    this%jclass = 'ClassLoaderUtil'
        continue
  end function

  recursive function ClassLoaderUtil_jm_getName_1(j_anyType) result(jresult)
    class(JObject), target, optional :: j_anyType
    character(len=:), allocatable :: jresult
    class(ClassLoader), pointer :: j_classLoader
    character(len=:), allocatable :: jtemp1
    character(len=:), allocatable :: jtemp2
        jtemp1 = JR_className(j_anyType)
        j_classLoader => jtemp1%jm_getClassLoader_0()
        if (associated(j_classLoader)) then
            jtemp2 = JR_className(j_classLoader)
            jresult = ('ClassLoader: ' // jtemp2)
            return
        end if
        error stop JR_toString(JR_newJObject('Exception'))
  end function
end module ClassLoaderUtil_m

