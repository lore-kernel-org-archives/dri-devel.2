Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5112E606A335
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAwNivfy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81D3110EB8F;
	Fri, 11 Dec 2026 13:23:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBD6E10EB8F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B411D43BD7;
 Fri, 11 Dec 2026 13:23:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796995433;
 b=NhsH3VCrFWCPGp/H6/LRcm9pHxCtSf6a+mu/uaLCA9/Pxvz49uxqr9sEmO9PTkqZHPFm
 sT/V1WU7dXgqoZInpJjOUWDAQmbb2JK2n5HI4lR7UsmX+qJBuEHUW4l4udZn/RGeY+is9
 nKQiUTraihPep050ZNefIoGSD1sZeWdLiTJ6bqE8vW2z/o0rN/IUhTguc7IixApNI0sPC
 Cakr75ez4WeaG9uE/xQM9nbnDQh6lv3aIAaXKHRW0SVBFMh+Pg0zoRfPGabVofrTOTPaC
 fC3Z+PhiomVe9toeOY2N60ALpRvT7GZH3bD7exyfi4hoiE0eamJLMa2poqdyDTCbsCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796995433;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=e1VfKbcAh7ppNySyfCdy3AwMv/dZJCTwAc7v6CPzm+w=;
 b=VEMw5ZRu1SxMEI2fvT8ccSGpE3QFDsE7YTkjc57DWsslYWUwuwP57dS0hjuPXrBj8L0z
 qneUsh33ibO+qd6VjZ34ThEkWAihwxMTCDMdxtIP40hnLODrWGuybsdJ3/ydraWVhycoX
 kaDSCK2+G8pjSCxpzoliNgg1PChXb+9cPwo8/SVBpY5AWZVBofOGU0y0rIY0+zcTeI79f
 IgsRP1sEyQ5y4eYG5aCn/T6DH8OxS5uTCma0q9TsIyytsRZRsgEFTCqo3nDJ+LQI8n731
 nW6xL3BlUHr8noO5WkFaqjFa8L06awC/6069cawIRUf2KOhs0969BD02aQyMyBbfLTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id D05001F00A06;
 Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796995433;
 bh=e1VfKbcAh7ppNySyfCdy3AwMv/dZJCTwAc7v6CPzm+w=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=ZAwNivfyJLwsquN/bAivhI0463Giyz83SlH7HNAQr1eK80evgjg183xnBoSOSoRap
 KwkdS1VJnbJZYjFxmR7nbGaiRUC090iaMQcIQ2QPmRBMuAgmS4B3CN9HVhmq+Z2/5w
 XUHXUntY/JQK5488VEU2IT4w3dy3lEUTSIiJZADFn7PB5igzEQ21t9ksAdwEqi2C+R
 cjm/y8HONLNyaU+jKGKKVavwLWQ/Q1PouyMzt/0ChwZrCXNSNXM9YBuDRDkM1IBFJx
 alnjswYD8Y0tR/uWItCLL9czH0F2wsYQb8OEwEqqtKWLR9TSby6X4DLJ95Co6fPPhY
 2tmMKfx1cRcYQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 58C8D5282C;
 Fri, 11 Dec 2026 13:23:52 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 16:23:52 +0300
Subject: [PATCH RFC v2 2/5] drm/mipi-dbi: Log command failures without an
 SPI dependency
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-b4-almondplus-drm-gpio-rfc-v2-2-b018f31ac0bf@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796995430; l=3605;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=Lk8JCLk8DOWEfnH3Ebm/7Js6Bg1CUU9O16V7raW+mnw=;
 b=3b2yhn3OAdHgP5Mao5p68mIEwkqJIxd7zmethpsrNC+fu5upIe/LdbvvVUiPHs6LiSOtDV0d3
 XxLp3xFtwgcAy0K86A3swi4CKv+dE+ADBZKe2gHGNM9nM2zXCRIS9f2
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

The mipi_dbi_command() macro dereferences a struct spi_device, which
requires its callers to include the SPI header even for parallel DBI.
Move rate-limited command diagnostics into mipi_dbi_command_stackbuf()
and use the device supplied by the transport. This also evaluates
command arguments only once and keeps reporting allocation failures.

Fixes: 3f5aa5ac0b0f ("drm/dbi: Print errors for mipi_dbi_command()")
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 21 ++++++++++++---------
 include/drm/drm_mipi_dbi.h     | 13 +++++++------
 2 files changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index f6b081582b1e..7dca74a8770f 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -8,6 +8,7 @@
 #include <linux/backlight.h>
 #include <linux/debugfs.h>
 #include <linux/delay.h>
+#include <linux/device.h>
 #include <linux/export.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
@@ -62,8 +63,8 @@
  *    2. Same as above except it's sent as 16 bits
  *    3. 8-bit with the Data/Command signal as a separate D/CX pin
  *
- * Currently mipi_dbi only supports Type C options 1 and 3 with
- * mipi_dbi_spi_init().
+ * The SPI helpers support Type C options 1 and 3. Other buses supply
+ * their own command callback.
  */
 
 #define MIPI_DBI_DEBUG_COMMAND(cmd, data, len) \
@@ -170,20 +171,21 @@ int mipi_dbi_command_buf(struct mipi_dbi *dbi, u8 cmd, u8 *data, size_t len)
 }
 EXPORT_SYMBOL(mipi_dbi_command_buf);
 
-/* This should only be used by mipi_dbi_command() */
+/* The parameter buffer may be on the stack or in read-only memory. */
 int mipi_dbi_command_stackbuf(struct mipi_dbi *dbi, u8 cmd, const u8 *data,
 			      size_t len)
 {
+	int ret = -ENOMEM;
 	u8 *buf;
-	int ret;
 
 	buf = kmemdup(data, len, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
-
-	ret = mipi_dbi_command_buf(dbi, cmd, buf, len);
+	if (buf) {
+		ret = mipi_dbi_command_buf(dbi, cmd, buf, len);
+		kfree(buf);
+	}
 
-	kfree(buf);
+	if (ret && dbi->dev)
+		dev_err_ratelimited(dbi->dev, "error %d when sending command %#02x\n", ret, cmd);
 
 	return ret;
 }
@@ -1166,6 +1168,7 @@ int mipi_dbi_spi_init(struct spi_device *spi, struct mipi_dbi *dbi,
 		}
 	}
 
+	dbi->dev = dev;
 	dbi->spi = spi;
 	dbi->read_commands = mipi_dbi_dcs_read_commands;
 	dbi->write_memory_bpw = 16;
diff --git a/include/drm/drm_mipi_dbi.h b/include/drm/drm_mipi_dbi.h
index d93e25fdc2e1..5053730b9124 100644
--- a/include/drm/drm_mipi_dbi.h
+++ b/include/drm/drm_mipi_dbi.h
@@ -16,6 +16,7 @@
 #include <drm/drm_gem_framebuffer_helper.h>
 #include <drm/drm_probe_helper.h>
 
+struct device;
 struct drm_format_conv_state;
 struct drm_rect;
 struct gpio_desc;
@@ -27,6 +28,11 @@ struct spi_device;
  * struct mipi_dbi - MIPI DBI interface
  */
 struct mipi_dbi {
+	/**
+	 * @dev: Device used for command error messages.
+	 */
+	struct device *dev;
+
 	/**
 	 * @cmdlock: Command lock
 	 */
@@ -194,12 +200,7 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 #define mipi_dbi_command(dbi, cmd, seq...) \
 ({ \
 	const u8 d[] = { seq }; \
-	struct device *dev = &(dbi)->spi->dev;	\
-	int ret; \
-	ret = mipi_dbi_command_stackbuf(dbi, cmd, d, ARRAY_SIZE(d)); \
-	if (ret) \
-		dev_err_ratelimited(dev, "error %d when sending command %#02x\n", ret, cmd); \
-	ret; \
+	mipi_dbi_command_stackbuf(dbi, cmd, d, ARRAY_SIZE(d)); \
 })
 
 /*

-- 
2.53.0


