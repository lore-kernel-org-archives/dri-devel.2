Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF04606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y9EPGiTp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8233210E66E;
	Thu, 24 Dec 2026 07:36:46 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 593EC10E0D1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 07:36:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E3A5F401BD;
 Thu, 24 Dec 2026 07:36:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798097786;
 b=No50UG9yBHVgfNm55kfETIIn5nXRsY7jbm4VCsd1TveVERu6EtFi0ep4jYGCYVe7FDm3
 J92xTMLyyGAtusmOmLfxgFX3uXbDzGwwllSML12t/CGL/1ihr0KXaG2YG1kq2sB+PqSdJ
 7ac4RBUtGXnyrRHogBsUj0N4dMiBJVDeXcPUbqkiZGLW3wXWEjhKaQDCAMDcF57gO0qfR
 g3KtjqRJ38NYPAnT8+FLBHz1z9FWL9lXMvPZfVmdDQYvb1XNDVgtxQ/NAYVGGtQKcUqMn
 spQtdGJ+5IH45aVfa7jE9SWThApQgkUtaSdm6oqdrWUNI3581oaHwpHX8F4wRHs5gYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798097786;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=nS2MaKaNf8z35o1+JnliG8KUQUL//rblAA+dx9/WOBA=;
 b=0//VfbaTisT1BySepwqJ8tzGcDa27Osl+K8L52NJZEOxx11Pp38L0ocdBLN6wgULRFFQ
 Wxf5KB579J1GT8Y/4ab1t5CaJPXqTsWQmuPsU6cPbR4McFYFpIqyCKSpAVr4bLz1Gf3F1
 8IAfT2hbQUnRZn36ez0eu6osNn5kvebvP4CwOGmC9XNowpjS+Mssa6V2ZPvtJS5sd+xjN
 BNuu13m98C0X2/xERpIvLVeq/yR3mUwLTKI/CP1NXmPjRr7ZPa64WaEcrr8jh+p7te5vX
 zQw3HQefjbnLxVRaiqAD0lErXJMXYyexOXKAsB12L7SADxUDG6lXNGd3RCGnYYO4Glw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5BE691F000DA;
 Thu, 24 Dec 2026 07:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798097786;
 bh=nS2MaKaNf8z35o1+JnliG8KUQUL//rblAA+dx9/WOBA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Y9EPGiTp+iKqpNc4IVkOP1FxSOgV5/fh3vQ+7VBVb/OQS15T85qsm1F1/I0/FFmMz
 suIVKL/b7Aa/HlQowFMLw/ifUgSIamWfSSaUArnTUVx8cm+KFGzSkgYtEtFCSfMc0s
 Dr1dOlyBYe49PUOTq5PYozQ7xVFkwKA5rGeP2leWZqi2MR3N9d11r32F8f4HUmrcsY
 QJCGZyvNUd53BwH9IrKyk8jsf6csXBnyrxf7evs4iLgTUc325CBMmvvBUv7ted1gmU
 P7acTUvl4ukWGlyyodUZFQJu/Y9om/J67iHmGI/SIthnMd9PhmTOYpSgmgCmCYjCc7
 0Qb6ckyh6YJEQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DE791573D4;
 Thu, 24 Dec 2026 07:36:25 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 01:36:17 -0600
Subject: [PATCH v2 1/2] drm/panel: chipwealth-ch13726a: Drop 120hz mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-ch13726a-drop-120-v2-1-1dc3e4863b8f@gmail.com>
References: <20261224-ch13726a-drop-120-v2-0-1dc3e4863b8f@gmail.com>
In-Reply-To: <20261224-ch13726a-drop-120-v2-0-1dc3e4863b8f@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Teguh Sobirin <teguh@sobir.in>
Cc: dri-devel@lists.freedesktop.org, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097784; l=1187;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=pnUuALn/bWsHaKP41Np5Zqnu3f/bNJZc5XlM1LekhgM=;
 b=X0RhSGOTZD51CPxsOwqD0nF8cLs14m0aUJrxaEY9C/BSR0iOnh91Cg1hg+gTEtZZL58SthEOh
 Q2ZRM3GcsEzDftL9+wV6g2VvalcuktoTdh6ACBf8Wc2cRdNc/GQxMdm
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

The mode displays with incorrect colors and no proper fix has been
found.

Fixes: 3ee01b8647b5 ("drm/panel: Add panel driver for ChipWealth CH13726A based panels")
Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
index e72636919d5aa..3d13f257c4456 100644
--- a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
+++ b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
@@ -126,18 +126,6 @@ static int ch13726a_unprepare(struct drm_panel *panel)
 }
 
 static const struct drm_display_mode thor_bottom_modes[] = {
-	{
-		/* 120Hz */
-		.clock = (1080 + 28 + 4 + 36) * (1240 + 16 + 4 + 8) * 120 / 1000,
-		.hdisplay = 1080,
-		.hsync_start = 1080 + 28,
-		.hsync_end = 1080 + 28 + 4,
-		.htotal = 1080 + 28 + 4 + 36,
-		.vdisplay = 1240,
-		.vsync_start = 1240 + 16,
-		.vsync_end = 1240 + 16 + 4,
-		.vtotal = 1240 + 16 + 4 + 8,
-	},
 	{
 		/* 60Hz */
 		.clock = (1080 + 28 + 4 + 36) * (1240 + 16 + 4 + 8) * 60 / 1000,

-- 
2.56.1


