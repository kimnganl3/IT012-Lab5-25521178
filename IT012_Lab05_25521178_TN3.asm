# Ho ten: Le Thi Kim Ngan
# MSSV: <MSSV>

.data
# LUU Y BUOC 3.3: thay 1000 thanh (1000 - 10 * D) voi D la chu so cuoi MSSV
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
         .word 2210, 2440, 2625, 2775, 2895, 2995
m1:  .asciiz "Thang "
m2:  .asciiz ": "
m3:  .asciiz " kWh - bac "
mt:  .asciiz "Tong: "
nl:  .asciiz "\n"

.text
.globl main
main:
  li   $s0, 111         # hai gia tri dung de kiem tra
  li   $s2, 222
  la   $a0, reading
  li   $a1, 12
  jal  year_report
  add  $t0, $v0, $zero  # tong dien nang
  li   $v0, 4
  la   $a0, mt
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# Thu tuc year_report: in bao cao tung thang va tinh tong dien nang ca nam
# Tham so: $a0 = dia chi mang reading, $a1 = so thang n
# Gia tri tra ve: $v0 = tong dien nang ca nam
# Thanh ghi su dung: $ra, $s0-$s4 (bao toan), $sp, $a0-$a2, $v0, $t0-$t1
year_report:
  addi $sp, $sp, -24    # mo dau: cap phat khung 24 byte
  sw   $ra, 20($sp)
  sw   $s0, 16($sp)
  sw   $s1, 12($sp)
  sw   $s2, 8($sp)
  sw   $s3, 4($sp)
  sw   $s4, 0($sp)

  add  $s0, $a0, $zero  # $s0 = dia chi reading
  add  $s1, $a1, $zero  # $s1 = n (12)
  li   $s2, 0           # $s2 = i = 0
  li   $s3, 0           # $s3 = tong = 0

Loop:
  beq  $s2, $s1, Done   # thoat neu i == n

  sll  $t0, $s2, 2      # $t0 = i * 4
  add  $t1, $s0, $t0    # $t1 = &reading[i]
  lw   $a0, 0($t1)      # $a0 = reading[i]
  lw   $a1, 4($t1)      # $a1 = reading[i+1]
  jal  usage

  add  $s4, $v0, $zero  # $s4 = dien nang thang hien tai
  add  $s3, $s3, $s4    # tong += dien nang

  add  $a0, $s4, $zero  # goi tier($s4)
  jal  tier

  addi $a0, $s2, 1      # thang = i + 1
  add  $a1, $s4, $zero  # dien nang
  add  $a2, $v0, $zero  # bac gia
  jal  print_line

  addi $s2, $s2, 1      # i = i + 1
  j    Loop

Done:
  add  $v0, $s3, $zero  # dat tong vao $v0

  lw   $s4, 0($sp)      # ket thuc: khoi phuc thanh ghi
  lw   $s3, 4($sp)
  lw   $s2, 8($sp)
  lw   $s1, 12($sp)
  lw   $s0, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24     # giai phong khung
  jr   $ra

# Thu tuc usage: tinh dien nang tieu thu
# Tham so: $a0 = chi so dau, $a1 = chi so cuoi
# Gia tri tra ve: $v0 = dien nang
# Thanh ghi su dung: $a0, $a1, $v0
usage:
  sub  $v0, $a1, $a0
  jr   $ra

# Thu tuc tier: xac dinh bac gia dien
# Tham so: $a0 = dien nang (kWh)
# Gia tri tra ve: $v0 = bac gia (1..4)
# Thanh ghi su dung: $a0, $v0, $t0
tier:
  slti $t0, $a0, 101
  bne  $t0, $zero, bac1
  slti $t0, $a0, 151
  bne  $t0, $zero, bac2
  slti $t0, $a0, 201
  bne  $t0, $zero, bac3
  li   $v0, 4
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

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  li   $v0, 1
  add  $a0, $a2, $zero
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  jr   $ra