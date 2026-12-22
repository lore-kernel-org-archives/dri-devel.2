Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55413606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKzyZPk3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B500A10F0F0;
	Tue, 22 Dec 2026 23:26:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 953AE10F0F0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 23:26:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B98576022F;
 Tue, 22 Dec 2026 23:26:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E01F1F000D9;
 Tue, 22 Dec 2026 23:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797981983;
 bh=Xw31LMl3iY2efEvIjE7dcNrg4vqZBxBLNCe3m0+RLmE=;
 h=Date:From:To:Subject;
 b=cKzyZPk3wz8wdt+0EM7EpQ5YWpY56y4NTkqw/ieEDU6RAY69tp95EKTltNMsSkalq
 HourikP58dTrwvIxIJE6AiVUMPqZQaKQRDAtHJcpQ1AMDn7ycvlbFG7v9rh7611FsK
 nYPXsdZRYmP6tw/RZvIrazLJmU4tqXgem/ka0XoEpSoNmPk6okmY3RZDVRduuXWl54
 Cd4XiWN8ihDzpSgdfUjr7mXjl7B+ZLR0gpo7bfRCBdNsOc9SAK+LPi/CDXIDmAmuIl
 xWjHF3fUrSx9h+i2IQy4CwLAQWlvFCeQili3aHMFFat2Kh7jUgXNZThqEiuQQn8BZJ
 eZQCAKJg45UCg==
Date: Wed, 23 Dec 2026 00:26:18 +0100
From: Helge Deller <deller@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Subject: [GIT PULL] fbdev fixes and updates for v7.5-rc1
Message-ID: <aysHGtBaLsmqHQla@carbonx1>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Linus,

please pull the fbdev fixes and updates for kernel v7.5-rc1.

The xilinxfb driver has been removed, the viafb driver received some fixes and
allows more graphics modes and the fbcon console now uses the common font code.
All other changes fix smaller bugs and glitches like ressource freeing in the
failure paths.

Thanks!
Helge

----------------------------------------------------------------
The following changes since commit 292ac9b693fa0ccb541abb54c60a8507507ce364:

  Linux 7.4-rc6 (2026-12-06 14:33:56 -0800)

are available in the Git repository at:

  http://git.kernel.org/pub/scm/linux/kernel/git/deller/linux-fbdev.git tags/fbdev-for-7.5-rc1

for you to fetch changes up to 69975cbda1533d0f89e9cfae56fa35e96fcf85e5:

  fbdev: savage: Bound the I2C adapter name copy (2026-12-20 14:56:42 +0100)

----------------------------------------------------------------
fbdev fixes and cleanups for 7.5-rc1:

Major changes:
- xilinxfb: Remove this driver
- viafb: Support more low resolution modes, fix slab-out-of-bounds reads

Features:
- Bootstrap Vodoo Banshee cards even on EFI machines

Fixes:
- kyro, fbmon: Prevent division by zero
- cirrusfb: Fix overflow in the video memory check
- omapfb: memory accounting fixes
- radeonfb: Fix display mode selection
- pvr2fb, nvidia, cirrusfb, sunxvr1000, mmpfb, atyfb, aty128fb, ssd1307fb:
  release resources (PCI, colormap, memory, PWM) on probe failure or removal
- s3c-fb: Fix driver unregister in failure path
- pxafb, kyro, arkfb: various fixes and cleanups on driver unload
- udlfb: Fix locking on mode selection and shadow buffer handling
- xen-fbfront: Fix off-by-one in xenfb_setcolreg()
- ssd1307fb: Free video memory with free_pages()
- radeonfb: set pdata->rinfo before registering backlight
- vt8500lcdfb: init waitqueue before requesting the IRQ
- s1d13xxxfb: avoid memory corruption on resume/wakeup cycles

Console:
- vt: Skip hardware scrolling while blanked
- vgacon: Improve console handling with VESA blanking and scrollback
- fbmem: don't fail registration when fbcon cannot take over
- fbcon: Use common font code

Cleanups:
- matrox: Convert to managed PCI and ioremap API
- omapfb, pvr2fb, i810, savage: use safer string-copy functions
- Improve logo help texts

----------------------------------------------------------------
Clemens Zangl (2):
      fbdev: tdfxfb: Keep the strap bits when booting a card
      fbdev: tdfxfb: Boot unbooted Banshee cards too

Danila Chernetsov (1):
      fbdev: kyro: Fix division by zero in SetOverlayViewPort()

Geert Uytterhoeven (1):
      video: logo: Improve logo help texts

Guangshuo Li (1):
      fbdev: s3c-fb: Fix potential registration corruption on probe failure

Haocheng Yu (1):
      fbdev: omapfb: account each mmap only once

Haoxiang Li (2):
      fbdev: sunxvr1000: Free color map if framebuffer fails to register
      fbdev: mmpfb: destroy modelist on probe error handling path

Ilyas Mallah (4):
      fbdev: omapfb: Copy compatible strings with measured lengths
      fbdev: pvr2fb: Parse boot options without copying them
      fbdev: i810: Bound the I2C adapter name copy
      fbdev: savage: Bound the I2C adapter name copy

Jianqiang Zou (1):
      fbdev: radeonfb: match a display mode for a zero pixel period

Johann Klammer (8):
      fbdev: viafb: add doublescan support
      fbdev: viafb: support low clock rates
      fbdev: viafb: fix an off-by-one in horizontal blanking register
      fbdev: viafb: fix broken depth selection
      fbdev: viafb: fix cursor position and size on low-res modes
      fbdev: viafb: fix some display mode entries
      fbdev: viafb: add low-level display modes for IGA1
      fbdev: viafb: synchronize external and internal modelines

Linlin Yang (1):
      fbdev: fbmon: prevent division by zero in EDID parsing

Matthias Goergens (3):
      fbdev: pxafb: unregister cpufreq notifier on removal
      fbdev: pxafb: stop the smart-panel thread
      fbdev: pxafb: initialize IRQ completions before requesting IRQ

Minwoo Choi (1):
      fbdev: pvr2fb: release PCI resources on probe failure and removal

Praneeth Balasubramanian (1):
      fbdev: udlfb: Hold info->lock when edid_store() sets the mode

Radhey Shyam Pandey (2):
      fbdev: xilinxfb: remove the driver
      dt-bindings: xilinx: Remove description for framebuffer IP

Shuo Qin (5):
      fbdev: kyro: Release framebuffer state from the destroy callback
      fbdev: nvidia: Free the colormap on probe failure and removal
      fbdev: cirrusfb: Release resources on the last framebuffer reference
      Revert "fbdev: matrox: Convert to managed PCI and ioremap API"
      fbdev: matrox: Balance PCI device enablement with pcim_enable_device()

Stian Halseth (2):
      fbdev: atyfb: Fix the pcim_request_region() check
      fbdev: aty128fb: Fix the pcim_request_region() checks

Suyuan Wang (1):
      fbdev: omapfb: lcd_mipid: Fix leaks of md and the reset GPIO

Syed Tayyab Farooq (1):
      fbcon: Fix KASAN slab-out-of-bounds read in rotated font buffer

Thomas Zimmermann (9):
      fbcon: Use unsigned char for glyph data
      fbcon: Refactor size calculation for cursor buffers
      fbcon: Look up glyphs using the font interface
      lib/fonts: Provide internal helpers for allocating font_data_t
      fbcon: Handle characters with no glyph defined in a consistent way
      lib/fonts, fbcon: Use font_data_t for rotated fonts
      fbcon: Don't change shared blitting state for hidden consoles
      fbcon: Provide a single implementation of fbcon_set_rotation()
      vgacon, PCI/VGA: Remove vgacon with dedicated helper function

Weidong Wang (3):
      fbdev: cirrusfb: Fix overflow in the video memory check
      fbdev: xen-fbfront: Fix off-by-one in xenfb_setcolreg()
      fbdev: ssd1307fb: Free video memory with free_pages()

Xincheng Wang (3):
      fbdev: arkfb: release the DAC after unregistering the framebuffer
      fbdev: viafb: fix slab-out-of-bounds read in hw_bitblt_{1,2}()
      fbdev: viafb: deallocate cmap after unregistering framebuffer

Yige Jiang (1):
      fbdev: ssd1307fb: release PWM if panel initialization fails

Yu Peng (3):
      vt: Skip hardware scrolling while blanked
      vgacon: Switch to screenbuf on direct VESA blanking
      vgacon: Update CRTC start address when turning scrollback off

YuanZhe Liu (2):
      fbdev: fbmem: don't fail registration when fbcon cannot take over
      fbdev: udlfb: fix shadow buffer handling when the framebuffer grows

Yuanfu Xie (3):
      fbdev: pxa3xx-gcu: set resource_mem before misc_register()
      fbdev: radeonfb: set pdata->rinfo before registering backlight
      fbdev: vt8500lcdfb: init waitqueue before requesting the IRQ

Ziheng Wei (1):
      fbdev: s1d13xxxfb: clear freed regs_save and disp_save pointers on resume

 Documentation/devicetree/bindings/xilinx.txt       |   13 -
 Documentation/fb/viafb.modelines                   |  152 +++
 Documentation/fb/viafb.modes                       | 1169 ++++++--------------
 drivers/pci/vgaarb.c                               |   48 -
 drivers/tty/vt/vt.c                                |    7 +-
 drivers/video/aperture.c                           |   27 +-
 drivers/video/console/vgacon.c                     |   38 +-
 drivers/video/fbdev/Kconfig                        |    9 -
 drivers/video/fbdev/Makefile                       |    1 -
 drivers/video/fbdev/arkfb.c                        |    2 +-
 drivers/video/fbdev/aty/aty128fb.c                 |    4 +-
 drivers/video/fbdev/aty/atyfb_base.c               |    2 +-
 drivers/video/fbdev/aty/radeon_backlight.c         |   22 +-
 drivers/video/fbdev/aty/radeon_base.c              |    3 -
 drivers/video/fbdev/aty/radeon_monitor.c           |   21 +-
 drivers/video/fbdev/cirrusfb.c                     |   46 +-
 drivers/video/fbdev/core/bitblit.c                 |   83 +-
 drivers/video/fbdev/core/fbcon.c                   |   69 +-
 drivers/video/fbdev/core/fbcon.h                   |    5 +-
 drivers/video/fbdev/core/fbcon_ccw.c               |   56 +-
 drivers/video/fbdev/core/fbcon_cw.c                |   57 +-
 drivers/video/fbdev/core/fbcon_rotate.c            |   19 +-
 drivers/video/fbdev/core/fbcon_ud.c                |   77 +-
 drivers/video/fbdev/core/fbmem.c                   |    8 +-
 drivers/video/fbdev/core/fbmon.c                   |   23 +-
 drivers/video/fbdev/i810/i810-i2c.c                |    2 +-
 drivers/video/fbdev/kyro/STG4000OverlayDevice.c    |    3 +
 drivers/video/fbdev/kyro/fbdev.c                   |    2 +-
 drivers/video/fbdev/matrox/matroxfb_base.c         |   27 +-
 drivers/video/fbdev/mmp/fb/mmpfb.c                 |    4 +-
 drivers/video/fbdev/nvidia/nvidia.c                |   16 +-
 drivers/video/fbdev/omap/lcd_mipid.c               |   13 +-
 .../fbdev/omap2/omapfb/dss/omapdss-boot-init.c     |  105 +-
 drivers/video/fbdev/omap2/omapfb/omapfb-main.c     |    3 -
 drivers/video/fbdev/pvr2fb.c                       |   24 +-
 drivers/video/fbdev/pxa3xx-gcu.c                   |    5 +-
 drivers/video/fbdev/pxafb.c                        |   46 +-
 drivers/video/fbdev/s1d13xxxfb.c                   |    2 +
 drivers/video/fbdev/s3c-fb.c                       |   27 +-
 drivers/video/fbdev/savage/savagefb-i2c.c          |    2 +-
 drivers/video/fbdev/ssd1307fb.c                    |   12 +-
 drivers/video/fbdev/sunxvr1000.c                   |    7 +-
 drivers/video/fbdev/tdfxfb.c                       |   36 +-
 drivers/video/fbdev/udlfb.c                        |   46 +-
 drivers/video/fbdev/via/accel.c                    |   42 +-
 drivers/video/fbdev/via/hw.c                       |   25 +-
 drivers/video/fbdev/via/lcd.c                      |   15 +-
 drivers/video/fbdev/via/via_modesetting.c          |   11 +-
 drivers/video/fbdev/via/via_modesetting.h          |    1 +
 drivers/video/fbdev/via/viafbdev.c                 |  110 +-
 drivers/video/fbdev/via/viamode.c                  |   33 +-
 drivers/video/fbdev/vt8500lcdfb.c                  |    4 +-
 drivers/video/fbdev/xen-fbfront.c                  |    2 +-
 drivers/video/fbdev/xilinxfb.c                     |  502 ---------
 drivers/video/logo/Kconfig                         |   21 +-
 include/linux/console.h                            |    6 +
 include/linux/font.h                               |    5 +-
 include/linux/vgaarb.h                             |    5 -
 include/video/tdfx.h                               |    1 +
 lib/fonts/font.h                                   |   12 +
 lib/fonts/font_rotate.c                            |   39 +-
 lib/fonts/fonts.c                                  |   63 +-
 62 files changed, 1362 insertions(+), 1878 deletions(-)
 create mode 100644 Documentation/fb/viafb.modelines
 delete mode 100644 drivers/video/fbdev/xilinxfb.c
