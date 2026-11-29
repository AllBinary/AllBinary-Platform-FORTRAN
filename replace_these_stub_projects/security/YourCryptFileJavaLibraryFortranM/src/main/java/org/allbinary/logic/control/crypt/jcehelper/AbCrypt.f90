! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.logic.control.crypt.jcehelper
module AbCrypt_m
  use JR_m
  implicit none

  type, extends(JObject) :: AbCrypt
  contains
    procedure :: jm_encrypt_1 => AbCrypt_jm_encrypt_1
    procedure :: jm_decrypt_1 => AbCrypt_jm_decrypt_1
    procedure :: jm_mutilate_1 => AbCrypt_jm_mutilate_1
  end type


contains

  function AbCrypt_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbCrypt), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbCrypt)
      jresult => object
    end select
  end function

  recursive function AbCrypt_jnew_2(j_algorithm, j_key) result(this)
    character(len=*), intent(in) :: j_algorithm
    character(len=*), intent(in) :: j_key
    class(AbCrypt), pointer :: this
    allocate(this)
    this%jclass = 'AbCrypt'
        continue
  end function

  recursive function AbCrypt_jm_encrypt_1(this, j_array) result(jresult)
    class(AbCrypt), target :: this
    integer(4) :: j_array(:)
    integer(4), allocatable :: jresult(:)
        jresult = null()
        return
  end function

  recursive function AbCrypt_jm_decrypt_1(this, j_array) result(jresult)
    class(AbCrypt), target :: this
    integer(4) :: j_array(:)
    integer(4), allocatable :: jresult(:)
        jresult = null()
        return
  end function

  recursive function AbCrypt_jm_mutilate_1(this, j_array) result(jresult)
    class(AbCrypt), target :: this
    integer(4) :: j_array(:)
    integer(4), allocatable :: jresult(:)
        jresult = null()
        return
  end function
end module AbCrypt_m

