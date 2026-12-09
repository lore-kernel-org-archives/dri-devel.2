Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CC0606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=k++K4BzS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96A7C10E1A8;
	Wed,  9 Dec 2026 04:22:55 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B353810E127
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 04:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ye
 RAE2XjA8I8T47Wxv0I/AmlZolXGRuDFBCz9wKseUc=; b=k++K4BzSCQX0Y76rez
 IfcUciMUrKP68Pbm2jK3l/wui8fJzka7nFp+Bg372tTrfWiHZIH4om7vxAaS/dge
 AYLJBrwbg0axndSIf+EgVUtX3BEuV5cZX8bSslJAvPuoUj0NeUyzsVB4OrylPESW
 vOdTllMLijzhgWa3YmhNwXZ6A=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgBH+gl_1xhrtuOFKA--.42206S2;
 Wed, 09 Dec 2026 12:22:23 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3] drm/omap: reject one-line planes on interlaced managers
Date: Wed,  9 Dec 2026 12:22:21 +0800
Message-ID: <20261209042221.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgBH+gl_1xhrtuOFKA--.42206S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZr13CryDuFy7Kw4fGFyDZFb_yoWrur15pF
 Wqyas8Wr1DGF4xJ397Z3WqvFWfuanakFWIgFy7Aw1I9a1YvrW3Ar1YqF9xuFy8GrW7Cw10
 qFsrAF9IqFy5AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zibdb5UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gH2NWsY14Gu7AAA3L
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
(crtc_h == 1), which halves to zero, and the scaling code then divides by
out_height, e.g.

	decim_y = DIV_ROUND_UP(DIV_ROUND_UP(height, out_height), maxdownscale);

for a downscaled plane, and the FIR increment computation in
dispc_ovl_set_scaling_common() for an unscaled one.  A DRM master can
trigger this division by zero with a SETPLANE or atomic commit on an
interlaced mode.  The earlier
"out_height == 0 ? height : out_height" fallback runs before the
halving, so it does not help.

Clamping out_height back to one is not a fix: it leaves in_height at
zero for an unscaled plane, so the commit fails after the check has
passed, and it renders two frame lines for a scaled plane.

Reject a destination height below two for interlaced modes in
omap_plane_atomic_check(), so userspace gets -EINVAL at check time.
Since floor(y/2) + floor(h/2) <= floor((y + h)/2), the existing
crtc_y + crtc_h <= vdisplay check then also keeps the halved plane
inside the field window.

Also reject a sub-pixel source size (src_w or src_h below 1 << 16).  The
scanout info truncates those to zero with src_w >> 16, which leaves
in_height or in_width zero after the field halving and would trip the
WARN_ON_ONCE() guard added below.  drm_atomic_helper_check_plane_state()
accepts such sizes, e.g. src_h == 0x8000 with crtc_h == 2, because the
vertical scale is still 1/4.  This check applies to progressive modes as
well, where such planes previously failed later, in the commit path.

The WARN_ON_ONCE() is now only an internal invariant check and cannot be
reached from userspace.  Planes rejected here returned -EINVAL from
dispc_ovl_calc_scaling() at commit time before this change; the failure is
now reported from atomic_check, which is where DRM expects invalid
configurations to be caught.

Fixes: 80c397120fd2 ("OMAP: DSS2: DISPC")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258107@kernel.org/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Also reject sub-pixel source sizes.  src_w/src_h below 1 << 16 are
   truncated to zero in the scanout info and would make the new
   WARN_ON_ONCE() guard reachable from userspace, as pointed out by
   Sashiko.
v2: https://lore.kernel.org/all/20261209034517.18-1-shxzhaosr@163.com/
v1: https://lore.kernel.org/all/20261206031358.80-1-shxzhaosr@163.com/

 drivers/gpu/drm/omapdrm/dss/dispc.c  |  3 +++
 drivers/gpu/drm/omapdrm/omap_plane.c | 16 ++++++++++++++++
 2 files changed, 19 insertions(+)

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
index e3f6004..7852676 100644
--- a/drivers/gpu/drm/omapdrm/omap_plane.c
+++ b/drivers/gpu/drm/omapdrm/omap_plane.c
@@ -267,6 +267,22 @@ static int omap_plane_atomic_check(struct drm_plane *plane,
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
+	/*
+	 * A sub-pixel source size truncates to zero in the scanout info
+	 * (src_w >> 16), which the scaler setup cannot handle.
+	 */
+	if (new_plane_state->src_w < (1 << 16) ||
+	    new_plane_state->src_h < (1 << 16))
+		return -EINVAL;
+
 	/* Make sure dimensions are within bounds. */
 	if (new_plane_state->src_h > max_height || new_plane_state->crtc_h > height)
 		return -EINVAL;
-- 
2.53.0

