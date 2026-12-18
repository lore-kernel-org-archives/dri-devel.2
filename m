Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B13606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 10:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=aatRw2Uf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E7C410E342;
	Fri, 18 Dec 2026 10:50:10 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87D6010E342
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 10:50:04 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xeVXE-0007WV-2w; Fri, 18 Dec 2026 05:50:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:Date:Subject:To:From:in-reply-to:
 references; bh=DmS7FdYMp5UGchZsaVt9uX6m0xLY7jiaKfCuTyPICYE=; b=aatRw2Uf2GQU0K
 b47zloTKMjh1vIUos5+yd7X8lk3fWMwjCdiGjhPF3SWl2F2HuhoatOYa15lkeZboJZuR/c6Ke6tM8
 UY5GWRDWjVUOmVJknTuQVRHgZB8FYTcY/SKGnndtHaE8GMTNFUMzu5Tlu+k30a7oJJc3mcZV0lzW0
 IOsHaDAt5n5xou2EzoxkL17ichkYaifaV7gIan8NSHZDmaEDeUVSbCyCQFAfgMo5JtV3XzHxLPNrh
 dU5pVuNCIk1lmSmY9wmwtz5h89fZiDJ9LkCeTJXRx+6qCDzv+RGPxv7Z086cbdth3cKoGNZqGyM51
 F8KnMhNG/RKY/vmpW7Qg==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Scott Wells <gscottwells@protonmail.com>, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
Date: Fri, 18 Dec 2026 16:13:19 +0530
Message-ID: <cover.1797587418.git.j@gnu.org>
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
fbdev, blanked through sysfs:
https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com

Changes in v5:
- Add the fbcon patch.
- Split the rest into restores and pans, with shorter descriptions, as
  Thomas asked.
- Check oops_in_progress before a hotplug's restore, as
  drm_fb_helper_set_par() did, which v4 dropped.
- End drm_fb_helper_set_par()'s kernel-doc at "when registering the
  driver", as Sashiko's review of v4 found.
- Name 1edf0269f02d, which added atomic pans, in the pans' Fixes: tag.

v4: https://lore.kernel.org/r/87y0a1vbsx.fsf@gnu.org
v3: https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org
v2: https://lore.kernel.org/r/87fqwbit6c.fsf@gnu.org
v1: https://lore.kernel.org/r/875wx7rfwp.fsf@gnu.org

I tested each patch on drm-misc-next, at the base-commit below, in QEMU
with qxl and PROVE_LOCKING, reading each CRTC's active from debugfs.
Closing the device, a hotplug, a switch between text consoles, and a
pan or a mode set of /dev/fb0 light a blanked console's CRTCs in
drm-misc-next and leave them off with the series. With consoles on two
qxl devices, or across a suspend and resume, drm-misc-next can leave
fb0 lit after a blank, and the series turns it off. With the series, a
blank through sysfs of a framebuffer no console is on, as in Scott's
report, lasts across a close too. Not tested: legacy drivers and real
hardware.

One visible change: when a program holding the device blanks /dev/fb0
with FBIOBLANK and dies in graphics mode under VT_PROCESS, the series
turns the display off at its exit, where drm-misc-next leaves it lit.
On both, fbcon then draws nothing there until a newly allocated VT
comes to the front, as reset_vc() doesn't unblank; that vt bug is left
alone here.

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

 drivers/gpu/drm/clients/drm_fbdev_helper.c | 54 ++++++++++++++++++++--
 drivers/video/fbdev/core/fbcon.c           | 12 +++++
 include/drm/clients/drm_fbdev_helper.h     | 12 +++++
 3 files changed, 73 insertions(+), 5 deletions(-)


base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

