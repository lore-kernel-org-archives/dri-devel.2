Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77B5B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZNmwhcA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7B8C10EFED;
	Tue, 22 Dec 2026 14:58:30 +0000 (UTC)
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com
 [209.85.219.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41B7B10E529
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:58:20 +0000 (UTC)
Received: by mail-qv1-f42.google.com with SMTP id
 6a1803df08f44-92483006dbdso7100476d6.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:58:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797951499; x=1798556299; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Um2bSZZtRoLraJppfI79Kq9KcpdUbh6mVrL7qSYoUhg=;
 b=iZNmwhcAhowGfU0/gAMbEouDJaY929Z0B58AnDFx231AxU77CpLi2nat9v27TwRRCb
 6NnPwRMaIk9mTxMKgXAvI00ZRLVv3ndDaMeRodalItfKFMF8L0as/F1k4r/6NgtU5NNF
 mA6ZKIaqp9YsM1tAYV70y/9nHnURkill8WbjFqzmOGs7ZEPa41uP2h0RtIIBIJsjULyt
 0C5ek+Z2FMWXwoZpQoej3JAoPt5QM1gZO/jIPxppnktz6ma2HA2iFckXeerBfrFNBmLd
 36bFe6mGsio88Sh+JKTfQJe1okoDdOoavfgzqZCM2jc9hIvJq4nHfMna660b2QbLSNPd
 fHOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797951499; x=1798556299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Um2bSZZtRoLraJppfI79Kq9KcpdUbh6mVrL7qSYoUhg=;
 b=G56JYa2mdWwkiE/GlOfGo5gTbiZJ06CYEHjSvwCAycwdFgrGhH7LAIDg5gol9oC0tH
 SxVUEcpYMBBNXvTSOIqivOtHyvlQsZmQZaWlKpofun1dcCmSDgUchDjNnUPhsPK3r/oN
 q6IimwP7/+pohMO+8JIBw5+zGim07MQs3GGfFE+3VqQHsGuOfnhsqBGe+satFB5Mavbd
 AIiuO3VI7iDfNq/l9CdoVAr+sujAu/WAqML8TU+pyHxmMZWEZmVORaZxLOPbqWjykSTy
 GnHb/ecqHhL3baAqzQVk/PecaEVkz3lwpnEfwOMSdxOaGdvyWLq1kRoIgOjCq+3QJinm
 0gag==
X-Forwarded-Encrypted: i=1;
 AL+hErEKgf7sqIeeyFXK6LbBC8iEu+SVpeVSUca/p45vrMlNPF1NOaE09hYdzsL6p1QLbZn0Tm9STAZPa+c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHY0VK9MtHZOmQ/bY80p13iroLbBALFCh+p6jRU32AGoOdjCOdn
 hiHkBWQISVblH2XMjSj3fkOmpcYjh3eEr2fDOPfsJxMfFfm/iKKDQ5bD
X-Gm-Gg: AZFdTZfI9C//jcAPYIqWyUIpV1yvZOjZU/qt1SLrGNmwlHtUVytQCXPTR0pCLEpZHvu
 xYYci4dUcYiRGMCjVQ/SRioW4AEtgFrOlHGS/oyPzlOBnpjHS1WIQmUiVALYMHx0WbO0hOPu9oJ
 VlAH+/rxG4FH/2EirjeRv2rwQ73O11HgFtsr3m8RZhbWBd9D8TxXCscz6sz1eZvwLEeTYRg5N/X
 IxVEZov7WtyjrSrZ5t17A27ZqDR1reQ0SDT4PyYc5pKxKM2LtsQoKphUuU1nyvkxcuECfjGp222
 NyKBB2oMsHKAV9N9Zcvuzy1vJWwmDBHq9puhzXYXJq139c/ABOkJz27iYwfLfFeYwkcmUGDeew+
 c1abnmXaeVViMkLS5Q/3mSnEwepEQCOd+jrNe26GmIWEDaEhseuipg/SnYWXSl/+goukldB+wJS
 00vMwWhV+NihtMYSt6ZBOMtrBBZaBhKc6udHl/1BzSs1Z6f05JtQRyWfb/s/nEbyxBdXYpggvB3
 aSy72eTxN8/Absix8PeLs8HG0xop/kPmIWcTIQ7o25pkt/MtnyCvpjwfooOl/omO8rDbmG2kWHr
 SjTX1glPMJMVujGFHGiHf6+x9UK1fnQmUTkIc3s1eebIH5Jf6G8PQTqNw45ILwRTxbffMTjV5tu
 FwAY2til6gOd4ajvq4gN+RIOPX+4m
X-Received: by 2002:a05:6214:440d:b0:924:8db4:2242 with SMTP id
 6a1803df08f44-9249fc5ac48mr39882576d6.8.1797951499111; 
 Tue, 22 Dec 2026 06:58:19 -0800 (PST)
Received: from holowork.tail3176d.ts.net ([71.104.86.121])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9246ef4244asm83032346d6.41.2026.12.22.06.58.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:58:18 -0800 (PST)
From: Fabio Piparo <holofermes@gmail.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Amit Barzilai <amit.barzilai22@gmail.com>,
 Mario Limonciello <mario.limonciello@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Fabio Piparo <holofermes@gmail.com>
Subject: [PATCH v2 2/2] drm/ssd130x: Parameterize ssd132x family and fix
 SSD1322 support
Date: Tue, 22 Dec 2026 09:55:00 -0500
Message-ID: <20261222145500.513462-3-holofermes@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222145500.513462-1-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SSD1322 has been in the match tables since commit fdd591e00a9c
("drm/ssd130x: Add support for the SSD132x OLED controller family") as
a member of the ssd132x family, which was brought up on an SSD1327. The
two controllers share the 4-bit grayscale pixel format and many opcodes,
but the ssd132x path cannot produce an image on an SSD1322:

- Command parameters travel on the data path, as on the SSD1351.
- Several opcodes differ (display normal, multiplex ratio, contrast,
  and precharge voltage).
- Each column address covers four Segments instead of two, pixel data
  requires a Write RAM command (0x5c), and pixel pairs pack
  high-nibble first.

Keep the SSD1322 in SSD132X_FAMILY, parameterize the shared ssd132x
helpers through struct ssd130x_deviceinfo (keeping buffer sizing, pitch,
and packing at two pixels per byte), apply col_offset to the column
ranges, and add SSD1322 init and contrast helpers.

The init sequence follows the Newhaven NHD-3.12-25664UCW2 datasheet,
including its analog settings for the module, with the default display
clock set in device_info, contrast applied through
ssd1322_set_contrast(), and dual COM line mode enabled only up to 64
rows per the datasheet.

Signed-off-by: Fabio Piparo <holofermes@gmail.com>
---
 drivers/gpu/drm/solomon/ssd130x.c | 163 +++++++++++++++++++++++++-----
 drivers/gpu/drm/solomon/ssd130x.h |   9 ++
 2 files changed, 148 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index c430146f05c..7ed9d3bbcae 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -14,6 +14,7 @@
 #include <linux/bits.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/log2.h>
 #include <linux/math.h>
 #include <linux/property.h>
 #include <linux/pwm.h>
@@ -46,7 +47,7 @@
 
 #define SSD130X_PAGE_HEIGHT 8
 
-#define SSD132X_SEGMENT_WIDTH 2
+#define SSD132X_PIXELS_PER_BYTE 2
 
 /* ssd13xx commands */
 #define SSD13XX_CONTRAST			0x81
@@ -121,6 +122,28 @@
 #define SSD130X_SET_VCOMH_VOLTAGE		0xbe
 #define SSD132X_SET_FUNCTION_SELECT_B		0xd5
 
+/* ssd1322 commands */
+#define SSD1322_WRITE_RAM			0x5c
+#define SSD1322_SET_DISPLAY_NORMAL		0xa6
+#define SSD1322_EXIT_PARTIAL_DISPLAY		0xa9
+#define SSD1322_SET_DISPLAY_ENHANCE_A		0xb4
+#define SSD1322_SET_PRECHARGE_VOLTAGE		0xbb
+#define SSD1322_SET_CONTRAST_CURRENT		0xc1
+#define SSD1322_SET_MASTER_CONTRAST		0xc7
+#define SSD1322_SET_MULTIPLEX_RATIO		0xca
+#define SSD1322_SET_DISPLAY_ENHANCE_B		0xd1
+#define SSD1322_SET_COMMAND_LOCK		0xfd
+
+/* ssd1322 remap first byte (data of SSD13XX_SET_SEG_REMAP) */
+#define SSD1322_SET_REMAP_NIBBLE		BIT(2)
+#define SSD1322_SET_REMAP_COM_SCAN		BIT(4)
+/* ssd1322 remap second byte (data of SSD13XX_SET_SEG_REMAP) */
+#define SSD1322_SET_REMAP_B_RESERVED		BIT(0)
+#define SSD1322_SET_REMAP_DUAL_COM		BIT(4)
+
+#define SSD1322_CLOCK_DIV_MAX			1024
+#define SSD1322_DUAL_COM_MAX_HEIGHT		64
+
 /* ssd133x commands */
 #define SSD133X_SET_COL_RANGE			0x15
 #define SSD133X_SET_ROW_RANGE			0x75
@@ -550,9 +573,12 @@ static int ssd130x_init(struct ssd130x_device *ssd130x)
 
 static int ssd132x_init(struct ssd130x_device *ssd130x)
 {
+	unsigned int columns = DIV_ROUND_UP(ssd130x->width,
+					    ssd130x->device_info->segment_width);
 	const u8 cmds[] = {
 		2, SSD13XX_CONTRAST, 0x80,
-		3, SSD132X_SET_COL_RANGE, 0x00, ssd130x->width / SSD132X_SEGMENT_WIDTH - 1,
+		3, SSD132X_SET_COL_RANGE, ssd130x->col_offset,
+		   ssd130x->col_offset + columns - 1,
 		3, SSD132X_SET_ROW_RANGE, 0x00, ssd130x->height - 1,
 		/*
 		 * Horizontal Address Increment
@@ -579,6 +605,71 @@ static int ssd132x_init(struct ssd130x_device *ssd130x)
 	return ssd130x_run_cmd_seq(ssd130x, cmds);
 }
 
+static int ssd1322_set_contrast(struct ssd130x_device *ssd130x, u32 brightness)
+{
+	return ssd130x_write_cmd(ssd130x, 2, SSD1322_SET_CONTRAST_CURRENT, brightness);
+}
+
+static int ssd1322_init(struct ssd130x_device *ssd130x)
+{
+	unsigned int columns = DIV_ROUND_UP(ssd130x->width,
+					    ssd130x->device_info->segment_width);
+	/*
+	 * Horizontal address increment, nibble remap and reversed COM scan
+	 * direction. Rotation is not supported, so the remap bytes are fixed.
+	 */
+	const u8 remap = SSD1322_SET_REMAP_NIBBLE | SSD1322_SET_REMAP_COM_SCAN;
+	const u8 remap_b = SSD1322_SET_REMAP_B_RESERVED |
+			   (ssd130x->height <= SSD1322_DUAL_COM_MAX_HEIGHT ?
+			    SSD1322_SET_REMAP_DUAL_COM : 0);
+	const u8 *cmds;
+	u8 dclk;
+	int ret;
+
+	if (!is_power_of_2(ssd130x->dclk_div) ||
+	    ssd130x->dclk_div > SSD1322_CLOCK_DIV_MAX) {
+		drm_err(&ssd130x->drm, "Invalid display clock divisor %u\n",
+			ssd130x->dclk_div);
+		return -EINVAL;
+	}
+
+	dclk = SSD130X_SET_CLOCK_DIV_SET(ilog2(ssd130x->dclk_div)) |
+	       SSD130X_SET_CLOCK_FREQ_SET(ssd130x->dclk_frq);
+
+	cmds = (const u8[]) {
+		/* Unlock the controller */
+		2, SSD1322_SET_COMMAND_LOCK, 0x12,
+		1, SSD13XX_DISPLAY_OFF,
+		3, SSD132X_SET_COL_RANGE, ssd130x->col_offset,
+		   ssd130x->col_offset + columns - 1,
+		3, SSD132X_SET_ROW_RANGE, 0x00, ssd130x->height - 1,
+		2, SSD132X_SET_CLOCK_FREQ, dclk,
+		2, SSD1322_SET_MULTIPLEX_RATIO, ssd130x->height - 1,
+		2, SSD132X_SET_DISPLAY_OFFSET, 0x00,
+		2, SSD132X_SET_DISPLAY_START, 0x00,
+		3, SSD13XX_SET_SEG_REMAP, remap, remap_b,
+		2, SSD132X_SET_GPIO, 0x00,
+		2, SSD132X_SET_FUNCTION_SELECT_A, 0x01,
+		3, SSD1322_SET_DISPLAY_ENHANCE_A, 0xa0, 0xfd,
+		2, SSD1322_SET_MASTER_CONTRAST, 0x0f,
+		1, SSD132X_SELECT_DEFAULT_TABLE,
+		2, SSD132X_SET_PHASE_LENGTH, 0xe2,
+		3, SSD1322_SET_DISPLAY_ENHANCE_B, 0xa2, 0x20,
+		2, SSD1322_SET_PRECHARGE_VOLTAGE, 0x1f,
+		2, SSD132X_SET_PRECHARGE_PERIOD, 0x08,
+		2, SSD130X_SET_VCOMH_VOLTAGE, 0x07,
+		1, SSD1322_SET_DISPLAY_NORMAL,
+		1, SSD1322_EXIT_PARTIAL_DISPLAY,
+		0,
+	};
+
+	ret = ssd130x_run_cmd_seq(ssd130x, cmds);
+	if (ret < 0)
+		return ret;
+
+	return ssd1322_set_contrast(ssd130x, ssd130x->contrast);
+}
+
 static int ssd130x_set_contrast(struct ssd130x_device *ssd130x, u32 brightness)
 {
 	return ssd130x_write_cmd(ssd130x, 2, SSD13XX_CONTRAST, brightness);
@@ -759,15 +850,22 @@ const struct ssd130x_deviceinfo ssd130x_variants[] = {
 	},
 	/* ssd132x family */
 	[SSD1322_ID] = {
+		.default_dclk_div = 2,
+		.default_dclk_frq = 9,
 		.default_width = 480,
 		.default_height = 128,
+		.segment_width = 4,
+		.cmd_params_are_data = true,
+		.needs_write_ram = true,
+		.nibble_hi_first = true,
 		.family_id = SSD132X_FAMILY,
-		.init = ssd132x_init,
-		.set_contrast = ssd130x_set_contrast,
+		.init = ssd1322_init,
+		.set_contrast = ssd1322_set_contrast,
 	},
 	[SSD1325_ID] = {
 		.default_width = 128,
 		.default_height = 80,
+		.segment_width = 2,
 		.family_id = SSD132X_FAMILY,
 		.init = ssd132x_init,
 		.set_contrast = ssd130x_set_contrast,
@@ -775,6 +873,7 @@ const struct ssd130x_deviceinfo ssd130x_variants[] = {
 	[SSD1327_ID] = {
 		.default_width = 128,
 		.default_height = 128,
+		.segment_width = 2,
 		.family_id = SSD132X_FAMILY,
 		.init = ssd132x_init,
 		.set_contrast = ssd130x_set_contrast,
@@ -907,12 +1006,13 @@ static int ssd132x_update_rect(struct ssd130x_device *ssd130x,
 			       struct drm_rect *rect, u8 *buf,
 			       u8 *data_array)
 {
-	unsigned int segment_width = SSD132X_SEGMENT_WIDTH;
-	unsigned int col = rect->x1 / segment_width;
+	unsigned int segment_width = ssd130x->device_info->segment_width;
+	unsigned int col = ssd130x->col_offset + rect->x1 / segment_width;
 	unsigned int row = rect->y1;
 	unsigned int width = drm_rect_width(rect);
 	unsigned int height = drm_rect_height(rect);
 	unsigned int columns = DIV_ROUND_UP(width, segment_width);
+	unsigned int pitch = DIV_ROUND_UP(width, SSD132X_PIXELS_PER_BYTE);
 	unsigned int rows = height;
 	struct drm_device *drm = &ssd130x->drm;
 	u32 array_idx = 0;
@@ -929,10 +1029,9 @@ static int ssd132x_update_rect(struct ssd130x_device *ssd130x,
 	 * Each Segment has a 4-bit pixel and each Common output has a
 	 * row of pixels. When using the (default) horizontal address
 	 * increment mode, each byte of data sent to the controller has
-	 * two Segments (e.g: SEG0 and SEG1) that are stored in the lower
-	 * and higher nibbles of a single byte representing one column.
-	 * That is, the first byte are SEG0 (D0[3:0]) and SEG1 (D0[7:4]),
-	 * the second byte are SEG2 (D1[3:0]) and SEG3 (D1[7:4]) and so on.
+	 * two Segments (e.g: SEG0 and SEG1) stored in the lower and
+	 * higher nibbles of a byte, or the reverse when nibble_hi_first
+	 * is set. Each column address covers segment_width Segments.
 	 */
 
 	/* Set address range for horizontal addressing mode */
@@ -944,20 +1043,27 @@ static int ssd132x_update_rect(struct ssd130x_device *ssd130x,
 	if (ret < 0)
 		return ret;
 
+	if (ssd130x->device_info->needs_write_ram) {
+		ret = ssd130x_write_cmd(ssd130x, 1, SSD1322_WRITE_RAM);
+		if (ret < 0)
+			return ret;
+	}
+
 	for (i = 0; i < height; i++) {
 		/* Process pair of pixels and combine them into a single byte */
-		for (j = 0; j < width; j += segment_width) {
+		for (j = 0; j < width; j += SSD132X_PIXELS_PER_BYTE) {
 			u8 n1 = buf[i * width + j];
-			u8 n2 = buf[i * width + j + 1];
+			u8 n2 = j + 1 < width ? buf[i * width + j + 1] : 0;
 
-			data_array[array_idx++] = (n2 & 0xf0) | (n1 >> 4);
+			if (ssd130x->device_info->nibble_hi_first)
+				data_array[array_idx++] = (n1 & 0xf0) | (n2 >> 4);
+			else
+				data_array[array_idx++] = (n2 & 0xf0) | (n1 >> 4);
 		}
 	}
 
 	/* Write out update in one go since horizontal addressing mode is used */
-	ret = ssd130x_write_data(ssd130x, data_array, columns * rows);
-
-	return ret;
+	return ssd130x_write_data(ssd130x, data_array, pitch * rows);
 }
 
 static int ssd133x_update_rect(struct ssd130x_device *ssd130x,
@@ -1088,13 +1194,15 @@ static void ssd130x_clear_screen(struct ssd130x_device *ssd130x, u8 *data_array)
 
 static void ssd132x_clear_screen(struct ssd130x_device *ssd130x, u8 *data_array)
 {
-	unsigned int columns = DIV_ROUND_UP(ssd130x->width, SSD132X_SEGMENT_WIDTH);
+	unsigned int columns = DIV_ROUND_UP(ssd130x->width,
+					    ssd130x->device_info->segment_width);
+	unsigned int pitch = DIV_ROUND_UP(ssd130x->width, SSD132X_PIXELS_PER_BYTE);
 	unsigned int height = ssd130x->height;
 	int ret;
 
-	memset(data_array, 0, columns * height);
+	memset(data_array, 0, pitch * height);
 
-	ret = ssd132x_set_col_range(ssd130x, 0, columns);
+	ret = ssd132x_set_col_range(ssd130x, ssd130x->col_offset, columns);
 	if (ret < 0)
 		return;
 
@@ -1102,8 +1210,14 @@ static void ssd132x_clear_screen(struct ssd130x_device *ssd130x, u8 *data_array)
 	if (ret < 0)
 		return;
 
+	if (ssd130x->device_info->needs_write_ram) {
+		ret = ssd130x_write_cmd(ssd130x, 1, SSD1322_WRITE_RAM);
+		if (ret < 0)
+			return;
+	}
+
 	/* Write out update in one go since horizontal addressing mode is used */
-	ssd130x_write_data(ssd130x, data_array, columns * height);
+	ssd130x_write_data(ssd130x, data_array, pitch * height);
 }
 
 static void ssd133x_clear_screen(struct ssd130x_device *ssd130x, u8 *data_array)
@@ -1171,12 +1285,13 @@ static int ssd132x_fb_blit_rect(struct drm_framebuffer *fb,
 				struct drm_format_conv_state *fmtcnv_state)
 {
 	struct ssd130x_device *ssd130x = drm_to_ssd130x(fb->dev);
+	unsigned int segment_width = ssd130x->device_info->segment_width;
 	unsigned int dst_pitch;
 	struct iosys_map dst;
 
 	/* Align x to display segment boundaries */
-	rect->x1 = round_down(rect->x1, SSD132X_SEGMENT_WIDTH);
-	rect->x2 = min_t(unsigned int, round_up(rect->x2, SSD132X_SEGMENT_WIDTH),
+	rect->x1 = round_down(rect->x1, segment_width);
+	rect->x2 = min_t(unsigned int, round_up(rect->x2, segment_width),
 			 ssd130x->width);
 
 	dst_pitch = drm_rect_width(rect);
@@ -1737,14 +1852,14 @@ static int ssd132x_crtc_atomic_check(struct drm_crtc *crtc,
 	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 	struct ssd130x_crtc_state *ssd130x_state = to_ssd130x_crtc_state(crtc_state);
-	unsigned int columns = DIV_ROUND_UP(ssd130x->width, SSD132X_SEGMENT_WIDTH);
+	unsigned int pitch = DIV_ROUND_UP(ssd130x->width, SSD132X_PIXELS_PER_BYTE);
 	int ret;
 
 	ret = drm_crtc_helper_atomic_check(crtc, state);
 	if (ret)
 		return ret;
 
-	ssd130x_state->data_array = kmalloc_array(columns, ssd130x->height, GFP_KERNEL);
+	ssd130x_state->data_array = kmalloc_array(pitch, ssd130x->height, GFP_KERNEL);
 	if (!ssd130x_state->data_array)
 		return -ENOMEM;
 
diff --git a/drivers/gpu/drm/solomon/ssd130x.h b/drivers/gpu/drm/solomon/ssd130x.h
index c0d2397dd4e..44d61e781e0 100644
--- a/drivers/gpu/drm/solomon/ssd130x.h
+++ b/drivers/gpu/drm/solomon/ssd130x.h
@@ -56,6 +56,8 @@ struct ssd130x_deviceinfo {
 	u32 default_dclk_frq;
 	u32 default_width;
 	u32 default_height;
+	/* Number of horizontal pixels per column address (ssd132x family) */
+	u32 segment_width;
 	bool need_pwm;
 	bool need_chargepump;
 	bool page_mode_only;
@@ -64,6 +66,13 @@ struct ssd130x_deviceinfo {
 	 * instead of as further command bytes.
 	 */
 	bool cmd_params_are_data;
+	/* Whether a Write RAM command precedes pixel data (ssd132x family) */
+	bool needs_write_ram;
+	/*
+	 * Whether 4-bit grayscale bytes pack the leftmost pixel in the high
+	 * nibble instead of the low nibble (ssd132x family).
+	 */
+	bool nibble_hi_first;
 
 	enum ssd130x_family_ids family_id;
 
-- 
2.53.0

