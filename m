Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E90E606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=io4KYBcE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86C2110E124;
	Sat, 26 Dec 2026 11:15:57 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4EFE10E124
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 11:15:51 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xhPkU-00053A-JY; Sat, 26 Dec 2026 06:15:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:Date:Subject:To:From:in-reply-to:
 references; bh=QHRe+RX0px7Q+vZII8REWQ/mVL7+6QCCqykMoSETR24=; b=io4KYBcE065P72
 3Z0zO5BCKR/VBB763XFOfme4Kx4NqBnY6ACp/YxNJgTByVak9Z0mYQD4z/jG/kH99YEwzFlzM6IFe
 dEBS7/6OO0ERiBNe8OM0qZL9Gf247mWDgLJl4AjBej1n3RdBwK1SR49O8OjTCOC+28F9BUA0CpHDH
 eRsjh+bNzj3KgW2NfTbRv0ELt61NkVaRkxAAuZb1Y7a6GPb/JQYakdomlbgACx7uVA3n1Ud4uE0qN
 +7vNVDJoEVbzbGDnEWjFnhLMC7EButU45gL+ha1MwNBSlO2ticxTHmFDp3Fzz8CcW++ozGYQu57s/
 XWZGj0rsLn++QanlQgoQ==;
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
Subject: [PATCH v7 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
Date: Sat, 26 Dec 2026 16:43:10 +0530
Message-ID: <cover.1798282399.git.j@gnu.org>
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Closing the last file on a DRM device, a hotplug or a pan can light a
blanked console's display. The console still counts itself blanked, so
the display stays lit until a key is pressed.

Patch 1 keeps fbcon from leaving a framebuffer blanked under an
unblanked console. Patches 2 and 3 keep blanked outputs off across
restores and pans respectively. Without patch 1 they would leave that
console dark.

Scott Wells saw the restore on NVIDIA's fbdev after a sysfs blank,
Craig Andrews on amdgpu when a render client closed the last file,
and John Mehawej on i915.

Changes in v7:
- Patch 1: For the foreground VT too, record info->blank only when
  fb_blank() succeeds. Sashiko found that v6 counted a failed unblank
  during suspension as successful.
- Patch 2: During an oops, remember only an unblank. Clear
  FB_ACTIVATE_KD_TEXT once read so a later sysfs mode change won't
  force another restore. Both changes follow Sashiko's suggestions.
- Add Craig's Tested-by to all three patches. He tested v6 on Gentoo
  7.4.0 with an RX 580 and two monitors, adjusting only patch 1's
  context. Both stayed off across last close and chvt, woke on
  unblank and stayed on across an unblanked last close.
  https://lore.kernel.org/r/20261225032003.117431-1-candrews@integralblue.com
- Keep John's Tested-by on patch 2 for the last-close behavior he
  tested with v4 on 6.18.68. Both tags refer to those backports.

v6: https://lore.kernel.org/r/cover.1798137943.git.j@gnu.org
v5: https://lore.kernel.org/r/cover.1797587418.git.j@gnu.org
v4: https://lore.kernel.org/r/87y0a1vbsx.fsf@gnu.org
v3: https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org
v2: https://lore.kernel.org/r/87fqwbit6c.fsf@gnu.org
v1: https://lore.kernel.org/r/875wx7rfwp.fsf@gnu.org

I tested each patch in QEMU on drm-misc-next at the base below with
PROVE_LOCKING, qxl and vfb. I read CRTC state from debugfs and traced
fb_blank() with kprobes. With the series, a blank survives last close,
hotplug, a VT switch, a pan and a mode set. With VTs on two cards or
after suspend and resume, drm-misc-next can leave the display lit at
the next blank, and the series turns it off. Registration alone
doesn't call fb_blank(). With fbcon=vc:2-63, a sysfs blank after VT 2
was deallocated no longer oopses.

I suspended fbcon via fb0/state, switched to graphics mode and back to
text, then blanked fb0. Writing 0 to fb0/rotate lit the display with
v6. It stays off with v7. On vfb, v7 retries a failed unblank on
resume. I haven't tested v7 on hardware, legacy DRM or other fbdev
drivers.

Two visible changes are worth noting. If a VT_PROCESS owner blanks
/dev/fb0 with FBIOBLANK and dies in graphics mode, its last close now
leaves the display off. With or without the series, fbcon can stop
drawing then because reset_vc() doesn't unblank. If fbcon is unbound
while blanked, the next close now leaves the display off until fbcon
binds again.

To reproduce the last close, use a root shell over SSH or serial with
fbcon on an atomic DRM device (card0 here). Close all clients of the
device, including render clients, and let the console blank.

  s=/sys/kernel/debug/dri/0/state
  grep -E '^[[:space:]]*(enable|active)=' "$s"
  : <> /dev/dri/card0
  grep -E '^[[:space:]]*(enable|active)=' "$s"

For an enabled CRTC, active goes from 0 to 1 on drm-misc-next and
stays 0 with this series.

Claude Code helped write the patches, the test program and this letter.

Anush Veeranala (3):
  fbcon: Keep a framebuffer's blank state in step with the console
  drm/fb-helper: Keep blanked outputs off across restores
  drm/fb-helper: Keep blanked outputs off across pans

 drivers/gpu/drm/clients/drm_fbdev_helper.c | 89 ++++++++++++++++++----
 drivers/video/fbdev/core/fbcon.c           | 39 ++++++++--
 drivers/video/fbdev/core/fbcon.h           |  5 +-
 drivers/video/fbdev/core/fbmem.c           |  2 +-
 include/drm/clients/drm_fbdev_helper.h     | 13 ++++
 include/linux/fb.h                         |  2 +
 6 files changed, 125 insertions(+), 25 deletions(-)


base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.47.3

