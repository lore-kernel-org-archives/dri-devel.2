Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B54606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mez7206E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CED9B10E35C;
	Mon, 28 Dec 2026 12:42:10 +0000 (UTC)
Received: from mail-lf1-f68.google.com (mail-lf1-f68.google.com
 [209.85.167.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC27810E35C
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:42:04 +0000 (UTC)
Received: by mail-lf1-f68.google.com with SMTP id
 2adb3069b0e04-5c74124660bso344309e87.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 04:42:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461723; cv=none;
 d=google.com; s=arc-20260327;
 b=lHVwyzvZDHymDzT+1PJHzK/voE/OHYXJ3wMeRMyAMlJGtUVR6f0MlwLzLnIREYN3e4
 WT6I2CG1BVC72zsmoOMHVyo9ZJVCxNMfzPR6qGEwk+Y79cNi8ZsVfHKA1lJaSDPkBdrA
 tVu/dtwFQySiF6m4AhJyPEzasAyyYfjhWo99GEfHxAyTV4fv6JIeEveBCQ40V70mJAnQ
 4Glc5glaxQpA6C+nluQVbVUxti90ggWMzSpfr6+Siqr3916aiN+yElNeRQ3YdAdvG5d3
 0O20LMJ0oEdTfG0tKo/OxGp8MXpjRCvUyA7PQowZpsFhehHdLdx8GQLRztR17U9j5Jd8
 AxjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
 bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
 fh=FlHeQOrxLcfcIuBSP2IHNIU43As1e23O+xy3ZQWKKpY=;
 b=QkXUKAGwNTCunz6SNg/7jM05HuMKhKYVIJtvcP4OkCIrkeg7JlPSUYGzrS7EgfMMlx
 CBxlU+0hqTSgACBP64MoA+XuqweFg4N1+T1BEYlw/dxgpDuxT3DVFz7x1pLjcBcfMMHB
 VgQ44ZVAEGFN4k+671Uccolw7izDFWx7BGWjl93n/Y9sPuDaKCG87L277gkFlY5Rr2Zl
 YKtDYJAVBVt1CKrzgIg8Had2e8mzT2x687Hp6Dd//SmL4YUWCPaZb2YHjSxrCmHTEu14
 01pHPY1OgmZGUPFIQ+wW/IMTYLQAxg68Gn4piE+M4/OR3szvJdkFm4JyO0aOjz6um5yP
 b/yw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461723; x=1799066523; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
 b=mez7206Ej5tUn6HDeznSGOCrITV3UIH5PIAuN7nCK2PXZrP/Hzq8wX7+/l7ZE2e5/h
 k/BnPmMk49INk4ktF7aBXDO8fgeQVfwsig4yQv7v6jlloqFMs+Ojqw9xD/zGUMX7DGmJ
 SKFIDsEE0+yPANjlIfLIy+6OdTcgKYiaURBrvWpm+WB6BHuNUoYfEZrWHh3gq6FbX2zP
 ztMpQWxXVDjhlMDL2OwEMLBg9hh6PDfpUqUdBkjP4SWoldXxlkqyJVzjXue88f/nMARl
 xyPa6ZGG+LW7d43B//nHm6OZ4npjIucdgRGtGIR3U6pNMKykhAbufiFrvpEsioJK7Ozq
 i6YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461723; x=1799066523;
 h=content-type:cc:to:subject:message-id:date:mime-version:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=eef4i340wJyUs6DxTuq8YtjbIB3HGdLUPRmF0RrXsO4=;
 b=FCPShFDxCq353WH2wQOG+C2sA6hhmpXW8IAmzDrKO7Q3w8hsX1aiBbhxeS/bgwecij
 VFLgwGnkGFwvO/zbAXVcPb4IZw0bQLpbL5ZMs7ffQxcKqJlTym79HWWF1umjIJixBxB+
 uyNJuVBlQlHnButaoSgbcd6SsX+auryyVJEOP+BjhmvrQssuMgJ0MJQBSyYQeYLg0lxR
 aPXKB0LDsbAkesKMx4xXXSh8Ck2H7nPVVGhA9D4ap6ONJMmERBB4hBGqHm4GPFk0Ok5y
 UGxSBnJKp2N+ZKjISrAKO4DxR6AxybelLQXNM5q2yhgeEH5XHejxPM9ExZvNPn59PMzV
 6tiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH5aX7wm5yMHrQkYo3sZKBm7tVrc929hz3LXI1zjXVUZXuGQ4VvF0zyDr156iaHXm9hhXEYCWB6bR0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHH5K9B9warnLnlMiux93syhX1/cnCtA9vURL40yz0c/ipTgA2u
 afsmgnS2mdz/NauMFFNQE4w98MLn1GCS0E35UN0nkIlS225+eb79ju+LC/GBxDmrY4mM8jiQ6bO
 vLZNl84JLzNbOfjY0GBwfBx5/XvB5iUk=
X-Gm-Gg: AZFdTZcoKP4pdiL0Lj0wpWKCie1ss/r7RHwxZHrih8s9kvgu8wecF7BPwh8e5uf4Xx9
 kSRgpn4F4a1Y3dHnO+85dMgkiquKiAv80fPD1eiCr5XNUDcv1gDSbsL6WvkY5qqCk5x+Qx5pQrd
 etzT3d+Q1zj94d/DS5ci0Qt6rOvjnOjK5s+Opa+fsjRND83Zu1TXcfFY4kgx1j1uX4cRC4dPY88
 lOI7eV+3KXHTjyubMxSZL3+6R/9gSyMpoJrDGPh1/B6VgM4Fa68xHi3PByaGmYfTSZ0JB4OZLgi
 ydBi5iggIS3PICDBiFntWL+eZCgfdCadnDclLV049bBUrAGwU0JAWy7rXcfroV92Q/3Mn0AOY67
 1530gqIzf4tEApbt9NSv+zhPzB1uDq2CSNx+1q35SQjS6AR8oFJ3ITUQINd5gNHyOlURdoz72rG
 Or+CkFTTOC4bc6fg==
X-Received: by 2002:a05:6512:1106:b0:5c5:9f56:dd99 with SMTP id
 2adb3069b0e04-5c59f56de8cmr4516603e87.3.1798461722727; Mon, 28 Dec 2026
 04:42:02 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:42:01 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:42:01 -0800
X-Gm-Features: Aa3M54rfOO8SBj6kEgqU30bRxKTd9Saei0bEEjil1E4zOB-fQQnQTtYYi4oko1Y
Message-ID: <CAKoTxXMOZPVn=-gfwvQ8Qh9eTG=1F0yrXmUmqBWkW6qFG91QYA@mail.gmail.com>
Subject: [PATCH] drm/imx/dc: use clipped framebuffer address
To: Liu Ying <victor.liu@nxp.com>, Frank Li <Frank.Li@nxp.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, Fabio Estevam <festevam@gmail.com>,
 imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dc_plane_atomic_check() calls drm_atomic_helper_check_plane_state(), and
the update path already uses the clipped source width and height.  The
framebuffer address is still calculated from the unclipped source
position, so the alignment check and the programmed base address do not
match the visible rectangle.

Use drm_fb_dma_get_gem_clipped_addr() in both places.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/dc/dc-plane.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/imx/dc/dc-plane.c
b/drivers/gpu/drm/imx/dc/dc-plane.c
index 62dd0576fadc..35eb5039f5ac 100644
--- a/drivers/gpu/drm/imx/dc/dc-plane.c
+++ b/drivers/gpu/drm/imx/dc/dc-plane.c
@@ -65,7 +65,7 @@ static int
dc_plane_check_max_source_resolution(struct drm_plane_state *state)
 static int dc_plane_check_fb(struct drm_plane_state *state)
 {
 	struct drm_framebuffer *fb = state->fb;
-	dma_addr_t baseaddr = drm_fb_dma_get_gem_addr(fb, state, 0);
+	dma_addr_t baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, state, 0);

 	/* base address alignment */
 	if (baseaddr & 0x3) {
@@ -146,7 +146,7 @@ dc_plane_atomic_update(struct drm_plane *plane,
struct drm_atomic_commit *state)
 	src_w = drm_rect_width(&new_state->src) >> 16;
 	src_h = drm_rect_height(&new_state->src) >> 16;

-	baseaddr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	baseaddr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);

 	fu_ops = dc_fu_get_ops(dplane->fu);

-- 
2.98.0
