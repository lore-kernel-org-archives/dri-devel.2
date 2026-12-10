Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC43606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/RkLGG6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F06B10E824;
	Thu, 10 Dec 2026 00:28:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F8D010ED05
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:28:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7C0FF6119D;
 Thu, 10 Dec 2026 00:28:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796862512;
 b=xNLBEDImVv/RByTtT/VpQBFS9ts/tyMT0ofdf49mW0uSBtyU/t3G/cxkzFeLR6PRXDQ9
 KLMXP+FwaeoE4gBfpTvlV2ma5z38q36GMdlCo6AXkCLb6c9rzzBUHFbAdl6iPfMYdSwkF
 wwWYmpZKeFvJe9+T8X0Cwz/5h4TLI0Ol4lJym3WwNiM/2qGMISFPjiTM59pXDWKyrEzFm
 QtD/rVWHyeBhtMmq9R8IDcJ/uO0OzuuJ6jQ5UJsypDiIVKR40dE45MHwI6QmTnt6jTP/0
 xExSMf0Ouj9YUpzakjl4babhRbO8CkwSK2R8CLQxSswuLkFMNULqSwXshiIqdILkpgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796862512;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=N6BHPAp0/Vn4JeqBReCuIjhjI1ttCzjAQ43EeUeGxMo=;
 b=ZBSz4gesji926rJqcPbXg0ZXLTmas2MT+U2S8Y3lH0fg4cI8h2TVRY5sJtmGcMMUuhRx
 KXFtlHoeL38MnE+gXBzQmDfkxBdZD6BQ4p+WIqSZj5mYvUByCnqmUgv2zSh8Hz8xG+HbS
 l7frryBSYJUD4ySb+i7cu6Tfx1Gy9WTIHUBxYigQip9apUSg900/w4m15SGAvRVbzizGt
 VQn6wrwNa4XPA7qGgIgG+b1aviyohE/glEOFUkJvhreV1sRJYTINWoA4a1tk9+20We0BP
 JhNusam91T7+N2SZGT1k4PEFdzspGbq9IDs8BBHmLDwk0aO1YuzkAcx2s+y5wRreIFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id A44F11F00936;
 Thu, 10 Dec 2026 00:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796862512;
 bh=N6BHPAp0/Vn4JeqBReCuIjhjI1ttCzjAQ43EeUeGxMo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=e/RkLGG6/qyKAC/OHHN6gTJ3B9uKrWcdtZnC50EeOLb4Z1IBYyHLwhBl9Zrhp82BO
 CjoTvWTzJJYLyr2coCWQZN6ZLtF9zKzb/nsxscmDVDi3WkSW5gyT+4xG6F1YfSwcJB
 GKMU4vJH69JoYmOu2wivoph+yCczlFNMfaoRJ/LS5ZZSn1AhfJnLyE9mBDKdRg4rj9
 YRCsKSo+O9gci7iIpFkE333C3+ObtS80E9OCJL3Ul3phqtVPibIGsVW4n+95ygMVY9
 RK2U1AEvTYtLrVR69D/rvENu5DZSLeMXE8B6PbCcZ8iwQxtTN7Uaot8fcZvtPqBZf/
 aFVfr5ZBsCwhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3274D51C98;
 Thu, 10 Dec 2026 00:28:31 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 18:28:27 -0600
Subject: [PATCH 1/2] drm/panel: chipwealth-ch13726a: Drop 120hz mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-ch13726a-drop-120-v1-1-955aa0fdfef5@gmail.com>
References: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
In-Reply-To: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796862510; l=1097;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=0GWrCVbwwYoHI3YYEBPBXTYsfYvKfqEYpPaKkMbUPJs=;
 b=JvUw8fsWzPCrPiZ2BgJyLoHYqSMGbYYea0CbgU0mwmGK5uR89ZcJGcxRGoYWUCN6n8K2rI9P4
 kYmreKZcLcKCKwjp9ofGxO8fJ6AaaJStUs6AfEy9jbEmBwfTn4tifEq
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

The mode displays with incorrect colors and no proper fix has been
found.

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
2.56.0


