Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F24D606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=g99DCOmM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 680E010FBFA;
	Tue,  8 Dec 2026 15:43:59 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82F3E10E0C7
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 03:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=WG
 8qnVVOow7SKiNDVYNJi5keCV2c0jLTXBrE2BNz674=; b=g99DCOmMj1cipsaJOS
 OC6tbDIu0ZQck5tpS7b+j5ufZNgR/bpV3+/uh9i7o8apEjTjjOmHqbxCYcuwcLJl
 RSSVNnKpshl8sMw+HiMEIPKz+42JZ5Wp6M1O+MrLnY3RtLNiicddYjP688VA1dyC
 YSwtTIiglYofKjXCTnEYESFIo=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wD3v8Do0hRr2GrSMA--.31851S2; 
 Sun, 06 Dec 2026 11:13:45 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/malidp: reject zero-sized source rectangle
Date: Sun,  6 Dec 2026 11:13:43 +0800
Message-ID: <20261206031343.60-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3v8Do0hRr2GrSMA--.31851S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJry3tr47Cr4fCw18Kw4xCrg_yoW8Ww45pa
 17CrykZry8u3WDK3s7Aa1qqFW5uaySgFW3KFy5Jw1Sqw45Kry7twnaka43W3y3JrZrCw1a
 yF1DArn8XrZ0yF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pitkZ_UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QnODWsU0unlRQAA3D
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

malidp_crtc_atomic_check() converts the source size to U32.32 and divides
the destination size by it:

	h_upscale_factor = div_u64((u64)pstate->crtc_w << 32, pstate->src_w);
	v_upscale_factor = div_u64((u64)pstate->crtc_h << 32, pstate->src_h);

src_w/src_h come straight from the userspace atomic plane state.
malidp_de_plane_check() validates crtc_w/crtc_h but not src_w/src_h, and
drm_atomic_plane_check() only bounds the source rectangle from above, so a
DRM atomic commit with SRC_W or SRC_H set to 0 reaches this division and
raises a divide error.

Reject a zero source size in malidp_de_plane_check().

Fixes: ad49f8602fe8 ("drm/arm: Add support for Mali Display Processors")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/arm/malidp_planes.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d1..8673fa5 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -542,6 +542,14 @@ static int malidp_de_plane_check(struct drm_plane *plane,
 	    (new_plane_state->crtc_h < mp->hwdev->min_line_size))
 		return -EINVAL;
 
+	/*
+	 * malidp_crtc_atomic_check() divides crtc_w/crtc_h by src_w/src_h, so a
+	 * zero source rectangle would be a divide by zero.  The core only bounds
+	 * src_w/src_h from above.
+	 */
+	if (!new_plane_state->src_w || !new_plane_state->src_h)
+		return -EINVAL;
+
 	/*
 	 * DP550/650 video layers can accept 3 plane formats only if
 	 * fb->pitches[1] == fb->pitches[2] since they don't have a
-- 
2.53.0

