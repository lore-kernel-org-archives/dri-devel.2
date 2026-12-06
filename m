Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED2C606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QOTjVMQ/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 246BE10FBBD;
	Tue,  8 Dec 2026 15:43:29 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27E0510E316
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:30:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=np
 EuSUMSrjzh89PJ1whczHZIDV3XXTzt5/fAdFM7Pt4=; b=QOTjVMQ/uGz7VD7qXk
 OGwfjG1dqaP17ggWo9rfrCK1yRIasmg3sUOuZGWbYtoEZF8bAGsFi5HLMK+MABoY
 NeLuQ0TAEwMfmW+hDYK6/YwnqqKp8IQAytJL/t+NW2EfIhr3qreYoHr+V43BGE/h
 cQKdzjzjgBJ+woluX9h3Y3IHg=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3nx7w8hRritHTMg--.61012S2; 
 Sun, 06 Dec 2026 13:30:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-sunxi@lists.linux.dev,
 stable@vger.kernel.org, Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v3] drm/sun4i: reject zero-sized layer
Date: Sun,  6 Dec 2026 13:30:23 +0800
Message-ID: <20261206053023.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205023430.19-1-shxzhaosr@163.com>
References: <20261205023430.19-1-shxzhaosr@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3nx7w8hRritHTMg--.61012S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF1UKw48CrW5Ww4xJrW3GFg_yoW8Ar4kpr
 Z3CFyF9F1kJF1Ygrs7Aa4jqrn8Ga18Wrn7G34DAFs3Jrn8tFyFgryUKa43Kry5GrZ3Jw47
 tw1UCr98KasIkaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pi7GYPUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hHYF2sU8vFo8gAA3W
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

sun4i_frontend_update_coord(), reached through the frontend path, computes
the scaler factors as

	(luma_width << 16) / state->crtc_w
	(luma_height << 16) / state->crtc_h

state->crtc_w/crtc_h are the userspace atomic plane destination size.  The
DRM core only bounds them from above, and nothing in the sun4i backend
rejects zero, so a commit with a zero destination size divides by zero.

Reject zero-sized layers in sun4i_backend_plane_is_supported().

Fixes: 96180dde23b7 ("drm/sun4i: backend: Add a custom atomic_check for the frontend")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Point the Fixes tag at 96180dde23b7, which wired the frontend into the
   atomic check path and made sun4i_frontend_update_coord() reachable from
   an atomic commit, instead of dd0421f47505, which only added the
   frontend driver.  Suggested by Sashiko.

 drivers/gpu/drm/sun4i/sun4i_backend.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/sun4i/sun4i_backend.c b/drivers/gpu/drm/sun4i/sun4i_backend.c
index f01ab79..0b6505d 100644
--- a/drivers/gpu/drm/sun4i/sun4i_backend.c
+++ b/drivers/gpu/drm/sun4i/sun4i_backend.c
@@ -442,6 +442,13 @@ static bool sun4i_backend_plane_uses_frontend(struct drm_plane_state *state)
 static bool sun4i_backend_plane_is_supported(struct drm_plane_state *state,
 					     bool *uses_frontend)
 {
+	/*
+	 * sun4i_frontend_update_coord() divides by crtc_w/crtc_h, and the DRM
+	 * core does not reject a zero destination size.
+	 */
+	if (!state->crtc_w || !state->crtc_h)
+		return false;
+
 	if (sun4i_backend_plane_uses_frontend(state)) {
 		*uses_frontend = true;
 		return true;
-- 
2.53.0

