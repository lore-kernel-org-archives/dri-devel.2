Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2BE606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 15:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=O5Xp6/Eg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A22D910F315;
	Sat, 19 Dec 2026 15:38:44 +0000 (UTC)
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com
 [209.85.210.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A88FF10F2D4
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 15:38:37 +0000 (UTC)
Received: by mail-pf1-f173.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so1961074b3a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797694717; x=1798299517; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2s1dnkN5d1K5J58K8Xagsvl/jn7SpO0uYyAAZ34Gmx0=;
 b=O5Xp6/EgxlD9XrVjh7pP1sgterIHH2ZanE6lK4mnzcUEaNd58YemTthnLHe9nYMzWk
 KvXUFXOWNPxR7AntoWE1XEv7DwifHxsMIrxNiKkwEyuEk2bAgdsBT/9AHY/OXjPts1Hq
 YlWJxDpOLiJvavWbtJyjiw/vrPuNMQTdfEJ3gBiVOh0gOb69Sa2NfALPtsJ9nyv4HSnA
 pw0uIxsze5HhASzGoLm3FyZDe5ImpVggb5fKgOaw/mYnH8UjkynfMbcumlQFyXklyGwe
 D6a+CMOOp5F7FHPLrfpXP0BCYInkcYAqVmHpJI+Q347aFUyQ4jJvxQIjiEjh0RAvjtpd
 4ouA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797694717; x=1798299517;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2s1dnkN5d1K5J58K8Xagsvl/jn7SpO0uYyAAZ34Gmx0=;
 b=hO/tT/s1Ql9BakHQyJBmrNtXVVw6qPLxS0ctzsoyMrgzZ7yeMGq5ewz+jhFePkhngb
 c8pAjp6t6q68oQvjKvOIoRI6Tl+jvSYSQU6oS8tjiEhgiGVSU4RhX+X88BZonZLCuuKm
 huZgfLkurOtFJckgeBvw8FIOeRZ1iLizLVih17xoPTHfghjJK5IKOWMNnZxKNgOqApRd
 5ZRfTrV/FA1yCEjEkVHoZ6sEXdYG/ia3rYBwiy7XVoM41/42tZ707ttxpV/C2ZGwsb4d
 bqvo2vhNxX/gs8NHlTmFAdx+5Ebboc/obo2mx4LtXuIujuBNjMEscv9hcL9Ke7oXDHYT
 fPmg==
X-Gm-Message-State: AB4q+uG/A5cfx9vMMBNMBFEVAaszPMj4qiFxSvPwsTs7RlR5hNgCKp4i
 zF+0JEQvUNRDOEtQJwgRJH/599NZucstSLv649Wv62wBSAJd4Dz1tsXCRGDs1+wHGyM=
X-Gm-Gg: AZFdTZeO+6qc41JErj7iNMmERjTdnbXXnAS0agYswa0HAsZ7bQjflgg7tex1hO/+MDo
 cWozkb22jskms8et+ON87zLEZEdrgJqSiTUOUY52ycLVkzPyz/+znGDDLQbqCAf3bJJ+OmoqHKX
 VjegN6+Hdof+wWC0ZUQ0FgZfuvESYGPFTwejNrPWJqMIjTq/jiSC5RkJmn4UakrvNcK+lzr2wuH
 L9ADynAOKDgVCJvObJinva2gLXb4ojbx44zKM4fl08AMAQ/DpIZcYJGts3GvtF+3PwfmpBKGH4l
 8Tt3ifbWEL1CvO1qCna7HTa/W5s9UgCuJ7Y2YyeoPbYgmEFv+MmoyuPNH3WGUntTDZhu7/SKGUf
 eq///lg/LG3k3dyZ+n2RdFlc47y5Drss9jnaPY8zylkH6klEDdcGj9m/skEmVY0ZHgniHMjH5S5
 +s3VE6biLg+SL8ELY/0VTBEtGaAQHCgZAExFRBtnw8YNk9jqTcoAzLHdwF3tzvp0f0b38901jXi
 lFzZqoQiA1DypwxOkMyMPIZ3/0Zx5VqK/hvtYPkI81bCZYU5hgcl9vUX0bfrsgWoL6cUOaRMM6w
 uJKdq20vhEBbiJKqyXqGNjXMJe8ywaDQzQmd63BYIi2TN4Djy00X1x4J3DS9RK759SKhjGwgHgl
 I0B8SAEb4oHt85P2Ugup0UCbjaSibu3ekw3UiZ4SG8aSNBMUuVlngqwcgp6/ukMjBjh7brmwgad
 u/LrDfg/5OejareGB/8yx353hqgE9LeJ0rQzNtuw==
X-Received: by 2002:a05:6a00:ac3:b0:8f2:2d2e:e969 with SMTP id
 d2e1a72fcca58-8f2460cdcf8mr1841259b3a.18.1797694717104; 
 Sat, 19 Dec 2026 07:38:37 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au.
 [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246097ed7sm1512881b3a.7.2026.12.19.07.38.32
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 19 Dec 2026 07:38:36 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Dave Airlie <airlied@redhat.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 2/2] drm/ast: Read EDID and hotplug state from IT66121 HDMI
 transmitter
Date: Sun, 20 Dec 2026 02:38:15 +1100
Message-ID: <20261219153815.78015-3-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261219153815.78015-1-8@tle.id.au>
References: <20261219153815.78015-1-8@tle.id.au>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Raptor Blackbird feeds the video output of its AST2500 into an ITE
IT66121 HDMI transmitter and has an HDMI connector instead of a VGA
connector. The monitor's DDC lines end at the transmitter. On the bus
that the driver uses as VGA DDC bus, the transmitter's control interface
answers at address 0x4c and nothing answers at the EDID address 0x50.

The driver therefore never finds an EDID. It handles the output like a
VGA connector without a monitor and offers the default modes with a
preferred resolution of 1024x768, whatever the attached monitor
supports.

Look for the transmitter's ID registers on the DDC bus when setting up
the VGA output. If the transmitter is there, take the hotplug state from
its status register and read the EDID through its DDC master. The
register sequence for the EDID is the one of the ite-it66121 bridge
driver. That driver cannot be bound here. It needs a device-tree node
with a reset GPIO and an OF graph, which the host's device tree does not
have, and it resets and reprograms the transmitter.

The transmitter is already configured when Linux starts. It runs in DVI
mode with its analog front end set up for pixel clocks above 80 MHz.
Registers 0x62, 0x64 and 0x68 read 0x88, 0x94 and 0x00, and they stay
like that across mode changes. The modes of the test monitor, with pixel
clocks from 25.175 MHz to 148.5 MHz, all produce a picture, so leave the
configuration alone. The only registers written are those of the DDC
master.

The DDC bus is bit-banged. Retry after failed transfers, like
drm_do_probe_ddc_edid() does. After a failed EDID read, the
transmitter's DDC master does not take another command until the failed
one has been aborted. If the abort arrives while a command is still
running, the DDC master stays busy. It then takes SCL pulses on the
monitor's bus and a second abort to get it going again.

Apart from the one probe transfer, outputs without the transmitter
behave as before.

With this, my Blackbird comes up in 1920x1080 on a 4K monitor instead
of 1024x768. That monitor has a three-block EDID, so the segment pointer
gets some exercise as well.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/ast/ast_drv.h |   3 +
 drivers/gpu/drm/ast/ast_vga.c | 251 +++++++++++++++++++++++++++++++++-
 2 files changed, 252 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ast/ast_drv.h b/drivers/gpu/drm/ast/ast_drv.h
index 4f221b848..68a54b744 100644
--- a/drivers/gpu/drm/ast/ast_drv.h
+++ b/drivers/gpu/drm/ast/ast_drv.h
@@ -152,6 +152,9 @@ struct ast_connector {
 	struct drm_connector base;
 
 	enum drm_connector_status physical_status;
+
+	/* HDMI transmitter behind the VGA output, on the DDC bus */
+	bool has_it66121;
 };
 
 static inline struct ast_connector *
diff --git a/drivers/gpu/drm/ast/ast_vga.c b/drivers/gpu/drm/ast/ast_vga.c
index bc415ec91..5c0984dad 100644
--- a/drivers/gpu/drm/ast/ast_vga.c
+++ b/drivers/gpu/drm/ast/ast_vga.c
@@ -6,9 +6,240 @@
 #include <drm/drm_print.h>
 #include <drm/drm_probe_helper.h>
 
+#include <linux/delay.h>
+#include <linux/i2c.h>
+#include <linux/jiffies.h>
+
 #include "ast_ddc.h"
 #include "ast_drv.h"
 
+/*
+ * ITE IT66121 HDMI transmitter
+ *
+ * Some boards, such as the Raptor Blackbird, feed the VGA output into an
+ * IT66121 and have an HDMI connector instead of a VGA one. The monitor's DDC
+ * lines then end at the transmitter, and the transmitter's own control
+ * interface sits on what would be the VGA DDC bus. Firmware sets the
+ * transmitter up; all that is needed here is to ask it for the hotplug state
+ * and to read the EDID through its DDC master.
+ */
+
+#define AST_IT66121_I2C_ADDR		0x4c
+#define AST_IT66121_NUM_TRIES		5
+#define AST_IT66121_DDC_TIMEOUT_MS	200
+
+#define AST_IT66121_REG_VENDOR_ID0	0x00
+#define AST_IT66121_REG_SYS_STATUS	0x0e
+#define AST_IT66121_SYS_STATUS_HPD	BIT(6)
+#define AST_IT66121_REG_MASTER_SEL	0x10
+#define AST_IT66121_MASTER_SEL_HOST	BIT(0)
+#define AST_IT66121_REG_DDC_HEADER	0x11
+#define AST_IT66121_DDC_HEADER_EDID	0xa0
+#define AST_IT66121_REG_DDC_OFFSET	0x12
+#define AST_IT66121_REG_DDC_BYTE	0x13
+#define AST_IT66121_REG_DDC_SEGMENT	0x14
+#define AST_IT66121_REG_DDC_COMMAND	0x15
+#define AST_IT66121_DDC_COMMAND_EDID	0x03
+#define AST_IT66121_DDC_COMMAND_CLR	0x09
+#define AST_IT66121_DDC_COMMAND_PULSE	0x0a
+#define AST_IT66121_DDC_COMMAND_ABORT	0x0f
+#define AST_IT66121_REG_DDC_STATUS	0x16
+#define AST_IT66121_DDC_STATUS_DONE	BIT(7)
+#define AST_IT66121_DDC_STATUS_ERROR	(BIT(5) | BIT(4) | BIT(3))
+#define AST_IT66121_REG_DDC_FIFO	0x17
+#define AST_IT66121_DDC_FIFO_SIZE	32
+
+static int ast_it66121_read(struct i2c_adapter *ddc, u8 reg, u8 *buf, u16 len)
+{
+	struct i2c_msg msgs[] = {
+		{ .addr = AST_IT66121_I2C_ADDR, .len = 1, .buf = &reg },
+		{ .addr = AST_IT66121_I2C_ADDR, .flags = I2C_M_RD, .len = len, .buf = buf },
+	};
+	int ret;
+
+	ret = i2c_transfer(ddc, msgs, ARRAY_SIZE(msgs));
+	if (ret < 0)
+		return ret;
+
+	return ret == ARRAY_SIZE(msgs) ? 0 : -EIO;
+}
+
+static int ast_it66121_write(struct i2c_adapter *ddc, u8 reg, u8 val)
+{
+	u8 buf[] = { reg, val };
+	struct i2c_msg msg = { .addr = AST_IT66121_I2C_ADDR, .len = sizeof(buf), .buf = buf };
+	int ret;
+
+	ret = i2c_transfer(ddc, &msg, 1);
+	if (ret < 0)
+		return ret;
+
+	return ret == 1 ? 0 : -EIO;
+}
+
+/*
+ * Bit-banged transfers can fail spuriously on a loaded machine, which is why
+ * drm_do_probe_ddc_edid() tries several times. Do the same here, unless
+ * nothing answers at the transmitter's address.
+ */
+static int ast_it66121_read_retry(struct i2c_adapter *ddc, u8 reg, u8 *buf, u16 len)
+{
+	unsigned int i;
+	int ret;
+
+	for (i = 0; i < AST_IT66121_NUM_TRIES; ++i) {
+		ret = ast_it66121_read(ddc, reg, buf, len);
+		if (!ret || ret == -ENXIO)
+			break;
+	}
+
+	return ret;
+}
+
+static bool ast_it66121_probe(struct i2c_adapter *ddc)
+{
+	u8 id[4];
+
+	if (ast_it66121_read_retry(ddc, AST_IT66121_REG_VENDOR_ID0, id, sizeof(id)))
+		return false;
+
+	/* vendor 0x4954, device 0x612 */
+	return id[0] == 0x54 && id[1] == 0x49 && id[2] == 0x12 && (id[3] & 0x0f) == 0x06;
+}
+
+static enum drm_connector_status
+ast_it66121_detect(struct i2c_adapter *ddc, enum drm_connector_status last_status)
+{
+	u8 status;
+
+	/* Without an answer, there is no reason to assume a change. */
+	if (ast_it66121_read_retry(ddc, AST_IT66121_REG_SYS_STATUS, &status, 1))
+		return last_status;
+
+	return status & AST_IT66121_SYS_STATUS_HPD ?
+	       connector_status_connected : connector_status_disconnected;
+}
+
+static int ast_it66121_ddc_wait(struct i2c_adapter *ddc)
+{
+	unsigned long timeout = jiffies + msecs_to_jiffies(AST_IT66121_DDC_TIMEOUT_MS);
+	bool expired;
+	u8 status;
+	int ret;
+
+	for (;;) {
+		expired = time_after(jiffies, timeout);
+
+		ret = ast_it66121_read_retry(ddc, AST_IT66121_REG_DDC_STATUS, &status, 1);
+		if (ret)
+			return ret;
+		if (status & AST_IT66121_DDC_STATUS_ERROR)
+			return -EIO;
+		if (status & AST_IT66121_DDC_STATUS_DONE)
+			return 0;
+		if (expired)
+			return -ETIMEDOUT;
+
+		usleep_range(1000, 2000);
+	}
+}
+
+/*
+ * Get the DDC master ready for the next command after a failure. It keeps its
+ * error state, and ignores commands, until the failed command has been aborted.
+ * An abort that arrives while a command is still running leaves it busy for
+ * good. Clock pulses on the monitor's bus and another abort end that state.
+ */
+static void ast_it66121_ddc_recover(struct i2c_adapter *ddc)
+{
+	ast_it66121_ddc_wait(ddc);
+
+	ast_it66121_write(ddc, AST_IT66121_REG_MASTER_SEL, AST_IT66121_MASTER_SEL_HOST);
+	ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND, AST_IT66121_DDC_COMMAND_ABORT);
+	if (ast_it66121_ddc_wait(ddc) != -ETIMEDOUT)
+		return;
+
+	ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND, AST_IT66121_DDC_COMMAND_PULSE);
+	ast_it66121_ddc_wait(ddc);
+	ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND, AST_IT66121_DDC_COMMAND_ABORT);
+	ast_it66121_ddc_wait(ddc);
+}
+
+static int ast_it66121_read_edid_block(struct i2c_adapter *ddc, u8 *buf, unsigned int block,
+				       size_t len)
+{
+	unsigned int offset = (block % 2) * len;
+	unsigned int segment = block / 2;
+	size_t remain = len;
+	size_t cnt;
+	int ret;
+
+	ret = ast_it66121_write(ddc, AST_IT66121_REG_MASTER_SEL, AST_IT66121_MASTER_SEL_HOST);
+	if (ret)
+		return ret;
+	ret = ast_it66121_write(ddc, AST_IT66121_REG_DDC_HEADER, AST_IT66121_DDC_HEADER_EDID);
+	if (ret)
+		return ret;
+
+	while (remain) {
+		cnt = min_t(size_t, remain, AST_IT66121_DDC_FIFO_SIZE);
+
+		ret = ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND,
+					AST_IT66121_DDC_COMMAND_CLR);
+		if (ret)
+			return ret;
+		ret = ast_it66121_ddc_wait(ddc);
+		if (ret)
+			return ret;
+
+		ret = ast_it66121_write(ddc, AST_IT66121_REG_DDC_OFFSET, offset);
+		if (ret)
+			return ret;
+		ret = ast_it66121_write(ddc, AST_IT66121_REG_DDC_BYTE, cnt);
+		if (ret)
+			return ret;
+		ret = ast_it66121_write(ddc, AST_IT66121_REG_DDC_SEGMENT, segment);
+		if (ret)
+			return ret;
+		ret = ast_it66121_write(ddc, AST_IT66121_REG_DDC_COMMAND,
+					AST_IT66121_DDC_COMMAND_EDID);
+		if (ret)
+			return ret;
+		ret = ast_it66121_ddc_wait(ddc);
+		if (ret)
+			return ret;
+
+		/* The FIFO register does not advance the register address. */
+		ret = ast_it66121_read(ddc, AST_IT66121_REG_DDC_FIFO, buf, cnt);
+		if (ret)
+			return ret;
+
+		buf += cnt;
+		offset += cnt;
+		remain -= cnt;
+	}
+
+	return 0;
+}
+
+static int ast_it66121_get_edid_block(void *context, u8 *buf, unsigned int block, size_t len)
+{
+	struct i2c_adapter *ddc = context;
+	unsigned int i;
+	int ret;
+
+	/* The EDID core does not call again after an error, so retry here. */
+	for (i = 0; i < AST_IT66121_NUM_TRIES; ++i) {
+		ret = ast_it66121_read_edid_block(ddc, buf, block, len);
+		if (!ret || ret == -ENXIO)
+			break;
+
+		ast_it66121_ddc_recover(ddc);
+	}
+
+	return ret;
+}
+
 /*
  * Encoder
  */
@@ -26,7 +257,16 @@ static int ast_vga_connector_helper_get_modes(struct drm_connector *connector)
 	struct ast_connector *ast_connector = to_ast_connector(connector);
 	int count;
 
-	if (ast_connector->physical_status == connector_status_connected) {
+	if (ast_connector->physical_status == connector_status_connected &&
+	    ast_connector->has_it66121) {
+		const struct drm_edid *drm_edid;
+
+		drm_edid = drm_edid_read_custom(connector, ast_it66121_get_edid_block,
+						connector->ddc);
+		drm_edid_connector_update(connector, drm_edid);
+		count = drm_edid_connector_add_modes(connector);
+		drm_edid_free(drm_edid);
+	} else if (ast_connector->physical_status == connector_status_connected) {
 		count = drm_connector_helper_get_modes(connector);
 	} else {
 		drm_edid_connector_update(connector, NULL);
@@ -51,7 +291,10 @@ static int ast_vga_connector_helper_detect_ctx(struct drm_connector *connector,
 	struct ast_connector *ast_connector = to_ast_connector(connector);
 	enum drm_connector_status status;
 
-	status = drm_connector_helper_detect_from_ddc(connector, ctx, force);
+	if (ast_connector->has_it66121)
+		status = ast_it66121_detect(connector->ddc, ast_connector->physical_status);
+	else
+		status = drm_connector_helper_detect_from_ddc(connector, ctx, force);
 
 	if (status != ast_connector->physical_status)
 		++connector->epoch_counter;
@@ -118,6 +361,10 @@ int ast_vga_output_init(struct ast_device *ast)
 
 	ast_connector->physical_status = connector->status;
 
+	ast_connector->has_it66121 = ast_it66121_probe(ddc);
+	if (ast_connector->has_it66121)
+		drm_info(dev, "Using ITE IT66121 HDMI transmitter on the DDC bus\n");
+
 	ret = drm_connector_attach_encoder(connector, encoder);
 	if (ret)
 		return ret;
-- 
2.56.1

