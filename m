Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA46606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgXfj4WZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 916411133DA;
	Fri, 11 Dec 2026 13:24:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 918211133CE
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:23:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9A5AD627D3;
 Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796995433;
 b=qiFHO0hkXrN0fq96i/+pgYW8P7oduqdnz3O6DjlUiuV5RCam//gAG50mvunJcdO7rs9S
 yvT6N7YLmYuybRWmXwcT5sdn7ZDzgWszd6OQpsTkIy/hdbYpAJCMEJcfOnTLfNmHBFdNT
 PL0p5awhL4GzVBd+SMsNMksmD0grmaFb+D/gsSfThfyfumd/z9infqvPkVbXDAOlbfTTC
 m325+TN49Cxfy+uHIApun2eTIv0SyCR6VvtERMiIo+gt/5phxWhHENDqFXVwRZPaAHI9X
 mW3TviptaWCoC8udJ++RLV8N4/HCR+cEbk+CrtisrXRoJknZ9iIKdPml0rSDD41BEig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796995433;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=iYSH9KnFuMacZHJfQUuzIENJR5mQp5CeNxeOXQh66nM=;
 b=MsYR0WTZCAjEsUHosWrdQTGQW+l/q7/xjY/PWJCFMV4D6YwT1SvEgQmh21e7N0VXiu1T
 pnHUrW1+1Gxo3TTE2/KM4WIbGob0QKtULeLWzUIqxMGuu04xI2UUc+AmlOzpTf3NfIF9B
 gMWknWoIopQ4niP/b+iwyCuAO63uBF/NEbiALdFKYLw6Aqbsq5UzHk4YRGmkf8ZKLN19y
 zcM7yqkctqvYdEIzGAbEhsCs7HQY9XRlVzlvLVcjpcBWGm5YIu3SQzKOD1+fDrL/U8KEg
 o5PFT6uM/fM6V0IjrzHjBfUN+yS6ymcJxspALOCT0nPVUbUskEFGZ4TKfOTe4KuuMDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9B5B21F00A04;
 Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796995433;
 bh=iYSH9KnFuMacZHJfQUuzIENJR5mQp5CeNxeOXQh66nM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=bgXfj4WZWiEl/OMNjf9m8Iv3n2oc98e2tmeQ8812gRPuj3RuNZniis41yXIGDqyE3
 x/MdAQEbsca1E9LwIn6OsRuR8C+nZNSY/MVAquLIhyyITiXwU59HKy3Chzvm+j1oLo
 kHZr/baZp7kS/3U4dYJzrzLzBm/cS+DEXdzXRXc7PCdnKFxmkfnkv2QJBsygAY8KzO
 aa/U8qflUvbYZXj/m147/CkiXCIpU6nniiO/6tqwurbWVttVObZRllv7hdDlsLII1Z
 2fU4lxbaTqXO0kONjuYH2JXAxAJLlmAqfviDj2+Zvuyb6RscsXCPibUX7SQbUYOtuw
 sjS5BrKs2cOMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 21F9A52828;
 Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:23:51 +0300
Subject: [PATCH RFC v2 1/5] drm/mipi-dbi: Stop pixel writes when window
 setup fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-almondplus-drm-gpio-rfc-v2-1-b018f31ac0bf@gmail.com>
References: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
In-Reply-To: <20261211-b4-almondplus-drm-gpio-rfc-v2-0-b018f31ac0bf@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 =?utf-8?q?Noralf_Tr=C3=B8nnes?= <noralf@tronnes.org>, 
 Thierry Reding <treding@nvidia.com>, Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995430; l=3329;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=WpLZvhYdyjFAuLVSC+S/MPDOn8vJEdxLr2nhApnIRHA=;
 b=UO/5bXJAOVa8Dxqhugw5CuX9vqOxbQPYelaJMV/CR/Qwr1qD5OnR9faoZiQYeJtk/c+TbOU0l
 Vomh5ck8BG9DILf0HERx2H8r3gg/cRl6hFd/ceBN/uOikiQ711e9uVV
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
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
Reply-To: filipp.dunsky@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Fil Dunsky <filipp.dunsky@gmail.com>

A DCS column or page address failure leaves the display window
undefined. Stop the framebuffer update or blanking operation before
sending pixels if either address command fails. Log pixel transfer
failures during blanking as well.

Fixes: 02dd95fe3169 ("drm/tinydrm: Add MIPI DBI support")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 25cf04d029f7..f6b081582b1e 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -253,21 +253,25 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 }
 EXPORT_SYMBOL(mipi_dbi_buf_copy);
 
-static void mipi_dbi_set_window_address(struct mipi_dbi_dev *dbidev,
-					unsigned int xs, unsigned int xe,
-					unsigned int ys, unsigned int ye)
+static int mipi_dbi_set_window_address(struct mipi_dbi_dev *dbidev,
+				       unsigned int xs, unsigned int xe,
+				       unsigned int ys, unsigned int ye)
 {
 	struct mipi_dbi *dbi = &dbidev->dbi;
+	int ret;
 
 	xs += dbidev->left_offset;
 	xe += dbidev->left_offset;
 	ys += dbidev->top_offset;
 	ye += dbidev->top_offset;
 
-	mipi_dbi_command(dbi, MIPI_DCS_SET_COLUMN_ADDRESS, (xs >> 8) & 0xff,
-			 xs & 0xff, (xe >> 8) & 0xff, xe & 0xff);
-	mipi_dbi_command(dbi, MIPI_DCS_SET_PAGE_ADDRESS, (ys >> 8) & 0xff,
-			 ys & 0xff, (ye >> 8) & 0xff, ye & 0xff);
+	ret = mipi_dbi_command(dbi, MIPI_DCS_SET_COLUMN_ADDRESS, (xs >> 8) & 0xff,
+			       xs & 0xff, (xe >> 8) & 0xff, xe & 0xff);
+	if (ret)
+		return ret;
+
+	return mipi_dbi_command(dbi, MIPI_DCS_SET_PAGE_ADDRESS, (ys >> 8) & 0xff,
+				ys & 0xff, (ye >> 8) & 0xff, ye & 0xff);
 }
 
 static void mipi_dbi_fb_dirty(struct iosys_map *src, struct drm_framebuffer *fb,
@@ -298,8 +302,10 @@ static void mipi_dbi_fb_dirty(struct iosys_map *src, struct drm_framebuffer *fb,
 		tr = src->vaddr; /* TODO: Use mapping abstraction properly */
 	}
 
-	mipi_dbi_set_window_address(dbidev, rect->x1, rect->x2 - 1, rect->y1,
-				    rect->y2 - 1);
+	ret = mipi_dbi_set_window_address(dbidev, rect->x1, rect->x2 - 1,
+					  rect->y1, rect->y2 - 1);
+	if (ret)
+		goto err_msg;
 
 	if (fb->format->format == DRM_FORMAT_XRGB8888)
 		dst_format = drm_format_info(dbidev->pixel_format);
@@ -404,7 +410,7 @@ static void mipi_dbi_blank(struct mipi_dbi_dev *dbidev)
 	struct mipi_dbi *dbi = &dbidev->dbi;
 	const struct drm_format_info *dst_format;
 	size_t len;
-	int idx;
+	int idx, ret;
 
 	if (!drm_dev_enter(drm, &idx))
 		return;
@@ -414,9 +420,15 @@ static void mipi_dbi_blank(struct mipi_dbi_dev *dbidev)
 
 	memset(dbidev->tx_buf, 0, len);
 
-	mipi_dbi_set_window_address(dbidev, 0, width - 1, 0, height - 1);
-	mipi_dbi_command_buf(dbi, MIPI_DCS_WRITE_MEMORY_START,
-			     (u8 *)dbidev->tx_buf, len);
+	ret = mipi_dbi_set_window_address(dbidev, 0, width - 1, 0, height - 1);
+	if (ret)
+		goto out;
+
+	ret = mipi_dbi_command_buf(dbi, MIPI_DCS_WRITE_MEMORY_START,
+				   (u8 *)dbidev->tx_buf, len);
+	if (ret)
+		drm_err_ratelimited(drm, "Failed to blank display: %d\n", ret);
+out:
 
 	drm_dev_exit(idx);
 }

-- 
2.53.0


