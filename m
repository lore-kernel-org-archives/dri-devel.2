Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D337606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1yg2bRA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 470C910FC22;
	Tue, 22 Dec 2026 18:49:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2E6010FC27
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B982F418CB;
 Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797965335;
 b=ydiZqvrxkNVFcCFxCKcdW2L+XfiwcV+UUEr2gLOoScjxKTHhSjO+Kzo+ki4A0N3iECWu
 aWCv7cQrSDaGjGFTm6Yc7rkGNh4k7grMTv9Zzk5w7MGlWQvXjfi6GLJ4AGQd2KW6aX4Lv
 gSC3CNxs2kj9LhRBOF8Ro08Rfd1oxKCW7qMJUHUYyePx54q2rcq/fRRZ8JaFv6oOBxnXD
 OE1fnxHzk0rs27RbWfe7PK2dGRJZyA7OWmANi/lYMo5KvGtGbBChflL3T0+BUJObIfxUx
 To0NbAvze7ttFA730O0Vu7guQwAOA2X161f5fBRIxZ5aYSySgMNwXr5XpokCTT3upHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797965335;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=zKWbSgGRv+FKR3i0BFz1O/5qnk1kISMl5EMeH7+C/mQ=;
 b=CWsRrssIrdH/qQKg73ymV4FYf0U6pvDN7zNIdYWoVZLuBFysWU28XtmjHI0hGC35e/gA
 hCc9SEFWke3JLkvE+oWBliD6ebOHviGV3Y30ScpogYp23duc+LPsqNEjlKywzyMBrCr51
 89WlvF5PyBcLUIM/QjVoGKwTqdTI5alxD0uLU02eWgGjs9KWrgshbY3dp9eAEnZNAm5kv
 aOJra8L6E6hda6XcNMxPi+pmrtKoewmv96RFE8rIpdYIp0QgbA1r4K3o7XQ4xnlxXSlvE
 JN1cDTRr9B3BVBrKadJA0IqUyBTxLml2k+XLwB/71vGWGCdWSOEUhW28+xUAVlZh93g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0AD1E1F000DE;
 Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965335;
 bh=zKWbSgGRv+FKR3i0BFz1O/5qnk1kISMl5EMeH7+C/mQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=o1yg2bRAbNhJXc5Lx5s2kmFGf7Dlze/8wUGJfdrGHpQy49mExm1OCuzkCK+uaU7xt
 f39UaUnza3GxgZBt48folLppbWBnB5Z+xjXf6CF4NobE94j9dIs2DnDZfK2dIH76k1
 rbL8uW+izX35APC4R6RXnoW2LD+5lm4eENHY4sYU+xoHZS9bWL3WzMsV+KIjt10gXH
 grOCHW5HIrDyr7Uvsd+j94meIu7wwFeBlef5iv9dpnqvVnrw+/QSePvNbBG+BGAXSM
 eyZnnR9T1SKQURvdINo4LpMndk7OW0x9sP1sDiA7j14688HoTXK0g6OPn0rG7wUgDb
 q9ydsrgnu0Irw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8C06556A74;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 22 Dec 2026 21:48:53 +0300
Subject: [PATCH 4/4] drm/tests: Add KUnit tests for the DP AUX I2C adapter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-dp-i2c-10bit-v1-4-f08a46b7f6ee@protonmail.com>
References: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
In-Reply-To: <20261222-dp-i2c-10bit-v1-0-f08a46b7f6ee@protonmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Thierry Reding <treding@nvidia.com>, 
 Alex Deucher <alexander.deucher@amd.com>
Cc: Tom Chung <chiahsuan.chung@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797965332; l=5019;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=HI+WAXHiGTLpC1v9fnqdl/ILeJjnfJKn4TVbrBYSR7k=;
 b=CduErADolXypK6CHhfChDxUfGPvL7bykVNr1hjlkHCjhNGJbShbjie4a2Ks4QQneLKMcqVCdn
 17QQt/xd4OVBeSsFK0TM5NtHI/HfvsMLIWqouWg32ZOtAdu/d201RnP
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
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
Reply-To: erenozen@protonmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eren Özen <erenozen@protonmail.com>

Check that a 7-bit transfer reaches the AUX transfer hook with its
address, and that 10-bit messages, addresses above 0x7f and SMBus block
reads fail before anything is sent. Also check that the adapter does
not report 10-bit addresses or SMBus block reads.

Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/tests/Makefile             |   1 +
 drivers/gpu/drm/tests/drm_dp_helper_test.c | 120 +++++++++++++++++++++++++++++
 2 files changed, 121 insertions(+)

diff --git a/drivers/gpu/drm/tests/Makefile b/drivers/gpu/drm/tests/Makefile
index e7193b49cf91..8c89107e7780 100644
--- a/drivers/gpu/drm/tests/Makefile
+++ b/drivers/gpu/drm/tests/Makefile
@@ -10,6 +10,7 @@ obj-$(CONFIG_DRM_KUNIT_TEST) += \
 	drm_cmdline_parser_test.o \
 	drm_connector_test.o \
 	drm_damage_helper_test.o \
+	drm_dp_helper_test.o \
 	drm_dp_mst_helper_test.o \
 	drm_exec_test.o \
 	drm_format_helper_test.o \
diff --git a/drivers/gpu/drm/tests/drm_dp_helper_test.c b/drivers/gpu/drm/tests/drm_dp_helper_test.c
new file mode 100644
index 000000000000..64271769a45c
--- /dev/null
+++ b/drivers/gpu/drm/tests/drm_dp_helper_test.c
@@ -0,0 +1,120 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Test cases for the I2C-over-AUX bus of the DRM DP helpers
+ */
+
+#include <kunit/test.h>
+
+#include <linux/i2c.h>
+
+#include <drm/display/drm_dp_helper.h>
+
+struct drm_dp_i2c_test_aux {
+	struct drm_dp_aux aux;
+	unsigned int transfers;
+	unsigned int address;
+};
+
+static ssize_t drm_dp_i2c_test_transfer(struct drm_dp_aux *aux,
+					struct drm_dp_aux_msg *msg)
+{
+	struct drm_dp_i2c_test_aux *test_aux =
+		container_of(aux, struct drm_dp_i2c_test_aux, aux);
+
+	test_aux->transfers++;
+	test_aux->address = msg->address;
+	msg->reply = DP_AUX_NATIVE_REPLY_ACK | DP_AUX_I2C_REPLY_ACK;
+
+	return msg->size;
+}
+
+static struct drm_dp_i2c_test_aux *drm_dp_i2c_test_init(struct kunit *test)
+{
+	struct drm_dp_i2c_test_aux *test_aux;
+
+	test_aux = kunit_kzalloc(test, sizeof(*test_aux), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, test_aux);
+
+	test_aux->aux.name = "drm_dp_i2c_test";
+	test_aux->aux.transfer = drm_dp_i2c_test_transfer;
+	drm_dp_aux_init(&test_aux->aux);
+
+	return test_aux;
+}
+
+static void drm_test_dp_i2c_7bit_address(struct kunit *test)
+{
+	struct drm_dp_i2c_test_aux *test_aux = drm_dp_i2c_test_init(test);
+	u8 buf = 0;
+	struct i2c_msg msg = {
+		.addr = 0x50, .flags = I2C_M_RD, .len = 1, .buf = &buf,
+	};
+
+	KUNIT_EXPECT_EQ(test, i2c_transfer(&test_aux->aux.ddc, &msg, 1), 1);
+	KUNIT_EXPECT_EQ(test, test_aux->address, 0x50);
+}
+
+static void drm_test_dp_i2c_10bit_rejected(struct kunit *test)
+{
+	struct drm_dp_i2c_test_aux *test_aux = drm_dp_i2c_test_init(test);
+	u8 buf = 0;
+	struct i2c_msg msg = {
+		.addr = 0x50, .flags = I2C_M_TEN | I2C_M_RD, .len = 1, .buf = &buf,
+	};
+
+	KUNIT_EXPECT_EQ(test, i2c_transfer(&test_aux->aux.ddc, &msg, 1), -EINVAL);
+	KUNIT_EXPECT_EQ(test, test_aux->transfers, 0);
+}
+
+static void drm_test_dp_i2c_address_above_7bit_rejected(struct kunit *test)
+{
+	struct drm_dp_i2c_test_aux *test_aux = drm_dp_i2c_test_init(test);
+	u8 buf[2] = {};
+	struct i2c_msg msgs[] = {
+		{ .addr = 0x50, .len = 1, .buf = &buf[0] },
+		{ .addr = 0x150, .flags = I2C_M_RD, .len = 1, .buf = &buf[1] },
+	};
+
+	KUNIT_EXPECT_EQ(test, i2c_transfer(&test_aux->aux.ddc, msgs, 2), -EINVAL);
+	KUNIT_EXPECT_EQ(test, test_aux->transfers, 0);
+}
+
+static void drm_test_dp_i2c_block_read_rejected(struct kunit *test)
+{
+	struct drm_dp_i2c_test_aux *test_aux = drm_dp_i2c_test_init(test);
+	union i2c_smbus_data data = {};
+
+	KUNIT_EXPECT_EQ(test, i2c_smbus_xfer(&test_aux->aux.ddc, 0x50, 0, I2C_SMBUS_READ,
+					     0, I2C_SMBUS_BLOCK_DATA, &data), -EOPNOTSUPP);
+	KUNIT_EXPECT_EQ(test, test_aux->transfers, 0);
+}
+
+static void drm_test_dp_i2c_functionality(struct kunit *test)
+{
+	struct drm_dp_i2c_test_aux *test_aux = drm_dp_i2c_test_init(test);
+	struct i2c_adapter *ddc = &test_aux->aux.ddc;
+
+	KUNIT_EXPECT_TRUE(test, i2c_check_functionality(ddc, I2C_FUNC_I2C));
+	KUNIT_EXPECT_FALSE(test, i2c_check_functionality(ddc, I2C_FUNC_10BIT_ADDR));
+	KUNIT_EXPECT_FALSE(test, i2c_check_functionality(ddc, I2C_FUNC_SMBUS_READ_BLOCK_DATA));
+	KUNIT_EXPECT_FALSE(test, i2c_check_functionality(ddc, I2C_FUNC_SMBUS_BLOCK_PROC_CALL));
+}
+
+static struct kunit_case drm_dp_i2c_tests[] = {
+	KUNIT_CASE(drm_test_dp_i2c_7bit_address),
+	KUNIT_CASE(drm_test_dp_i2c_10bit_rejected),
+	KUNIT_CASE(drm_test_dp_i2c_address_above_7bit_rejected),
+	KUNIT_CASE(drm_test_dp_i2c_block_read_rejected),
+	KUNIT_CASE(drm_test_dp_i2c_functionality),
+	{ }
+};
+
+static struct kunit_suite drm_dp_i2c_test_suite = {
+	.name = "drm_dp_i2c",
+	.test_cases = drm_dp_i2c_tests,
+};
+
+kunit_test_suite(drm_dp_i2c_test_suite);
+
+MODULE_DESCRIPTION("Test cases for the DRM DP I2C-over-AUX bus");
+MODULE_LICENSE("GPL");

-- 
2.56.1


