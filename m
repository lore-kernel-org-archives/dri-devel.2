Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AB6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfvXR6+C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36153112768;
	Thu, 10 Dec 2026 00:28:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65DD610E824
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:28:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A4B8461CA7;
 Thu, 10 Dec 2026 00:28:32 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796862512;
 b=g0i9r0SRih1theXBE36oqqkodnTY7RmKxnQoOFQwGQnBjhT4Wsu3gJ0Lp72OtCO+LdlT
 xCtm1bLNvvuEAi8/mImZAfIJU0YTZhTZq5daHIGwv4/v3xs22hEcAPUHLi170UUIq6zic
 1WaFmd3kgKIjRNT49CYm1Phk47dIE5vsvrhc2W7UCgXWY2V4fJ9NqDkhkzHFC20oLjx4Z
 DMgBfLTfdiHkUlNLnNxTbBc5kLHFtWI2Z2/TFZt7XIk7dbzJVs/V6ztJPfFf6nIwaVcXs
 sl1Txy8wqCqqAUY2J47UacfiAXO/EBu0qn+XHTqNKEpcQL+2yOGSIl7MW6qSGoYfXvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796862512;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Uf6f5e+pvw+UrNE/DUonLlABEfSDhorzmsWdRMPJC6A=;
 b=2rhgbdyt9CvDfOl2vvpSmRQli2D8PNggSmCD0VRXaFDkZE9OPmKYenUHQwmCGkeP1cxu
 rizDrTfMjhz9y0GP5HQk94+Q4Yjoemcuyoo9eL1xoPfDq4uqUhDltgFHNmkc8BNi48lR/
 HkV5K446O6SMV1Z1uGdfJvYsYeMdwmm3XHa0MIT0S5slLi1KWdCurlgbYQ43Iy3aBjoqr
 SXQvoiK4b/fA2zFnQ0n+HMLczWBhaVgAiWeOK/UIdSrITen3u0vhksmdWyzYUl2zRWyG0
 qLjjWGy/Vj7yFWXFeCG0ptCHcit6J7NCcWDqZRP9xNZsV1c6xBDyCAlnUHQ+DKeUmNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D8EC71F00A04;
 Thu, 10 Dec 2026 00:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796862512;
 bh=Uf6f5e+pvw+UrNE/DUonLlABEfSDhorzmsWdRMPJC6A=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=kfvXR6+Ck0lJOnpB9d14Zik7hPOocm+w1ljzwuomckmBPWHlm0FLmPNo0qxijKs7f
 ny/QOHWI0MdgLHS3VyaOso+mTL8AAJdZGGZFCQnlrd++uS3neSsORLvuVkcF7Ym4+l
 7cLkztcbQhvUu4oo5edZqXNu1KVc6QzaF1d3eNf4Er4j6Ca53BJz5jGXA7L1X6j1MR
 WR6EySZiRq9+WTFpXMPNFGFT/5PExHlHMx2d5tL7A4Gcf+DL2DcTST8yrzvgCJno2Z
 bTmfZbioMIKYtGElEv1p0zdDw5gcNXFe9IoUqAacbK82rJY9AbwS1e3aJddSH07Yqu
 HIzvaHBVUkdFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 635D151CA5;
 Thu, 10 Dec 2026 00:28:31 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 18:28:28 -0600
Subject: [PATCH 2/2] drm/panel: chipwealth-ch13726a: Switch to command mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-ch13726a-drop-120-v1-2-955aa0fdfef5@gmail.com>
References: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
In-Reply-To: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796862510; l=1373;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=/agH6qdL0lO8jez7vUkFcJuMyXm5e+B6Hw2y68CTJXk=;
 b=0tKN/mLjtKv2PX8i45GiE+emRcCiHcHaUDdtX4zcW+4wfpAXgihqWDgYqWCR+/rZDUiHcF/l/
 0hOF2CIuDaeCSg1HlwlkjPoeXYs01L0lKML5nY07jEB07C9fYsZZa/w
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

Video mode was used to support the 120 hz mode. Since that doesn't work
properly and has been dropped, switch to command mode which works as
expected on the 60 hz mode. Also enable gram in the init sequence, which
is necessary for cmd mode.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
index 3d13f257c4456..4adda1904bda1 100644
--- a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
+++ b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
@@ -65,7 +65,7 @@ static int ch13726a_on(struct ch13726a_panel *ctx)
 	ctx->dsi->mode_flags |= MIPI_DSI_MODE_LPM;
 
 	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xf0, 0x50);
-	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x00);
+	mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xb9, 0x11);
 
 	mipi_dsi_dcs_exit_sleep_mode_multi(&dsi_ctx);
 
@@ -268,8 +268,7 @@ static int ch13726a_probe(struct mipi_dsi_device *dsi)
 
 	dsi->lanes = 4;
 	dsi->format = MIPI_DSI_FMT_RGB888;
-	dsi->mode_flags = MIPI_DSI_MODE_VIDEO |
-			  MIPI_DSI_CLOCK_NON_CONTINUOUS;
+	dsi->mode_flags = MIPI_DSI_CLOCK_NON_CONTINUOUS;
 
 	ctx->panel.prepare_prev_first = true;
 

-- 
2.56.0


