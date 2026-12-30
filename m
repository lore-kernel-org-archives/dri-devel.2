Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B566606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnQW/oMN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 08F4210E0CE;
	Wed, 30 Dec 2026 14:43:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E4A010E2B2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:43:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7BBA260252;
 Wed, 30 Dec 2026 14:43:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798641824;
 b=rMtMEvgc7RR0vpJYC73aubkFv05q9ZAyOQQy26El2VVPsyVhJZp8N6CTyIFyw4QqImVa
 AIwziBJUAIQH8GVFJttcapXwko86N2U+8eX8Dh8LFKfjci2dTVSQJb22E8hwCGTFy9hMo
 w6yrcHpoSYE0yfyFSdliv8c3fLI+64jqEBS2Vi4x1FPN6rMlotteFb2oTfj1lLy/FhBfN
 mn4xXWeJHKvmbueSbGW5a5LwOOc93TPYXBAMbbt87eJQr0i+wkhe2kgi+34PdUpcWMoks
 b5hbAp6KvSXjSpW2R1QqZUFHyT+0+E+TT/s6/kZH9b2C4pyEHTUzBANXMiHYlZ6d05w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798641824;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=MIpjl9wCMmQh5q6rIy4UftSqCi3C9mccaDgocsZMpcA=;
 b=IfCDNTA4hh62vJySxA2AWp6W9ykGOLZYZJuQlTg/z4k/pwe3Wh/5hEgz0FNV/jRRI363
 n5+s234Z02cVSZ1LORl0m7swSXqRYowT/zC3ozMVDG70mGTmUDHiXjjex2gJEiC6oWbWc
 yzGby5GIHOBUbZ2VEnysRGP6l1gF6npyiVUaMRTx63TRO9zGZ+HgAciyIfkYOFFCJOZp2
 58YLDohu3AzYJGRUZoklAwD0WqY+CPzPckFTgYHS2jc8mTgfQqniAOwKLSf5dtfTr9nyO
 VjFxZctg9Miz8KEoMxDg/hZ1yeSynAVUYg+M8b6Y3Cp7vzzKRUR9bR9pq4BHtA76FTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 350031F000DA;
 Wed, 30 Dec 2026 14:43:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798641824;
 bh=MIpjl9wCMmQh5q6rIy4UftSqCi3C9mccaDgocsZMpcA=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=lnQW/oMNOO2LgABH5Lqg/Lowt72kCsAkyBArb5pJp+y0oSRviIWgVhLnxikSF11jj
 3o14kgRKBYU+qjRjNct8GGyfijEKYCEAcHmiW0IDp4rPi4+xRbfprCoOyGt2ca4PRq
 vlMyS9Q9kV0d2xSAv4TOOp10eiWne6ucKdqOyONkLcL9Tn4kXvcGsM2v3Gj+TIIgpv
 LkFFPZgwZX9sspQFsDrrKgZxZOqT8JWdeyH3rh/pmsWtaKOzPauaCoPqshpNBd9s5G
 2ExA0iQHvjIts74VrCSy1w7hYocQ9WxjzlQY2vwihdOdiOQkVaKtZVaSV0SKvcjOsV
 utyGGiXDGGQUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8645A58B6B;
 Wed, 30 Dec 2026 14:43:42 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:43:42 +0200
Subject: [PATCH v2] fbcon: size the text grid of a hidden console for its
 own mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-p-32-v2-1-b6335a476087@akamai.com>
X-B4-Tracking: v=1; b=H4sIAJ0YNWsC/12Nyw6CMBBFf4XM2jFMobS48j8Mi1oHGQ2PtEg0h
 H8XcOfyJOeeO0PkIBzhlMwQeJIofbeCOiTgG9fdGeW2MqhUFaSyFAfMFBKleWGtL01tYFWHwLW
 898yl+nF8XR/sx227GY3EsQ+f/WeizftLToSERW7KstbaOm3O7ulaJ0fft1Aty/IF3nR8sKsAA
 AA=
X-Change-ID: 20261230-p-32-1104688c97f7
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, Arad Cohen <arcohen@akamai.com>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798641821; l=12079;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=oi9zIIVAnQLZsDSI5BJUHiisREZe4WLD5SNuA9Bp4SY=;
 b=sGj3mxF12iKrn+iE+WvY/C4mKB3fZ57dzWc4b+Ri38liqRQtRDkInTDlYA3QPFhDsujGwkQ6d
 CsTVQKtqvP+BpVfYYJBaiq33iRBVgGwj4yFSl00THpARVCmExTukOZM
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: smorag@akamai.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shahak Morag <smorag@akamai.com>

Each console remembers a video mode and a rotation in fb_display[], and
fbcon_switch() sets them when the console becomes visible. However,
fbcon_resize() and fbcon_do_set_font() size the text grid of a hidden
console for the mode and the rotation of the visible one. This causes
three problems:

- VT_RESIZE resizes the consoles one after the other. When tty1 is
  visible and gets a larger mode, the new grid of the hidden tty2 fits
  in this mode and is accepted, but tty2 still remembers the old mode.
  Switching to tty2 sets the old mode with a grid that is too large for
  it. On a rotated console, text can then be written outside of the
  framebuffer:

    BUG: unable to handle page fault for address: ffffc90020429ff0
    #PF: supervisor write access in kernel mode
    RIP: 0010:sys_imageblit+0x82b/0x1e00
    Call Trace:
     cw_putcs+0x6fe/0xae0
     fbcon_putcs+0x339/0x410
     do_update_region+0x21d/0x3c0
     redraw_screen+0x58a/0x740
     complete_change_console+0x107/0x560

- When tty2 is visible, the hidden tty1 is resized first. The mode has
  not been changed yet, so its larger grid does not fit and is refused
  since commit 325077081703 ("fbcon: do not grow the text grid beyond
  the active video mode"). VT_RESIZE then fails with -EINVAL.

- KDFONTOP on a hidden console can also lead to a grid that is too
  large, if the two consoles have different modes or rotations.

Size the grid of a hidden console for its own mode and rotation. If the
grid needs another mode, let the console remember that one, so that
fbcon_switch() sets it. A hidden console in KD_GRAPHICS keeps its mode.

The driver can refuse a mode or make it smaller. fbcon_switch() does not
notice that, so shrink the grid there if it does not fit, and let the
console remember the mode that was really set. For a visible console,
fbcon_resize() notices it only when the smaller mode is already set, and
returns -EINVAL with the old grid. Ask the driver first, and keep the
current mode if the grid would not fit in the new one.

set_blitting_type() does not update par->rotate for tile blitting. Do
that as well, because fbcon_switch() now relies on it.

Stable trees need commit 54307fe85fab ("fbcon: Don't change shared
blitting state for hidden consoles") first, which adds
fbcon_display_rotation(). Trees before v6.19 need a backport, because
they still use struct fbcon_ops.

The fix and this message were written with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 325077081703 ("fbcon: do not grow the text grid beyond the active video mode")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261229-p-25-v1-1-9be547153b10@akamai.com?part=1
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM) with vfb and
with the DRM drivers virtio-gpu and bochs, not on real hardware:
- VT_RESIZE from tty1 and from tty2, TIOCSWINSZ and KDFONTOP on a hidden
  console, with and without rotation
- a modified vfb that changes the timings, makes the mode smaller,
  refuses it in fb_check_var() or fb_set_par(), or overwrites
  var->activate like vga16fb and six other drivers
- a random test (switch, resize, mode, font, rotation, KD_GRAPHICS) that
  compared the visible grid with the mode 31000 times with vfb and 5500
  times with the DRM drivers. Without this patch it ends with a page
  fault within seconds, with the DRM drivers as well.
The change for tile blitting is only compiled.

A larger grid is still refused for a visible console in KD_GRAPHICS, so
VT_RESIZE stops there with -EINVAL, as since 325077081703.

Some older problems are not part of this patch. They can still write
outside of the framebuffer: changing the mode while text is selected on
a rotated console, leaving KD_GRAPHICS after the mode or the rotation
was changed, and KDFONTOP or a write to /dev/vcsa, which hide the cursor
of a hidden console. I left them out of the random test. I have small
fixes for these three and can send them separately.

Helge, please take this instead of v1, which can crash. 325077081703
should not go further without it, because alone it breaks VT_RESIZE from
tty2. This is on top of your for-next branch. If you prefer to drop
325077081703, I can send both as one patch.

Changes in v2:
- when a hidden console is resized, remember the entry of the mode list.
  v1 remembered the result of the test, which may not be in the list, so
  p->mode could become NULL and the next switch crashed (Sashiko)
- fbcon_switch(): shrink the grid if the mode could not be set (Sashiko),
  and remember the mode that was set, if it is in the mode list
- compare a hidden console with its own mode, which also fixes VT_RESIZE
  from tty1, and do the same for KDFONTOP
- do not change the mode of a hidden console in KD_GRAPHICS
- do not test the mode with fb_set_var(), which sets it with some
  drivers, and keep the current mode if the driver refuses the new one
- update par->rotate for tile blitting
- new subject and description
- Link to v1: https://patch.msgid.link/20261230-p-32-v1-1-64799f558a57@akamai.com
---
 drivers/video/fbdev/core/fbcon.c | 98 +++++++++++++++++++++++++++++++++-------
 1 file changed, 81 insertions(+), 17 deletions(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 1597394af5c8..abb6200a123a 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -748,13 +748,12 @@ static void set_blitting_type(struct vc_data *vc, struct fb_info *info)
 	struct fbcon_par *par = info->fbcon_par;
 
 	par->p = &fb_display[vc->vc_num];
+	fbcon_set_rotation(info);
 
 	if ((info->flags & FBINFO_MISC_TILEBLITTING))
 		fbcon_set_tileops(vc, info);
-	else {
-		fbcon_set_rotation(info);
+	else
 		fbcon_set_bitops(par);
-	}
 }
 
 static int fbcon_invalid_charcount(struct fb_info *info, unsigned charcount)
@@ -2106,14 +2105,37 @@ static void updatescrollmode(struct fbcon_display *p,
 	updatescrollmode_accel(p, info, vc);
 }
 
+/*
+ * Get the resolution and the rotation that a console is displayed with. A
+ * hidden console remembers its own, which are set by fbcon_switch().
+ */
+static int fbcon_get_geometry(struct vc_data *vc, struct fb_info *info,
+			      u32 *xres, u32 *yres)
+{
+	struct fbcon_par *par = info->fbcon_par;
+	struct fbcon_display *p = &fb_display[vc->vc_num];
+
+	*xres = info->var.xres;
+	*yres = info->var.yres;
+	if (con_is_visible(vc))
+		return par->rotate;
+
+	if (p->mode) {
+		*xres = p->mode->xres;
+		*yres = p->mode->yres;
+	}
+	return fbcon_display_rotation(info, p);
+}
+
 static int fbcon_resize(struct vc_data *vc, unsigned int width,
 			unsigned int height, bool from_user)
 {
 	struct fb_info *info = fbcon_info_from_console(vc->vc_num);
 	struct fbcon_par *par = info->fbcon_par;
 	struct fbcon_display *p = &fb_display[vc->vc_num];
-	struct fb_var_screeninfo var = info->var;
-	int x_diff, y_diff, virt_w, virt_h, virt_fw, virt_fh;
+	struct fb_var_screeninfo var = info->var, test;
+	int x_diff, y_diff, virt_w, virt_h, virt_fw, virt_fh, rotate;
+	u32 xres, yres;
 
 	if (font_data_size(p->fontdata)) {
 		unsigned int size = vc_font_size(&vc->vc_font);
@@ -2129,14 +2151,15 @@ static int fbcon_resize(struct vc_data *vc, unsigned int width,
 			return -EINVAL;
 	}
 
-	virt_w = FBCON_SWAP(par->rotate, width, height);
-	virt_h = FBCON_SWAP(par->rotate, height, width);
-	virt_fw = FBCON_SWAP(par->rotate, vc->vc_font.width, vc->vc_font.height);
-	virt_fh = FBCON_SWAP(par->rotate, vc->vc_font.height, vc->vc_font.width);
+	rotate = fbcon_get_geometry(vc, info, &xres, &yres);
+	virt_w = FBCON_SWAP(rotate, width, height);
+	virt_h = FBCON_SWAP(rotate, height, width);
+	virt_fw = FBCON_SWAP(rotate, vc->vc_font.width, vc->vc_font.height);
+	virt_fh = FBCON_SWAP(rotate, vc->vc_font.height, vc->vc_font.width);
 	var.xres = virt_w * virt_fw;
 	var.yres = virt_h * virt_fh;
-	x_diff = info->var.xres - var.xres;
-	y_diff = info->var.yres - var.yres;
+	x_diff = xres - var.xres;
+	y_diff = yres - var.yres;
 	if (x_diff < 0 || x_diff > virt_fw ||
 	    y_diff < 0 || y_diff > virt_fh) {
 		const struct fb_videomode *mode;
@@ -2152,13 +2175,34 @@ static int fbcon_resize(struct vc_data *vc, unsigned int width,
 			return -EINVAL;
 
 		pr_debug("resize now %ix%i\n", var.xres, var.yres);
-		if (con_is_visible(vc) && vc->vc_mode == KD_TEXT) {
+		if (!con_is_visible(vc)) {
+			/* A program in KD_GRAPHICS keeps its mode. */
+			if (vc->vc_mode == KD_TEXT) {
+				p->mode = mode;
+				p->xres_virtual = mode->xres;
+				p->yres_virtual = mode->yres;
+			}
+			return 0;
+		}
+
+		/*
+		 * The driver can refuse the mode or make it smaller. Keep the
+		 * current mode then, the grid may still fit in it. Do not use
+		 * fb_set_var() to test the mode: some drivers overwrite
+		 * var->activate, and it would set the mode.
+		 */
+		test = var;
+		test.activate = FB_ACTIVATE_TEST;
+		if (vc->vc_mode == KD_TEXT && info->fbops->fb_check_var &&
+		    !info->fbops->fb_check_var(&test, info) &&
+		    virt_w <= test.xres / virt_fw &&
+		    virt_h <= test.yres / virt_fh) {
 			var.activate = FB_ACTIVATE_NOW |
 				FB_ACTIVATE_FORCE;
 			fb_set_var(info, &var);
 		}
 		/*
-		 * The mode is only changed for a visible text console, and
+		 * The mode is only changed for a text console, and
 		 * fb_set_var() may fail. Never let the text grid outgrow the
 		 * mode that is actually set: the putcs/clear/bmove helpers
 		 * (in particular the rotated ones) do not clip to it.
@@ -2179,6 +2223,7 @@ static bool fbcon_switch(struct vc_data *vc)
 	struct fbcon_par *par;
 	struct fbcon_display *p = &fb_display[vc->vc_num];
 	struct fb_var_screeninfo var;
+	unsigned int cols, rows;
 	int i, ret, prev_console;
 
 	info = fbcon_info_from_console(vc->vc_num);
@@ -2221,7 +2266,10 @@ static bool fbcon_switch(struct vc_data *vc)
 	 */
 	info->var.activate = var.activate;
 	var.vmode |= info->var.vmode & ~FB_VMODE_MASK;
-	fb_set_var(info, &var);
+	/* Remember what the driver made of the mode. */
+	if (!fb_set_var(info, &var) &&
+	    fb_match_mode(&info->var, &info->modelist))
+		var_to_display(p, &info->var, info);
 	par->var = info->var;
 
 	if (old_info != NULL && (old_info != info ||
@@ -2252,6 +2300,20 @@ static bool fbcon_switch(struct vc_data *vc)
 		set_blitting_type(vc, info);
 	}
 
+	/*
+	 * The mode that the text grid was made for may not be set, for example
+	 * because the driver refused it. The drawing helpers do not clip, so
+	 * shrink the grid then.
+	 */
+	cols = FBCON_SWAP(par->rotate, info->var.xres, info->var.yres);
+	rows = FBCON_SWAP(par->rotate, info->var.yres, info->var.xres);
+	cols /= vc->vc_font.width;
+	rows /= vc->vc_font.height;
+	if (vc->vc_cols > cols || vc->vc_rows > rows) {
+		p->yscroll = 0;
+		vc_resize(vc, min(vc->vc_cols, cols), min(vc->vc_rows, rows));
+	}
+
 	vc->vc_can_do_color = (fb_get_color_depth(&info->var, &info->fix)!=1);
 	vc->vc_complement_mask = vc->vc_can_do_color ? 0x7700 : 0x0800;
 
@@ -2511,10 +2573,12 @@ static int fbcon_do_set_font(struct vc_data *vc, int w, int h, int charcount,
 	}
 
 	if (resize) {
-		int cols, rows;
+		int cols, rows, rotate;
+		u32 xres, yres;
 
-		cols = FBCON_SWAP(par->rotate, info->var.xres, info->var.yres);
-		rows = FBCON_SWAP(par->rotate, info->var.yres, info->var.xres);
+		rotate = fbcon_get_geometry(vc, info, &xres, &yres);
+		cols = FBCON_SWAP(rotate, xres, yres);
+		rows = FBCON_SWAP(rotate, yres, xres);
 		cols /= w;
 		rows /= h;
 		ret = vc_resize(vc, cols, rows);

---
base-commit: 128c08f95455e47b13e11a5535530b3fd99339d2
change-id: 20261230-p-32-1104688c97f7

Best regards,
--  
Shahak Morag <smorag@akamai.com>


