Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD2E606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 07:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fjM+VQu7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EE6D10E0D1;
	Thu, 24 Dec 2026 07:36:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 611E910E112
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 07:36:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31F4143EE8;
 Thu, 24 Dec 2026 07:36:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798097787;
 b=lXE7PzGqjNsJ3CvCwTySHkhlOz/OzB9Bwc2MFj7hOuPBC0yZOFjErS6INxiN1H/t5mRt
 1dB1YdlPUz0vvhVNuvTCc8gXYPPybS4eofJISeTJZcNERpoJ6ZVmx4koAHhfEVdNu7mpd
 W+otCDNbFnGGaHY5AlYJqbXVS3EDsQuXJx+/RDBES7uNy+rS17EX8yzJ633eugZgBMfkq
 OKgg+xohWaIds9PHq+SAEueNtqrETXHgof9rCvwTWEmc85BCXjww70pDMLVrekLztxfFy
 sbUOdIjM/4OTZ37GT+PyBEdXj/hF/65nJSW8dVOOcQmZk8GRlmJf4vl1ochU/tEoy3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798097787;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=MQh2ZpvRZ80H4L7evKC5hn6dnpZZVqIYCudTYG3PcHA=;
 b=mlWk6q1xbPOYGYUeA2EBctABAbZ3QYjj1yTfeja3lZXqtKSGbJR7AyaKUPvf67P45DWf
 +cwrDFcnVzKEiAEbM2RV+ZFc/TR1e6kMfQWmo19zSADmmhy2S0tDdAqmeOaem+3hOO5N1
 Q3T4ywY2W6jgIu7rvAz1Q9JxQ3gx3bkfOEAuLqNL5HOR0DmTVPKNT6BWdiVzeuw/kBRSt
 vr7MB6HYl3Zezala4k98DyZayhd4NMSSwUuvh+9Hebg/f6DDiZGNWEsXeMxBD20N2jw5m
 9CemeFk2lKnRdsdx4AxDIeT4PJzpfxc+pHr/vWAMopDourNDNZS0pXFjSIPF08xozdQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 97BD01F000DC;
 Thu, 24 Dec 2026 07:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798097787;
 bh=MQh2ZpvRZ80H4L7evKC5hn6dnpZZVqIYCudTYG3PcHA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=fjM+VQu7GQlRBlxxGK+1kEma0DMcK0JXybPVJmF/Cjkr6WdDZ3PrYC1FyfZ7XLjpR
 dCt262nBcKvc//jVrgTBOfxN3IDKrW6I3f39VRlZsa7dmiEljDnB/r/Z78BI6msZbr
 3n+zAcTQNKakKNYRTol9/IxVLK03YtptGrjZ5/CU5wTvnkAi5lFtYwmPVlV3mFpanm
 UcnQVIIaZykEhqLUJKG57D4BxQ598sAoNkugT2cQA/ZaxItYggbLrLnwcV7D0elBbN
 ZWaXzPhywLcBezXxpX9aIuYapLEAGcfpDhjDjAUhyfqYHrupVdP7oCOmnLu2lYKFxs
 lL3InryF+E3cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 27A81573E1;
 Thu, 24 Dec 2026 07:36:26 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Thu, 24 Dec 2026 01:36:18 -0600
Subject: [PATCH v2 2/2] drm/panel: chipwealth-ch13726a: Switch to command mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-ch13726a-drop-120-v2-2-1dc3e4863b8f@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097784; l=1470;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=W5EG7jdabTtMnvPKw/UNYjO7g6RSq/GoLbnoEmBZYPo=;
 b=vzlFA2Zx7c3lI0skldkNqcoqo+U2PiVtEUrNGbCXP0Hd248fb+tL2axZYMqi2KmOKJALmnuAd
 w9iaBSxesrHD8tGwaGg8H5BwzEXsTjEq/98KWDUDt3O3hmmRWehK5EL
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

Video mode was used to support the 120 hz mode. Since that doesn't work
properly and has been dropped, switch to command mode which works as
expected on the 60 hz mode. Also enable gram and set tear on in the init
sequence, which is necessary for cmd mode.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
index 3d13f257c4456..24c67aaa9471b 100644
--- a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
+++ b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
@@ -65,7 +65,9 @@ static int ch13726a_on(struct ch13726a_panel *ctx)
 	ctx->dsi->mode_flags |= MIPI_DSI_MODE_LPM;
 
 	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xf0, 0x50);
-	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x00);
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x11);
+
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
 
 	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
@@ -268,8 +270,7 @@ static int ch13726a_probe(struct mipi_dsi_device *dsi)
 
 	dsi->lanes = 4;
 	dsi->format = MIPI_DSI_FMT_RGB888;
-	dsi->mode_flags = MIPI_DSI_MODE_VIDEO |
-			  MIPI_DSI_CLOCK_NON_CONTINUOUS;
+	dsi->mode_flags = MIPI_DSI_CLOCK_NON_CONTINUOUS;
 
 	ctx->panel.prepare_prev_first = true;
 

-- 
2.56.1


