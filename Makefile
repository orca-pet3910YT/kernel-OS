all:
	@echo "    AS  boot.s"
	@nasm -f bin boot.s -o boot.bin
	@echo "    RM  boot.iso"
	@rm -f boot.iso
	@echo "  COPY  ldlinux.c32"
	@cp /usr/lib/syslinux/modules/bios/ldlinux.c32 iso/isolinux
	@echo "  COPY  isolinux.bin"
	@cp /usr/lib/ISOLINUX/isolinux.bin iso/isolinux
	@echo "GENISO  ."
	@cd iso && genisoimage -b isolinux/isolinux.bin -c isolinux/boot.cat -no-emul-boot -boot-load-size 4 -boot-info-table -J -R -V "Kernel" -o ../boot.iso .
clean:
	@echo " CLEAN  boot.iso"
	@rm boot.iso
	@echo " CLEAN  boot.bin"
	@rm boot.bin
	@echo " CLEAN  iso/isolinux/ldlinux.c32"
	@rm iso/isolinux/ldlinux.c32
	@echo " CLEAN  iso/isolinux/isolinux.bin"
	@rm iso/isolinux/isolinux.bin
	@echo " CLEAN  iso/boot.bin"
	@rm iso/boot.bin
