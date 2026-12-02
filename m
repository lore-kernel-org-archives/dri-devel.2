Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90BC606A681
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfx3xlrp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 422A910E613;
	Wed,  2 Dec 2026 18:53:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C37B410E9E3
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 18:53:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C4971609CC;
 Wed,  2 Dec 2026 18:53:29 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796237609;
 b=Naq1rj9SF5+LiVSKjIe6eaCgj48+ogpUzsW+f1ZvROUv+p2m1Xs4D8F2mR/o3hni6ajO
 m63QyoenE9B3HxkpZXPiMqauwh5MK2dc4sx/09izVn5Vgax7fjf5uTPDzV0FlhRgx8XfV
 Xm3xZNWnY9bcnnh/fwdpHhlj3febs/szmIxuc+xIVNBo9tQz+OMrouJ6UBj87G/HAYb9Y
 eXqmmFuxYIF8QiLGJziBxM/YG/OeJ0Ng3CcSfmsCcpKH/iWb9agparKrAqGWsmB6Ebp3J
 peO7/da1rsps3Fqk4jCGSQppNMfLvZJUE+yCa7C4LXuxR80XbKTS1Fi942lbbmx2JFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796237609;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=sWM0NZqQU4OL23ygHHWbtJc8RcIOhPfRSC28mIGXWho=;
 b=qOCF3+UodgjNJfE62azK8cLl7DEgo8YQhNgRM+81TZKLzt6OsDXYZ+Udf9RUMKyJXLpO
 3X/Elhp+gljxrQkNHzbXS/VnD6+jsmr8CiIlNK6iCt/S/5BTC/FXYo1vFKXXvN88ZzE8x
 fr2jx7AWHLlCcUiC3+xFHLIl2/TDB2pIj3hZYg2iDZMu93jiNa5+815ZuNPBwOQP8A1NS
 WLzT1mGgcLQoG7IX8g4A26GLDI7mgBCzWwUqw3EaqrI3I+0dWaKSF6YAjL7pDTINCJMft
 2P4G2crIUX2h1Es8K0bMes4+iM78M3UhHOhN4cwKpBtaJrufSIKGfGh15xv5kimd4RA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 253E01F00896;
 Wed,  2 Dec 2026 18:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796237609;
 bh=sWM0NZqQU4OL23ygHHWbtJc8RcIOhPfRSC28mIGXWho=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=mfx3xlrpqevmPeGwAOWVE2gjpxdEN0OKrdH8SPbCpaop4IX2omOL2tLHIg0RtfZ/Y
 qFq6yr07BZWH6AcBn/VtJMactS6zU1yOg+FWbX84UM70WGaHEUfPkp/XJCg1vHzxO9
 +kC0wpvVZmW+aW9V2jO5/gf+3pKGE5SGRhd9DEEWPDmTEMZn7oqMh0VqNKyFIh6YyU
 R/GagcL09oDIp33V6GFr480wOVzyHxg+ei1oYkOILzglesl432ne/VcjJ64b2OD7Vf
 JxuyucyJ5JhVxN90lKvAIv98uv1BNtrHjGFL3ZyQvji1hbBmJzpexFjMLk+0bnHTHZ
 6VYd1Smwe5PIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 780EE4F5F0;
 Wed,  2 Dec 2026 18:53:20 +0000 (UTC)
From: akaFelixAB via B4 Relay <devnull+akafelixab.gmail.com@kernel.org>
Date: Wed, 02 Dec 2026 18:53:10 +0000
Subject: [PATCH] drm/panel: raydium-rm67191: Use mipi_dsi_generic_write_multi()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-rm67191-generic-write-multi-v1-1-d944a97375ed@gmail.com>
X-B4-Tracking: v=1; b=H4sIABVpEGsC/x2MQQqDMBAAvxL23AUjNDX9ivSgcY0LJpWNbQXJ3
 116GZjDzAmFhKnA05wg9OXC76xibwbCMuRIyJM6tE3rrAIluYf1FiNlLQP+hHfC9Fl3xnAfyY2
 +89Mwgx42oZmP/71/1XoBt3VuMm0AAAA=
X-Change-ID: 20261202-rm67191-generic-write-multi-c5be6b989daf
To: Robert Chiras <robert.chiras@nxp.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, akaFelixAB <akafelixab@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796237600; l=1634;
 i=akafelixab@gmail.com; h=from:subject:message-id;
 bh=lFgomdqQWx+BMwEK9PtIPBE2GGNe/Z7sRJaizVNMOCQ=;
 b=nthh6Tog3Eaip0dFV7fxbB7P4m5OZO+1NGYfbyTsoVrwge5I0G/mf2/Me4qLfwsTqUJkyS0Wy
 AkK3t6+AjQsBc7srRnH3Q7KJiAHMPOqjqp7QyoMMURDUdryHAL4YF3j
X-Developer-Key: i=akafelixab@gmail.com; a=ed25519;
 pk=6MoLrBqDKJkot4/sEt5Pr+LeVaA+/rrfU9vhtrwkj1A=
X-Endpoint-Received: by B4 Relay for akafelixab@gmail.com/default with
 auth_id=1725
X-Original-From: akaFelixAB <akafelixab@gmail.com>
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
Reply-To: akafelixab@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: akaFelixAB <akafelixab@gmail.com>

Replace the deprecated mipi_dsi_generic_write() in the manufacturer
command list. Stop on the first failed write and return its error
as before.

Signed-off-by: akaFelixAB <akafelixab@gmail.com>
---
Build-tested on x86_64 (panel-raydium-rm67191.o only).
No hardware testing performed.
---
 drivers/gpu/drm/panel/panel-raydium-rm67191.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-raydium-rm67191.c b/drivers/gpu/drm/panel/panel-raydium-rm67191.c
index 8564cb3984bbcb1a97b95d47d400bd05ef35537a..453308cc2cfc1fdc57853cf44d7ddad213c2d8d7 100644
--- a/drivers/gpu/drm/panel/panel-raydium-rm67191.c
+++ b/drivers/gpu/drm/panel/panel-raydium-rm67191.c
@@ -232,18 +232,18 @@ static int rad_panel_push_cmd_list(struct mipi_dsi_device *dsi)
 {
 	size_t i;
 	size_t count = ARRAY_SIZE(manufacturer_cmd_set);
-	int ret = 0;
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = dsi };
 
 	for (i = 0; i < count; i++) {
 		const struct cmd_set_entry *entry = &manufacturer_cmd_set[i];
 		u8 buffer[2] = { entry->cmd, entry->param };
 
-		ret = mipi_dsi_generic_write(dsi, &buffer, sizeof(buffer));
-		if (ret < 0)
-			return ret;
+		mipi_dsi_generic_write_multi(&dsi_ctx, &buffer, sizeof(buffer));
+		if (dsi_ctx.accum_err)
+			break;
 	}
 
-	return ret;
+	return dsi_ctx.accum_err;
 };
 
 static int color_format_from_dsi_format(enum mipi_dsi_pixel_format format)

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-rm67191-generic-write-multi-c5be6b989daf

Best regards,
-- 
akaFelixAB <akafelixab@gmail.com>


