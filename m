Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCD7606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lvy15kY2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 334A410FBD0;
	Tue,  8 Dec 2026 15:43:43 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B71A10E290
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 02:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8a
 45zh7XmdAGN8kxSZaXqYo7fTZofEUV5ikr5XoOSYM=; b=lvy15kY2ilZ2P55HaJ
 Xom+Nw+WzUmpuSrs+2J+2qFA13f337KO3r1UCZxQX7QD8+QQKI+KBsYfdUmDzlV2
 48W5UE/XAag+WfO4038T9cjGKgRntlfJDRvTj/plIsWEA1ct7Em2cMolaQuE9ooe
 FMh+CH+MvAWJTQTScGBMhWTl4=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wAX9RA4dBNrukrfMQ--.21455S2; 
 Sat, 05 Dec 2026 10:17:29 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Inki Dae <inki.dae@samsung.com>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-samsung-soc@vger.kernel.org, stable@vger.kernel.org,
 Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/exynos: reject zero-sized plane destination
Date: Sat,  5 Dec 2026 10:17:27 +0800
Message-ID: <20261205021727.24-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wAX9RA4dBNrukrfMQ--.21455S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFW5JryrWrWxKryDCw43Awb_yoW8XF1fpF
 47CFyayrW5Z3y7JayIya12yrWfWaySkF92gFWfCrZaqFn8try3A34ktF9rCay5JrWxGw12
 yr1DA3sxGryUCF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR189JUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hnKCWsTdDm5sAAA3I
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

exynos_plane_mode_set() computes the scaling ratio as

	exynos_state->h_ratio = (src_w << 16) / crtc_w;
	exynos_state->v_ratio = (src_h << 16) / crtc_h;

crtc_w/crtc_h are taken directly from the userspace atomic plane state.
drm_atomic_plane_check() only bounds them from above (against INT_MAX),
never rejects zero, so a DRM atomic commit with CRTC_W or CRTC_H set to 0
reaches this division and raises a divide error.  The check runs before
exynos_drm_plane_check_size() as well.

Reject a zero destination size in exynos_plane_atomic_check().

Fixes: 3cabaf7ea704 ("drm/exynos: add ratio calculation")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/exynos/exynos_drm_plane.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/exynos/exynos_drm_plane.c
index 020e8c9..285ce08 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
@@ -238,6 +238,13 @@ static int exynos_plane_atomic_check(struct drm_plane *plane,
 	if (!new_plane_state->crtc || !new_plane_state->fb)
 		return 0;
 
+	/*
+	 * A zero destination width/height divides by zero in
+	 * exynos_plane_mode_set(); the DRM core only bounds these from above.
+	 */
+	if (!new_plane_state->crtc_w || !new_plane_state->crtc_h)
+		return -EINVAL;
+
 	/* translate state into exynos_state */
 	exynos_plane_mode_set(exynos_state);
 
-- 
2.53.0

