# Ho ten: Le Thi Kim Ngan
# MSSV: 25521178

.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "

.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall

  add  $a0, $v0, $zero  # truyen tham so cho tier
  jal  tier
  add  $t0, $v0, $zero  # giu ket qua truoc khi syscall ghi de $v0

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  add  $a0, $t0, $zero
  syscall

  li   $v0, 10
  syscall

# Thu tuc tier: xac dinh bac gia dien theo Bang 2
# Tham so: $a0 = dien nang (kWh)
# Gia tri tra ve: $v0 = bac gia (1..4)
# Thanh ghi su dung: $a0, $v0, $t0
tier:
  slti $t0, $a0, 101    # <= 100
  bne  $t0, $zero, bac1

  slti $t0, $a0, 151    # <= 150
  bne  $t0, $zero, bac2

  slti $t0, $a0, 201    # <= 200
  bne  $t0, $zero, bac3

  li   $v0, 4           # >= 201
  jr   $ra

bac1:
  li   $v0, 1
  jr   $ra

bac2:
  li   $v0, 2
  jr   $ra

bac3:
  li   $v0, 3
  jr   $ra
