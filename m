Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11459606A320
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 03:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DEkpPVTb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4725810E17F;
	Wed,  9 Dec 2026 03:45:49 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B6D810E17F
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 03:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KV
 cyyuJMtDJ0X8cQGaX6famyBrzQAwheNvEQ6AmGZN4=; b=DEkpPVTbgWkN8he3Nc
 FKI6ZwtCCTyRIEIY9iFb21vrzDJ0PPSssNywwUdwSFgwayaCN4UeyT1YuQu6lbAF
 VdJE7y8Nm08iiGE2yfjxYX1rd6sr43NWKUyvkoy7oWAa/p3xEnUXupZO/CdkWiVM
 yr6E6T6g14GcNpS8m3uaHjktA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id
 _____wDnh0XOzhhrBlfKOQ--.25250S2; 
 Wed, 09 Dec 2026 11:45:19 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/omap: reject one-line planes on interlaced managers
Date: Wed,  9 Dec 2026 11:45:17 +0800
Message-ID: <20261209034517.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wDnh0XOzhhrBlfKOQ--.25250S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr13CryDuw4fCFW8Jr4xZwb_yoW5Kw45pr
 WDKa4DWF1DJFs2yrZ7X3Z0vFW3uwsakFW0gry7Cwn2ka1YvrW3Ary5tFZxCFykGrW7Cw4I
 qF17AasxX3W5AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_D7aUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RHIB2sYztEC5AAA35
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For an interlaced manager, dispc_ovl_setup_common() converts the
destination to field lines by halving it:

	if (ilace) {
		if (fieldmode)
			in_height /= 2;
		pos_y /= 2;
		out_height /= 2;
	}

omap_plane_atomic_check() accepts a destination height of one
(crtc_h == 1), which halves to zero.  The scaling code then divides by
out_height, e.g.

	decim_y = DIV_ROUND_UP(DIV_ROUND_UP(height, out_height), maxdownscale);

for a downscaled plane, and the FIR increment computation in
dispc_ovl_set_scaling_common() for an unscaled one (where both heights
become zero).  A DRM master can trigger this division by zero with a
SETPLANE or atomic commit on an interlaced mode.  The earlier
"out_height == 0 ? height : out_height" fallback runs before the
halving, so it does not help.

Clamping out_height back to one is not a fix: it leaves in_height at
zero for an unscaled plane, so the commit fails after the check has
passed, it renders two frame lines for a scaled plane, and on an
interlaced mode with an odd vdisplay it can place the plane past the
active field window.

Reject a destination height below two for interlaced modes in
omap_plane_atomic_check(), so userspace gets -EINVAL at check time.
Since floor(y/2) + floor(h/2) <= floor((y + h)/2), the existing
crtc_y + crtc_h <= vdisplay check then also keeps the halved plane
inside the field window.  Also add a WARN_ON_ONCE() guard in
dispc_ovl_setup_common() in case either height still ends up zero
after the halving.

Fixes: 80c397120fd2 ("OMAP: DSS2: DISPC")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Reject crtc_h < 2 for interlaced modes in omap_plane_atomic_check()
   instead of clamping out_height, which left the plane accepted by the
   atomic check but rejected at commit time or silently misprogrammed.
 - Use WARN_ON_ONCE() for the remaining zero-height guard in dispc.
 - Add Fixes: 80c397120fd2, which introduced both the halving and the
   divisions by out_height.
v1: https://lore.kernel.org/all/20261206031358.80-1-shxzhaosr@163.com/

 drivers/gpu/drm/omapdrm/dss/dispc.c  | 3 +++
 drivers/gpu/drm/omapdrm/omap_plane.c | 8 ++++++++
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/dss/dispc.c b/drivers/gpu/drm/omapdrm/dss/dispc.c
index 2a23b4c..29a1a03 100644
--- a/drivers/gpu/drm/omapdrm/dss/dispc.c
+++ b/drivers/gpu/drm/omapdrm/dss/dispc.c
@@ -2625,6 +2625,9 @@ static int dispc_ovl_setup_common(struct dispc_device *dispc,
 			pos_y /= 2;
 			out_height /= 2;
 
+			if (WARN_ON_ONCE(!in_height || !out_height))
+				return -EINVAL;
+
 			DSSDBG("adjusting for ilace: height %d, pos_y %d, out_height %d\n",
 				in_height, pos_y, out_height);
 		}
diff --git a/drivers/gpu/drm/omapdrm/omap_plane.c b/drivers/gpu/drm/omapdrm/omap_plane.c
index e3f6004..4d342b7 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -267,6 +267,14 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
 	if (new_plane_state->crtc_y + new_plane_state->crtc_h > crtc_state->adjusted_mode.vdisplay)
 		return -EINVAL;
 
+	/*
+	 * An interlaced manager splits the destination into two fields, so a
+	 * one-line plane would leave an empty field and divide by zero later.
+	 */
+	if ((crtc_state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE) &&
+	    new_plane_state->crtc_h < 2)
+		return -EINVAL;
+
 	/* Make sure dimensions are within bounds. */
 	if (new_plane_state->src_h > max_height || new_plane_state->crtc_h > height)
 		return -EINVAL;
-- 
2.53.0

