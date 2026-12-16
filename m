Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6AB606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mns+hJfz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 807CB11271E;
	Wed, 16 Dec 2026 10:27:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2264D11271F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:27:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 031C44598F;
 Wed, 16 Dec 2026 10:27:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797416850;
 b=bK7BBY64QbnW10TtzyIo5RIZU8PLsx9DMajpM1uu4ePHRL5PNXwhEC6a5HKtqV0xlVaR
 +KRqlbJa0L0MPpPbdhdVpByeiSFAR7v2Vdw8PaEyZkfj873J7gCCs5vP1nvhH9ulAEVn1
 sIBd8g3ISqLPzxXb3WZBN0M86CvpgleMKS9U36+/WDaq/I3aU9/3zAmMCGOZDHHqq/lX5
 w2BEFtA1jRD3sZttcTj1T4Y2SaPZ+oSe7E6D6tGZjK9DNvvD5ohsx26v1Sub+SXI7Pt9J
 /I78S3AJyUizri/hMeWjpLjVUqSpGpAqidbRWLYPkONY7c5Td0k0i6q4mxQPpJVA/Sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797416850;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=BpLL0EhkDiNyegSmdVj02g80uhTWK5q/zC/vp/hVdiI=;
 b=1fZ45XCzf2GLspSeq5cFK/AGSLTxqK68zib44PAgV2zP9RLn9MoYW8TnhgmWm0TZTFo2
 t4pOE4Xcbbr3IWrOu8aHpyL7CHIRrkW7a2gb/gLlEgaiGt09K78gMOpaZty2Qf5f21/cB
 kwGFGP+YpSmMjb7QAZXqxaX9i0HVEkedjQY87fMUKMvzDkh9TGJ33GkN0FQvOTOfQk6XR
 +XKo7jTp3W4juccHPpOlx3ti6NfEEVHuErWp+UFmKXepXTSSF/KVFo/wqC+IMQCxt7StG
 vVp5mXqUV9QF1QQFikeVXjVgk2IZoCC5jCGSWqZEzcHV+Auk6gb2iuu1zSiicXrAD3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5118D1F0156F;
 Wed, 16 Dec 2026 10:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797416850;
 bh=BpLL0EhkDiNyegSmdVj02g80uhTWK5q/zC/vp/hVdiI=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mns+hJfzie69x2WXV5z8g2wQUPcLqRuNQ/7E71sGko+GPaiszHsRd0SiREnrySgjX
 +RYEifBhH+51hIoTv+CB81M7y1kP0mhTXRcWsPFCJF7/vZ4icHaPYfeDDs1utxNLhM
 Tl6KmNZiiVMs9WFGfFqYOmAXphzZpk2IBYRYD1pQOxD9ygDgtlzmhXbP0s4zn8FAnZ
 pMAF0HlCSHNG342L10ozGZ1NDnV52uMbal/jd7Cj9PS5XFf8+Oh6O4XdTbQI9bFck5
 65Vf0RyMsGFseIcVGeatXPOaDb/6wkcGxw8sBHN342GEMlclNmgaX1/jbUM4BDg0Ae
 21I192S/OE7pg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D92DF54614;
 Wed, 16 Dec 2026 10:27:28 +0000 (UTC)
From: Maksym Holovach via B4 Relay <devnull+nergzd.nergzd723.xyz@kernel.org>
Date: Wed, 16 Dec 2026 12:27:06 +0200
Subject: [PATCH 4/6] drm/panel: novatek-nt36536: Add CSOT XN251
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-iceland-upstream-v1-4-2476ee171ea2@nergzd723.xyz>
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
In-Reply-To: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maksym Holovach <nergzd@nergzd723.xyz>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416846; l=11397;
 i=nergzd@nergzd723.xyz; s=20261216; h=from:subject:message-id;
 bh=vu3lqbDOPDKrBygITYwAn/Lq+tVAglVlEVuZymn3+jQ=;
 b=ACs6bBy9H9+VDis6RfWbpvdjpNd8soMqWKr1oQmiH7YAHGh//PjICLkS6MouQyMNmUb0Nm/1K
 51+d4PfkGbhCTg6/DuI6Ru7N2HztS/M+28yKu1kdDRG17rk1kg79jzi
X-Developer-Key: i=nergzd@nergzd723.xyz; a=ed25519;
 pk=l4Kv6d/WWY9ktcvzgtfrNUijHOXbS+pA96S64LWOISc=
X-Endpoint-Received: by B4 Relay for nergzd@nergzd723.xyz/20261216 with
 auth_id=1896
X-Original-From: Maksym Holovach <nergzd@nergzd723.xyz>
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
Reply-To: nergzd@nergzd723.xyz
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Maksym Holovach <nergzd@nergzd723.xyz>

Add the CSOT XN251 LCD panel used in the OnePlus Pad 4: 3392x2400,
dual-link DSI with four lanes per link, DSC with two 848x20 slices in
one packet, video mode at 144, 120, 90, 60 and 30 Hz.

The brightness is set over I2C on two external KTZ8869 backlight
drivers, so the panel uses the backlight from the device tree. As in
the vendor init sequence, the panel's own brightness is left at its
maximum with CABC off.

DSC stays at version 1.1: version 1.2 shows slice decode errors with
some content.

The init sequence, modes and DSC parameters come from the vendor
kernel source.

Signed-off-by: Maksym Holovach <nergzd@nergzd723.xyz>
---
 drivers/gpu/drm/panel/panel-novatek-nt36536.c | 241 ++++++++++++++++++++++++++
 1 file changed, 241 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt36536.c b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
index 8aaaed39d56d..07e50ed2337f 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt36536.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt36536.c
@@ -366,6 +366,229 @@ static const struct drm_display_mode csot_pp8807hb1_1_modes[] = {
 	},
 };
 
+static int csot_xn251_init_seq(struct mipi_dsi_multi_context *dsi_ctx,
+			       const struct drm_dsc_config *dsc)
+{
+	/* CMD2 page 3: CABC */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x23);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x00, 0x60);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x08, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x09, 0x5a);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x11, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x12, 0xa0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x13, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x15, 0xea);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x16, 0x17);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0a, 0x8e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0b, 0x8e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0c, 0x8e);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0d, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x19, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1a, 0x04);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1b, 0x08);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1c, 0x0c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1d, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1e, 0x14);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x1f, 0x18);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x20, 0x1c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x21, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x22, 0x24);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x23, 0x28);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x24, 0x2c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x25, 0x30);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x26, 0x34);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x27, 0x38);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x28, 0x3c);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x2a, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x2b, 0x20);
+
+	/* CABC UI mode */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x30, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x31, 0xfd);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x32, 0xfc);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x33, 0xfa);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x34, 0xf8);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x35, 0xf6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x36, 0xf4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x37, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x38, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x39, 0xee);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3a, 0xec);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3b, 0xea);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3d, 0xe9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3f, 0xe8);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x40, 0xe7);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x41, 0xe6);
+
+	/* CABC still mode */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x45, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x46, 0xf9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x47, 0xf6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x48, 0xf2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x49, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4a, 0xec);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4b, 0xe8);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4c, 0xe4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4d, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4e, 0xde);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x4f, 0xd9);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x50, 0xd6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x51, 0xd4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x52, 0xc2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x53, 0xd0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x54, 0xcd);
+
+	/* CABC moving mode */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x58, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x59, 0xf6);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5a, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5b, 0xeb);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5c, 0xe8);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5d, 0xe5);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5e, 0xe3);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x5f, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x60, 0xde);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x61, 0xda);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x62, 0xd7);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x63, 0xd4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x64, 0xd2);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x65, 0xd0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x66, 0xcc);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x67, 0xc8);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x6e, 0xb3);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x6f, 0xd0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x70, 0x00);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x71, 0xb3);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x89, 0xa4);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x8b, 0xc1);
+
+	/* CMD2 page 0: power */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x20);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x07, 0x46);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x30, 0x10);
+
+	/* CMD2 page 6: LTPS timing */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x26);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x0d, 0x03);
+
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0xe0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xbb, 0x00);
+
+	/* IC transfer */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0xf0);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xe6, 0x02);
+
+	/* CMD2 page 7: LTPS timing, ESD */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x27);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd0, 0x31);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xd1, 0x05);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xde, 0x40);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xdf, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xff, 0x10);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xfb, 0x01);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x3b,
+				     0x03, 0x12, 0x1a, 0x04, 0x04, 0x01, 0x80,
+				     0x36, 0x36);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0xb3, 0x40);
+	/* the KTZ8869s set the brightness: keep the panel's at maximum */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_SET_DISPLAY_BRIGHTNESS,
+				     0x07, 0xff);
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_CONTROL_DISPLAY,
+				     0x2c);
+	/* CABC off */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, MIPI_DCS_WRITE_POWER_SAVE, 0x00);
+	/* enable DSC */
+	mipi_dsi_dcs_write_seq_multi(dsi_ctx, 0x90, 0x03);
+
+	/* this panel needs the PPS before sleep out */
+	novatek_send_pps(dsi_ctx, dsc);
+
+	mipi_dsi_dcs_exit_sleep_mode_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 120);
+	mipi_dsi_dcs_set_display_on_multi(dsi_ctx);
+	mipi_dsi_msleep(dsi_ctx, 10);
+
+	return dsi_ctx->accum_err;
+}
+
+static struct drm_dsc_config csot_xn251_dsc_cfg = {
+	.dsc_version_major = 1,
+	/* DSC 1.2 shows slice decode errors with some content, 1.1 does not */
+	.dsc_version_minor = 1,
+	.slice_height = 20,
+	.slice_width = 848,
+	.slice_count = 2,
+	.bits_per_component = 8,
+	.bits_per_pixel = 8 << 4,
+	.block_pred_enable = true,
+};
+
+static const struct drm_display_mode csot_xn251_modes[] = {
+	{
+		.clock = (3392 + 64 + 32 + 40) * (2400 + 26 + 2 + 52) * 144 / 1000,
+		.hdisplay = 3392,
+		.hsync_start = 3392 + 64,
+		.hsync_end = 3392 + 64 + 32,
+		.htotal = 3392 + 64 + 32 + 40,
+		.vdisplay = 2400,
+		.vsync_start = 2400 + 26,
+		.vsync_end = 2400 + 26 + 2,
+		.vtotal = 2400 + 26 + 2 + 52,
+	},
+	{
+		.clock = (3392 + 100 + 64 + 104) * (2400 + 26 + 2 + 272) * 120 / 1000,
+		.hdisplay = 3392,
+		.hsync_start = 3392 + 100,
+		.hsync_end = 3392 + 100 + 64,
+		.htotal = 3392 + 100 + 64 + 104,
+		.vdisplay = 2400,
+		.vsync_start = 2400 + 26,
+		.vsync_end = 2400 + 26 + 2,
+		.vtotal = 2400 + 26 + 2 + 272,
+	},
+	{
+		.clock = (3392 + 420 + 160 + 320) * (2400 + 26 + 2 + 52) * 90 / 1000,
+		.hdisplay = 3392,
+		.hsync_start = 3392 + 420,
+		.hsync_end = 3392 + 420 + 160,
+		.htotal = 3392 + 420 + 160 + 320,
+		.vdisplay = 2400,
+		.vsync_start = 2400 + 26,
+		.vsync_end = 2400 + 26 + 2,
+		.vtotal = 2400 + 26 + 2 + 52,
+	},
+	{
+		.clock = (3392 + 100 + 64 + 104) * (2400 + 2726 + 2 + 272) * 60 / 1000,
+		.hdisplay = 3392,
+		.hsync_start = 3392 + 100,
+		.hsync_end = 3392 + 100 + 64,
+		.htotal = 3392 + 100 + 64 + 104,
+		.vdisplay = 2400,
+		.vsync_start = 2400 + 2726,
+		.vsync_end = 2400 + 2726 + 2,
+		.vtotal = 2400 + 2726 + 2 + 272,
+	},
+	{
+		.clock = (3392 + 100 + 64 + 104) * (2400 + 8126 + 2 + 272) * 30 / 1000,
+		.hdisplay = 3392,
+		.hsync_start = 3392 + 100,
+		.hsync_end = 3392 + 100 + 64,
+		.htotal = 3392 + 100 + 64 + 104,
+		.vdisplay = 2400,
+		.vsync_start = 2400 + 8126,
+		.vsync_end = 2400 + 8126 + 2,
+		.vtotal = 2400 + 8126 + 2 + 272,
+	},
+};
+
 static int novatek_probe(struct mipi_dsi_device *dsi)
 {
 	struct mipi_dsi_device_info dsi_info = {"dsi-secondary", 0, NULL};
@@ -475,8 +698,26 @@ static const struct panel_desc csot_pp8807hb1_1_desc = {
 	.has_dcs_backlight = false,
 };
 
+/* Model name: CSOT XN251, used in the OnePlus Pad 4 */
+static const struct panel_desc csot_xn251_desc = {
+	.width_mm = 274,
+	.height_mm = 193,
+	.bpc = 8,
+	.lanes = 4,
+	.format = MIPI_DSI_FMT_RGB888,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_CLOCK_NON_CONTINUOUS |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_DSC_ALL_SLICES_IN_PKT,
+	.dsc_cfg = &csot_xn251_dsc_cfg,
+	.modes = csot_xn251_modes,
+	.num_modes = ARRAY_SIZE(csot_xn251_modes),
+	.init_sequence = csot_xn251_init_seq,
+	.is_dual_dsi = true,
+	.has_dcs_backlight = false,
+};
+
 static const struct of_device_id novatek_of_match[] = {
 	{ .compatible = "csot,pp8807hb1-1", .data = &csot_pp8807hb1_1_desc },
+	{ .compatible = "csot,xn251", .data = &csot_xn251_desc },
 	{ /* sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, novatek_of_match);

-- 
2.56.1


