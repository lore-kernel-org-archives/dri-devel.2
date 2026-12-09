Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45EC606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 01:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SCMtXUIn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B6F310E47C;
	Wed,  9 Dec 2026 01:46:57 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B46F210E47C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 01:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FP
 dHjhN5jPqzbc6hhoeVDMPd05xrTgYOvDNP21eXieA=; b=SCMtXUInbgE9/vRdJk
 YpNBtXlzzbL/RVD1t6VrFRYrZw9QVXaq5Bp51d/Akgiy8vdgJHB/jCQ2shAkMk5Q
 Zz76H2NjVs6RQC6WDcTAX29B1sCmNSCMmES27R1RNnsrpKr1fq5WJ+diXwHtjn//
 Xux+swKfw1tIicsvAyStuavpI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgBXMJH1shhr4cDMKg--.31001S2;
 Wed, 09 Dec 2026 09:46:30 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] drm/arm/malidp: reject plane source sizes below one pixel
Date: Wed,  9 Dec 2026 09:46:27 +0800
Message-ID: <20261209014628.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgBXMJH1shhr4cDMKg--.31001S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw1xurWUuryftrW5Cr4fGrg_yoW5Zry5pa
 y3AF15ZrWUZ3WfK3s2yw4jvF4fWa1rKFW3KFy5Jr1Ivr45KF4FyryS9ry3GryUJr9xGw4a
 yFnxArs8Xwn0yaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMPfHUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RfKCWsYsveWgAAA3Z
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

malidp_crtc_atomic_check_scaling() computes the upscale factors as

	h_upscale_factor = div_u64((u64)pstate->crtc_w << 32, pstate->src_w);
	v_upscale_factor = div_u64((u64)pstate->crtc_h << 32, pstate->src_h);

where crtc_w/crtc_h are whole pixels and src_w/src_h are 16.16 fixed
point.

Nothing in the atomic check path rejects a zero source size.
drm_atomic_helper_check_plane_state() treats src_w == 0 as a scale factor
of 0 and keeps the plane visible as long as the destination rectangle is
non-empty.  malidp_se_check_scaling() then sees crtc_w != src_w >> 16 and
marks the plane as scaled, so userspace can reach the division above with
src_w == 0 (or src_h == 0) and trigger a divide-by-zero in the kernel.

A non-zero but sub-pixel source size (1 <= src_w <= 0xffff) avoids the
division by zero, but is still broken: the quotient no longer fits in the
u32 upscale factor and is truncated, and the scaling engine is programmed
with input_w = src_w >> 16 = 0.

Reject any plane whose source width or height is below one whole pixel in
malidp_de_plane_check(), next to the existing crtc_w/crtc_h limits, which
covers both cases.  A one-pixel lower bound is enough to keep the scaling
maths well defined; mp->hwdev->min_line_size is not reused because it
constrains the destination size, not the source size.

Userspace submitting a sub-pixel source rectangle now gets -EINVAL instead
of an invalid hardware configuration.

Fixes: 28ce675b7474 ("drm: mali-dp: Add plane upscaling support")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20261206031343.60-1-shxzhaosr@163.com/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Check the integer part of src_w/src_h (src_* >> 16) instead of !src_*,
   so sub-pixel source sizes are rejected too (Sashiko).
 - Fix the Fixes: tag; the division was introduced by the upscaling
   support, not by the initial driver commit (Sashiko).
 - Correct the commit message: the division is crtc_* / src_*, done in
   malidp_crtc_atomic_check_scaling().
 - Compile-tested only (allmodconfig, W=1, no new warnings).

 drivers/gpu/drm/arm/malidp_planes.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d1..a918830 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -542,6 +542,16 @@ static int malidp_de_plane_check(struct drm_plane *plane,
 	    (new_plane_state->crtc_h < mp->hwdev->min_line_size))
 		return -EINVAL;
 
+	/*
+	 * malidp_crtc_atomic_check_scaling() divides crtc_w/crtc_h (as
+	 * U32.32) by the 16.16 src_w/src_h.  A zero source size divides by
+	 * zero.  A sub-pixel one (src_* >> 16 == 0) overflows the u32
+	 * upscale factor and programs a zero-size input layer.  Reject both.
+	 */
+	if (!(new_plane_state->src_w >> 16) ||
+	    !(new_plane_state->src_h >> 16))
+		return -EINVAL;
+
 	/*
 	 * DP550/650 video layers can accept 3 plane formats only if
 	 * fb->pitches[1] == fb->pitches[2] since they don't have a
-- 
2.53.0

