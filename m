Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50A8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=bJPnXAFC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1ADBC10E7B9;
	Thu, 24 Dec 2026 19:21:04 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B57B10E7B9
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 19:20:57 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xgoMv-0001uW-CF; Thu, 24 Dec 2026 14:20:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:Date:Subject:To:From:in-reply-to:
 references; bh=U45m6ygC/iqCRwYo+O4UUEj8rhSF91zQ4gRBa8DJ0GQ=; b=bJPnXAFCkRq2mk
 nzkcXf2i0TBh5o5pLz9SEmCB16RqI+L457R8NfrtaWpOOyK0SubwRbKZf6bQV5Mnyen5dZ0fyRUb4
 Q0+LijzYevZQldVaMCF0ZwY0iEHl2iLDe+OyBAVVBe4PIAHZFz5Z3rAxkiPH4/lpI4MwhZaoAFffB
 MjW6Wmvu9xqeOFc8favvvymNgG7xcz+CxzUXUkCTwpkPxKrt3C+Ah+gfGQ946vystX/iodq2z+dk0
 pg3m1ypvfyqr9M5K+dVRaxHUM7EpBScpmyjMiECVCncLzQJw0rF2oqMBW4evhHNke9bRP8J1S57/I
 /NZWmLEgA3GSW4sDPH6w==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Scott Wells <gscottwells@protonmail.com>,
 Craig Andrews <candrews@integralblue.com>,
 John Mehawej <john.mehawej@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
Message-ID: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:50:41 +0530
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A blanked fbdev's outputs come back on without fbcon knowing when the
DRM device's last user closes it, on a hotplug, and on a pan, so a
blanked console's display stays lit until a key is pressed. Patch 2
keeps them off across restores, patch 3 across pans.

Patch 1 fixes fbcon, which can leave a framebuffer blanked under an
unblanked console. Until now a restore or a pan happened to light such
a framebuffer; with patches 2 and 3 alone it would stay dark.

Scott Wells hit the restore case on an NVIDIA GTX 1060 with nvidia-drm's
fbdev, blanked through sysfs, Craig Andrews on amdgpu, when a
render-node client closed the device's last open file, and John
Mehawej on i915:
https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com
https://lore.kernel.org/r/20261219004622.269963-1-candrews@integralblue.com

Changes in v6:
- Patch 1: Keep fbcon's blank state for a framebuffer it isn't using in
  a new fb_info field, rather than reading fb_info's blank, which
  register_framebuffer() sets to FB_BLANK_POWERDOWN for a driver with
  fb_blank: Sashiko found v5's patch called fb_blank() at every
  takeover. Record only the blanks and unblanks fb_blank() applies, and
  don't read a deallocated VT's vc_data.
- Patch 2: Remember the DPMS mode during an oops too, marking its
  accesses as the oops writes it without the lock, and set it back to
  on only when a forced restore commits.
- Patch 2: Add Craig's Reported-by, and John's Tested-by, given for v4
  backported to 6.18.68. The last-close behavior he tested is unchanged.
- Cc stable, as John asked.
- Rebase onto drm-misc-next at 5eb3613c6c87.

v5: https://lore.kernel.org/r/cover.1797587418.git.j@gnu.org
v4: https://lore.kernel.org/r/87y0a1vbsx.fsf@gnu.org
v3: https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org
v2: https://lore.kernel.org/r/87fqwbit6c.fsf@gnu.org
v1: https://lore.kernel.org/r/875wx7rfwp.fsf@gnu.org

I tested each patch on drm-misc-next, at the base-commit below, in QEMU
with qxl and PROVE_LOCKING, reading each CRTC's active from debugfs and
counting fb_blank() calls with kprobes, and with vfb for a framebuffer
without fb_blank. Closing the device, a hotplug, a switch between text
consoles, and a pan or a mode set of /dev/fb0 light a blanked console's
CRTCs in drm-misc-next and leave them off with the series. With consoles
on two qxl devices, or across a suspend and resume, drm-misc-next can
leave fb0 lit after a blank, and the series turns it off. With the
series, a blank through sysfs of a framebuffer no console is on, as in
Scott's report, lasts across a close too. Registering and rebinding a
framebuffer make no fb_blank() call with the series, as on
drm-misc-next, and taking one over makes one only to unblank a
framebuffer blanked before it; v5's patch 1 made one at each
registration. With fbcon=vc:2-63, a blank through sysfs after VT 2 was
deallocated oopses in fbcon_fb_blanked() on drm-misc-next, and not with
the series. Not tested: legacy DRM drivers, other fbdev drivers, and
real hardware.

Two visible changes. When a program holding the device blanks /dev/fb0
with FBIOBLANK and dies in graphics mode under VT_PROCESS, the series
turns the display off at its exit, where drm-misc-next leaves it lit.
On both, fbcon then draws nothing there until a newly allocated VT
comes to the front, as reset_vc() doesn't unblank; that vt bug is left
alone here. And when fbcon is unbound while the console is blanked, the
series keeps the display off until fbcon is bound again, where
drm-misc-next lights it at the device's next close.

To reproduce, from a serial console or SSH once the console has blanked
(a key press on the console would unblank it):

  s=/sys/kernel/debug/dri/0/state
  grep -E '^[[:space:]]*(enable|active)=' $s   # enable=1, active=0
  : <> /dev/dri/card0                          # open and close it
  grep -E '^[[:space:]]*(enable|active)=' $s   # enable=1, active=1

Claude Code also helped me write this cover letter and the program
I used for testing.

Anush Veeranala (3):
  fbcon: Keep a framebuffer's blank state in step with the console
  drm/fb-helper: Keep blanked outputs off across restores
  drm/fb-helper: Keep blanked outputs off across pans

 drivers/gpu/drm/clients/drm_fbdev_helper.c | 82 ++++++++++++++++++----
 drivers/video/fbdev/core/fbcon.c           | 44 +++++++++---
 drivers/video/fbdev/core/fbcon.h           |  5 +-
 drivers/video/fbdev/core/fbmem.c           |  2 +-
 include/drm/clients/drm_fbdev_helper.h     | 13 ++++
 include/linux/fb.h                         |  2 +
 6 files changed, 121 insertions(+), 27 deletions(-)


base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.47.3

