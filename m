Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235E4606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4YEMFjR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CBE1112E19;
	Thu, 10 Dec 2026 19:54:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49BB410EDB7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:54:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2DF2C43D6F;
 Thu, 10 Dec 2026 19:54:36 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796932476;
 b=LBciLJCKpFVo0yEosncmOZYG/tAyKYYhqP6t0VxZfXvXhraNkoNtwVmw1w6hpj8Lkh+P
 4KHiSnWzsEFuZ5yD6g3whNFC6dQFcBLFIQZ3FbjXEgHWg+jk/x9sEJYGOwPy97uyXUqs9
 5huEx38U6sTYlj46PTA4zPc5A5VmHblE4NLfEvgOBFE57wu51LywjAqJUeX2ttS+DYf/K
 U5tHb7d7ZXIHLjrZl0Av+8x/HdoyWhqP4+Mkf8mbQncLlcgBX/73ijD8TGc5cNYhkeN3a
 1TdY0f+mKwswk1+LuiDoDwK7tORMXAu3fGfW3x4bhQL3SLfP6oitPBbJwzk8sjqRWAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796932476;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=jw3pETOJF+LemglsMQ0MXCGeYaxzOzUyonVIZfFgHWA=;
 b=eGXnWhTSWKOWooAI0Ea9AK1A8B5W3tLxwOENi9LH5zw2lvpuY/3ZCVVDa+spefB058+s
 4bqjPXlh/fSvYMkpcZKIQESqJT5HVV4vEWJN92KT7DnKVb0Hoiydu1osHI2T1b+GiC44+
 USJG6Hc1PkSp8r3ACKR30zMKt3UkazDQDyhn+Oe6aAPNRZE7oS0Tdnj6IysNOeD6ChNST
 GzFk3EZk/U//TZk1asZEAvD1GI7ds0GMH0LsvFwv2Ql0og5pV0vmTkOVXagdVSqV34ffS
 gHP23hD9eYw7xrVYL0xdFYFuh4Il0akQyDL6JKIkehRycZ2UqyFmuslJS3J+wuVKquA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8E97C1F00A04;
 Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796932476;
 bh=jw3pETOJF+LemglsMQ0MXCGeYaxzOzUyonVIZfFgHWA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=n4YEMFjROTLIlZJ57/0hGZSQXc3SfMIxOKxfTv2R7PVLs2LT2boC2TzqDqVsxdfJQ
 tz7JMXsoMwSq4+s9BMr2xiKryc7a1kY+4UjduG4uVEKrik0aWjwqn7vFttiww2ngmR
 svLTUtExLEP34NqvpBY+23mFlmLcGBj3p/B3hXWni/mV01IUjEqxU4P2Qwm3B/8V3M
 4FHZJn0Ad86dpdVZ2Rlu+XsyMtrIbDgVY2mLMtc7xQAO0/3rXoraz7lRO8A0l6avl0
 ItMFbSQW+yRpNy2EE1Z43u3gOmsIy+6sBl88mIUqdlkbUG85NH+2Quumo7SJgN1eo0
 OTFqSOT9TWvPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1FC9052294;
 Thu, 10 Dec 2026 19:54:34 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 22:54:33 +0300
Subject: [PATCH RFC 1/3] drm/mipi-dbi: Handle command errors on non-SPI buses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-almondplus-drm-gpio-rfc-v1-1-fe9a4d2abd2f@gmail.com>
References: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
In-Reply-To: <20261210-b4-almondplus-drm-gpio-rfc-v1-0-fe9a4d2abd2f@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796932472; l=3716;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=FJ5D/mYd3S6XQFgwtuUxEavNQR5MX1U5vPb7dh6GTBI=;
 b=LFp1wDWTjaI2dD16aOUSH3+18Nzv+O/myBJB2h0XzecQgeCzGntz7k7qKu3fOxjcJ/ok07RgX
 LYVQxP/784aB/jYridoLFFdnzEKb7kD9ru8Z+XpwNCpDf1PSJlt1n6U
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

The DBI command callback is independent of SPI. Only use the SPI
struct device for command error logging when there is a SPI device.

Stop a frame or blanking transfer when a column or page address command
fails. Writing pixels in that case can corrupt the previous window.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 30 ++++++++++++++++++------------
 include/drm/drm_mipi_dbi.h     |  6 +++---
 2 files changed, 21 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 25cf04d029f7..8b6d6d993ed2 100644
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
@@ -414,9 +420,9 @@ static void mipi_dbi_blank(struct mipi_dbi_dev *dbidev)
 
 	memset(dbidev->tx_buf, 0, len);
 
-	mipi_dbi_set_window_address(dbidev, 0, width - 1, 0, height - 1);
-	mipi_dbi_command_buf(dbi, MIPI_DCS_WRITE_MEMORY_START,
-			     (u8 *)dbidev->tx_buf, len);
+	if (!mipi_dbi_set_window_address(dbidev, 0, width - 1, 0, height - 1))
+		mipi_dbi_command_buf(dbi, MIPI_DCS_WRITE_MEMORY_START,
+				     (u8 *)dbidev->tx_buf, len);
 
 	drm_dev_exit(idx);
 }
diff --git a/include/drm/drm_mipi_dbi.h b/include/drm/drm_mipi_dbi.h
index d93e25fdc2e1..e63d0cdb5853 100644
--- a/include/drm/drm_mipi_dbi.h
+++ b/include/drm/drm_mipi_dbi.h
@@ -194,11 +194,11 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 #define mipi_dbi_command(dbi, cmd, seq...) \
 ({ \
 	const u8 d[] = { seq }; \
-	struct device *dev = &(dbi)->spi->dev;	\
 	int ret; \
 	ret = mipi_dbi_command_stackbuf(dbi, cmd, d, ARRAY_SIZE(d)); \
-	if (ret) \
-		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
+	if (ret && (dbi)->spi) \
+		dev_err_ratelimited(&(dbi)->spi->dev, \
+				    "error %d when sending command %#02x\n", ret, cmd); \
 	ret; \
 })
 

-- 
2.53.0


