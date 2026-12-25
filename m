Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAF2606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xsjpu9Nq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BAD010E02A;
	Fri, 25 Dec 2026 17:36:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B69610E02A
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:36:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 480E0609DA;
 Fri, 25 Dec 2026 17:36:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798220186;
 b=svxYfabYqJVLbD6Gy+3L/+XFZQ1iqyo4onqIOwdnlOovRbCn9ilkSNcEWD4HPipp33oD
 Z21KqMn0u3F443mE34cE08D4u4ujfM4wgV7FBwLNhJB6AHmVWfsdYfkBhJf20fxl038SW
 sI7pprCbimEdr2gToqZMFaGkrw8CEB8y5Bvv2GaJArp4m4mEfkk+FOvOF5pWrqB/fEoSK
 0brZd9ijj989JntTYIAL35FcSy5QnY0XTQ5mNP3c8I5gij4P/mEnmeEu1F9y5+LEAuO+V
 QFI7Nr/KQ0hp4CWbPeJcOzJFn/dTOOxzJHwJee8SOWacXq6LL7VzNA1UQGrfPKGv6Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798220186;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qODz2iUIBHrxy5e8Y/Bmvac13CuPzQtV542ZBqNYeaY=;
 b=Ku3NAuq7Ko+HJrz5xvXis2Pgp8v9/2UGRjq8sP1ISjwuYHELvFGnzpSCFrgBKM1UcuZh
 A95ZxUCcAYl9iMtxEH96VJpuzImpFQp97pv8c3ojB6ua6Gl1fdE4oPpmc6u0FHsH9JXQO
 xvfoJdv6DpVy75ETK2YH2ntUagTjBfoDHq15dTlHf9GtRATCJhNWpYp6a5DjD5TetY/hw
 tAdxToWkA4NURLCivx2PNWK4Px7W9Po3wlVe1J3JmgpcWuZvmNmfYgln9yMKpIN0J2+lH
 Dy+mk2pSlHRfO9ZVvMpcpaOnexpevepbxz5jHvGIV8IIq3dmCVjG0OItQsOkrZM/mMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5C6241F000D9;
 Fri, 25 Dec 2026 17:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798220186;
 bh=qODz2iUIBHrxy5e8Y/Bmvac13CuPzQtV542ZBqNYeaY=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=Xsjpu9NqiE2hWDTLpnja7qcEseLg5Q/fd/ge3WKo9PeGavb4jGkxO+Tn4Z09XTf4V
 JMZGttmSv7ikadltGHI0NiAJ2gCmqSdZvyHy8woXkIQARYLO7QU0o4c9gMNZVU/qh1
 Zb3ay1FGzNrWZ3wJY17Mb8PoJGYZksCZDJdIXm7cDYFKvaPeUT0KeOb4WVk6R+qEM1
 LKTWrG7ZH3Kew5PgNtkUdCLUUOu9OyXzTJVIPHFj15TAMz5gglTciMBnCzzRyMwclx
 TSF2p7pGHuiGmTsCTPSzd5X7p32sQUWWoA3EaPbQcxBn6nwplX6j/djl0vpQDbd3mG
 3wzcwJKIwsPSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E31F557A01;
 Fri, 25 Dec 2026 17:36:24 +0000 (UTC)
From: Ruiqi Liu via B4 Relay <devnull+Pnut.vip.qq.com@kernel.org>
Date: Sat, 26 Dec 2026 01:36:22 +0800
Subject: [PATCH] drm/rockchip: vop2: Preserve LAYERSEL_REGDONE_SEL on
 unchanged VPs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-b4-vop2-layersel-regdone-sel-v1-1-da94304db9cb@vip.qq.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWM2wqCQBRFf0XOcwfGSYT6lehhLjudsFHOUSnEf
 8+pt702i7WRQhKUrtVGgjVpGvMB9ami0LvcgVM8mKyxbW1ty77hdZwsD+4DUQws6OKYwWXHpml
 NgDUXc6YjMQke6f3L3+5/1sU/EebSLIZ3CvbicujL9XI6Q2jfv45q8syZAAAA
X-Change-ID: 20261226-b4-vop2-layersel-regdone-sel-d4460ce20903
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ruiqi Liu <Pnut@vip.qq.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220184; l=6386;
 i=Pnut@vip.qq.com; s=20261224; h=from:subject:message-id;
 bh=3w2wPYe+wpHWQGR3cLX3SlJEsgMOWwkRb2YerDlQf7w=;
 b=ozEKwNmmH5jn7bQyE1MXd+i6F6rsrmD2qDd/kGDE1EsuX1wvQqSZfGLnQY5Y5L2J2rA4ASlmp
 +yBsON+OCpRA6UWEskr7rljnZcCkhwMV5jiOJ6KrQoQXnnn6UG217tE
X-Developer-Key: i=Pnut@vip.qq.com; a=ed25519;
 pk=CdIoF9l3A1vHgPJXQ58zcWntxB44bGqWSczMOfSm8Xk=
X-Endpoint-Received: by B4 Relay for Pnut@vip.qq.com/20261224 with auth_id=1990
X-Original-From: Ruiqi Liu <Pnut@vip.qq.com>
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
Reply-To: Pnut@vip.qq.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ruiqi Liu <Pnut@vip.qq.com>

In rk3568_vop2_setup_layer_mixer(), RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL
is cleared unconditionally to 0 (VP0) near the start of the function,
while FIELD_PREP(RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL, vp->id) is only
applied when layer_sel or port_sel changes, and ovl_ctrl is then written
back unconditionally.

As a result, whenever another video port runs setup_layer_mixer() with
unchanged layer_sel and port_sel before a pending RK3568_OVL_LAYER_SEL
update has latched on its owning VP's VSYNC -- for instance during
.atomic_begin() of a second active CRTC in the same multi-CRTC atomic
commit before .atomic_flush() runs on the first, or on a subsequent page
flip on another CRTC -- it overwrites LAYERSEL_REGDONE_SEL back to VP0.

When VP0 is disabled (no VSYNC or REG_CFG_DONE), the pending
RK3568_OVL_LAYER_SEL configuration never latches into active hardware and
stays stuck at its prior value (such as the reset value 0x76543210), while
vop2->old_layer_sel already records the new value. Every subsequent frame
then sees layer_sel == vop2->old_layer_sel and never re-arms
LAYERSEL_REGDONE_SEL, leaving the newly enabled VP outputting only its
black background indefinitely (seen on RK3588 with eDP active on VP2,
VP0 disabled, and DP hot-plugged on VP1). Even when VP0 is active, the
pending latch is misdirected to VP0's VSYNC instead of the owning VP.

Only clear and update RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL when
layer_sel or port_sel actually changes, wait for any pending
RK3568_OVL_LAYER_SEL latch from another VP before switching
LAYERSEL_REGDONE_SEL on either change, and skip the redundant
RK3568_OVL_LAYER_SEL write when layer_sel is unchanged.

Fixes: 3e89a8c68354 ("drm/rockchip: vop2: Fix the update of LAYER/PORT select registers when there are multi display output on rk3588/rk3568")
Cc: stable@vger.kernel.org
Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>
---
Testing (Cool Pi CM5 GenBook, RK3588):
- Static / compile:
  * scripts/checkpatch.pl --strict: 0 errors, 0 style warnings, 0 checks
    (1 shallow-clone UNKNOWN_COMMIT_ID warning on Fixes: 3e89a8c68354).
  * make ARCH=arm64 W=1 drivers/gpu/drm/rockchip/rockchip_vop2_reg.o
    (GCC 14.2.0): 0 warnings, 0 errors.
  * patch --dry-run --fuzz=0 verified clean against live drm-misc-next
    (0 hunk drift).
- Live physical hardware verification (Armbian 7.3.10-edge-rockchip64,
  VP0 disabled, VP2 driving eDP-1 1920x1080@60, VP1 driving DP-1 over
  USB-C DP Alt-Mode to 1920x1080@60 monitor, stock dw-dp.ko):
  * Before fix (stock rockchipdrm.ko): DP-1 trained and active at
    1920x1080@60 with OVL_PORT_SEL=0xa0647531, yet OVL_LAYER_SEL
    remained stuck at hardware reset 0x76543210 (Cluster1 routed to
    disabled VP0's mixer stage) and external monitor displayed solid
    black; manually latching OVL_LAYER_SEL to 0x76543120 immediately
    illuminated the external monitor.
  * After fix (patched rockchipdrm.ko loaded from initramfs with
    unmodified stock dw-dp.ko): clean boot + hot-plug + 180-degree
    USB-C hot-flip across both orientations (reverse and normal)
    automatically latched OVL_CTRL=0x40000000, OVL_LAYER_SEL=0x76543120,
    and OVL_PORT_SEL=0xa0647531 with RGB101010_1X30 on DP-1 and
    output_mode=0xf (10-bit) + XR30 AFBC on both displays, 0 wait
    layer/port_mux timeouts in dmesg, and visual
    confirmation of immediate desktop illumination on both orientations.

Tool-assisted development disclosure (per
Documentation/process/generated-content.rst):
- Hardware register diffing, root-cause analysis, patch authoring,
  static/compile checks, and live RK3588 HIL verification:
  Antigravity CLI (Gemini Neon).
- Independent blind pre-submission audit:
  Antigravity CLI (Gemini Carbon).
---
 drivers/gpu/drm/rockchip/rockchip_vop2_reg.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
index c44648e1b..e138c6e1b 100644
--- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
+++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
@@ -2142,6 +2142,7 @@ static void rk3568_vop2_setup_layer_mixer(struct vop2_video_port *vp)
 	unsigned int ofs;
 	u32 ovl_ctrl;
 	u32 cfg_done;
+	bool ovl_sel_changed;
 	int i;
 	struct vop2_video_port *vp0 = &vop2->vps[0];
 	struct vop2_video_port *vp1 = &vop2->vps[1];
@@ -2151,7 +2152,6 @@ static void rk3568_vop2_setup_layer_mixer(struct vop2_video_port *vp)
 	mutex_lock(&vop2->ovl_lock);
 	ovl_ctrl = vop2_readl(vop2, RK3568_OVL_CTRL);
 	ovl_ctrl &= ~RK3568_OVL_CTRL__LAYERSEL_REGDONE_IMD;
-	ovl_ctrl &= ~RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL;
 
 	if (vcstate->yuv_overlay)
 		ovl_ctrl |= RK3568_OVL_CTRL__YUV_MODE(vp->id);
@@ -2283,7 +2283,10 @@ static void rk3568_vop2_setup_layer_mixer(struct vop2_video_port *vp)
 	 *    of the new VP.
 	 */
 
-	if (layer_sel != vop2->old_layer_sel && atv_layer_sel != vop2->old_layer_sel) {
+	ovl_sel_changed = layer_sel != vop2->old_layer_sel ||
+			  port_sel != vop2->old_port_sel;
+
+	if (ovl_sel_changed && atv_layer_sel != vop2->old_layer_sel) {
 		cfg_done = vop2_readl(vop2, RK3568_REG_CFG_DONE);
 		cfg_done &= (BIT(vop2->data->nr_vps) - 1);
 		cfg_done &= ~BIT(vp->id);
@@ -2294,8 +2297,10 @@ static void rk3568_vop2_setup_layer_mixer(struct vop2_video_port *vp)
 			rk3568_vop2_wait_for_layer_cfg_done(vop2);
 	}
 
-	if (layer_sel != vop2->old_layer_sel || port_sel != vop2->old_port_sel)
+	if (ovl_sel_changed) {
+		ovl_ctrl &= ~RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL;
 		ovl_ctrl |= FIELD_PREP(RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL, vp->id);
+	}
 	vop2_writel(vop2, RK3568_OVL_CTRL, ovl_ctrl);
 
 	if (port_sel != vop2->old_port_sel) {
@@ -2305,8 +2310,10 @@ static void rk3568_vop2_setup_layer_mixer(struct vop2_video_port *vp)
 		rk3568_vop2_wait_for_port_mux_done(vop2);
 	}
 
-	vop2->old_layer_sel = layer_sel;
-	vop2_writel(vop2, RK3568_OVL_LAYER_SEL, layer_sel);
+	if (layer_sel != vop2->old_layer_sel) {
+		vop2->old_layer_sel = layer_sel;
+		vop2_writel(vop2, RK3568_OVL_LAYER_SEL, layer_sel);
+	}
 
 	mutex_unlock(&vop2->ovl_lock);
 }

---
base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
change-id: 20261226-b4-vop2-layersel-regdone-sel-d4460ce20903

Best regards,
--  
Ruiqi Liu <Pnut@vip.qq.com>


