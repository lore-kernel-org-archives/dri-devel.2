Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01187606A682
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iar9fqgl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56CA310F071;
	Tue, 22 Dec 2026 20:20:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7886D10F051
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:20:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 867B8605E8;
 Tue, 22 Dec 2026 20:20:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797970805;
 b=G+QOuxEHz1xAa8QGR4+k4dL1hTB7Fze5+FbRw7boqnXs8Bv1wBsIjAhnt7RkzdbVNJSG
 MnEGpUltiQKYVNBKEgB7bN6ZQpu4z3aEXK755RmXBaxJJJ50XCKekm7mLDWAmgWRz8bF9
 +i5Jqo8LE3Om8S/7+dqsisxPI9nZ00bEgN0aJh7ELefpiaU/qfVgLfmmPppmgfbl2M9fA
 24paFmKr4+Ql0Br4+n/9b95MRnHaeD1amaoGneCgamBgbOskHoCWbEmDy5oB/3f37NFue
 O+LDA8aqB5jIMrcKT0daXcucC2GMgHgMMU9XbLNUzgGFYiWbFSoLBT9V6fRF09wqxMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797970805;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Qzbi7VIM1W6rQj8f1UAJvpMsrxOtViQcNS1EBOpN9ZY=;
 b=u22woN74kjioWbfM7Ahr8uAfS2kTkCtlQLqKq9biGhqGQbyTXN42QUzg+NduHMykaorh
 MhbDXzb7Ef3Z42/guQJ15bmKP46/IwWYoa7WhGJHQZ6XJFFr+BXnBe/yBg6jry4ZGSTO4
 OeepIMDbSC3yB7O1qOgIlJcIdcjPqNuGhhvVaNV0clI/E4ZzGA6Y6h7bYAvqgwapnl+RR
 F/eWKDtgrWDipVYgTTsbGYD4NLW8kafoFOpPhc9MhAIASFyeRQ/uBMoydx21X3JhhHRSy
 /k4QkeQBWt23AhPJOkSD1Nib53wiAoM7rNk++COok3mhmXSKXdx1O8H1/ahLYr7wDzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 83D821F000E7;
 Tue, 22 Dec 2026 20:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797970805;
 bh=Qzbi7VIM1W6rQj8f1UAJvpMsrxOtViQcNS1EBOpN9ZY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=iar9fqglPmwbFnbN0auwzhv2uxDXSU1e8Fx+Tfwd1N4dFUSL4m9jQ9fO2+OnLcrTP
 XPkqxox+dVRxbbwK47zbjpfA9wF42T/yMw8n6mIbb5/FaXH+SIszTugbQlkwjWArrL
 Z9IdhJYYqX96ih+cKDPe4Vme4H5VY0TkIPt2vyc28tIRs/jYDqbyjt5mi27E9VkhbX
 T2VaV+BpJ0ba9FZUlk1Nou535kOQL+A/3Pz/43gNzsNsYtTKU5ggh/SvNpUogsMvCi
 hjdnHabGd8HjB6UU920M8j/WyxCImSayJ6CwnzbFltgQQiAHGRXBtwZOwx5ZhD+0TP
 4GuNsnmtxnZbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 05EC556AB6;
 Tue, 22 Dec 2026 20:20:04 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?=
 <devnull+erenozen.protonmail.com@kernel.org>
Date: Tue, 22 Dec 2026 23:19:45 +0300
Subject: [PATCH 2/2] drm/tests: Add KUnit tests for the MST remote I2C
 request limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-dp-mst-i2c-len-v1-2-1566eb2224e5@protonmail.com>
References: <20261222-dp-mst-i2c-len-v1-0-1566eb2224e5@protonmail.com>
In-Reply-To: <20261222-dp-mst-i2c-len-v1-0-1566eb2224e5@protonmail.com>
To: Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Sam McNally <sammc@chromium.org>, Imre Deak <imre.deak@intel.com>, 
 Wayne Lin <Wayne.Lin@amd.com>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797970802; l=6420;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=I4UavF9YEpnqtjGQgQmTSg6ml38d7Yr7103VTY5eyAo=;
 b=JU6R9cEiAYjkgv3eBscqFKWJVevzeb1zKFYwXpdCiNaoHe4bh6UwNyNLfl1lLNAicMPwUyUim
 9DNV1dizOxxBRooE/KAe2IjEvvCJZGDvD2b0FvH2FS4pZpsha1/DwB2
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

Export remote_i2c_read_ok() and remote_i2c_write_ok() for tests as
drm_dp_mst_remote_i2c_read_ok() and drm_dp_mst_remote_i2c_write_ok().
Check that requests that don't fit in the sideband message buffer, or
have more than 3 writes, are rejected, and that the largest ones that
fit are accepted.

Signed-off-by: Eren Özen <erenozen@protonmail.com>
---
 drivers/gpu/drm/display/drm_dp_mst_topology.c      | 10 ++--
 .../gpu/drm/display/drm_dp_mst_topology_internal.h |  5 ++
 drivers/gpu/drm/tests/drm_dp_mst_helper_test.c     | 55 ++++++++++++++++++++++
 3 files changed, 66 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_mst_topology.c b/drivers/gpu/drm/display/drm_dp_mst_topology.c
index f3d39f1fbd35..9e0cc4a2c3e5 100644
--- a/drivers/gpu/drm/display/drm_dp_mst_topology.c
+++ b/drivers/gpu/drm/display/drm_dp_mst_topology.c
@@ -5810,7 +5810,7 @@ EXPORT_SYMBOL(drm_dp_mst_topology_mgr_destroy);
  */
 #define DP_REMOTE_I2C_MAX_REQ_SIZE 255
 
-static bool remote_i2c_read_ok(const struct i2c_msg msgs[], int num)
+bool drm_dp_mst_remote_i2c_read_ok(const struct i2c_msg msgs[], int num)
 {
 	/* request type, port/count, read address and read length */
 	int size = 4;
@@ -5833,8 +5833,9 @@ static bool remote_i2c_read_ok(const struct i2c_msg msgs[], int num)
 	return msgs[num - 1].flags & I2C_M_RD &&
 		msgs[num - 1].len <= 0xff;
 }
+EXPORT_SYMBOL_FOR_TESTS_ONLY(drm_dp_mst_remote_i2c_read_ok);
 
-static bool remote_i2c_write_ok(const struct i2c_msg msgs[], int num)
+bool drm_dp_mst_remote_i2c_write_ok(const struct i2c_msg msgs[], int num)
 {
 	/* request type, port, address and length, then the data */
 	int max_len = DP_REMOTE_I2C_MAX_REQ_SIZE - 4;
@@ -5848,6 +5849,7 @@ static bool remote_i2c_write_ok(const struct i2c_msg msgs[], int num)
 
 	return !(msgs[num - 1].flags & I2C_M_RD) && msgs[num - 1].len <= max_len;
 }
+EXPORT_SYMBOL_FOR_TESTS_ONLY(drm_dp_mst_remote_i2c_write_ok);
 
 static int drm_dp_mst_i2c_read(struct drm_dp_mst_branch *mstb,
 			       struct drm_dp_mst_port *port,
@@ -5962,9 +5964,9 @@ static int drm_dp_mst_i2c_xfer(struct i2c_adapter *adapter,
 	if (!mstb)
 		return -EREMOTEIO;
 
-	if (remote_i2c_read_ok(msgs, num)) {
+	if (drm_dp_mst_remote_i2c_read_ok(msgs, num)) {
 		ret = drm_dp_mst_i2c_read(mstb, port, msgs, num);
-	} else if (remote_i2c_write_ok(msgs, num)) {
+	} else if (drm_dp_mst_remote_i2c_write_ok(msgs, num)) {
 		ret = drm_dp_mst_i2c_write(mstb, port, msgs, num);
 	} else {
 		drm_dbg_kms(mgr->dev, "Unsupported I2C transaction for MST device\n");
diff --git a/drivers/gpu/drm/display/drm_dp_mst_topology_internal.h b/drivers/gpu/drm/display/drm_dp_mst_topology_internal.h
index f41c34e26be2..99e85ea8d31f 100644
--- a/drivers/gpu/drm/display/drm_dp_mst_topology_internal.h
+++ b/drivers/gpu/drm/display/drm_dp_mst_topology_internal.h
@@ -10,9 +10,12 @@
 #ifndef _DRM_DP_MST_HELPER_INTERNAL_H_
 #define _DRM_DP_MST_HELPER_INTERNAL_H_
 
+#include <linux/types.h>
+
 struct drm_dp_sideband_msg_req_body;
 struct drm_dp_sideband_msg_tx;
 struct drm_printer;
+struct i2c_msg;
 
 void
 drm_dp_encode_sideband_req(const struct drm_dp_sideband_msg_req_body *req,
@@ -22,5 +25,7 @@ int drm_dp_decode_sideband_req(const struct drm_dp_sideband_msg_tx *raw,
 void
 drm_dp_dump_sideband_msg_req_body(const struct drm_dp_sideband_msg_req_body *req,
 				  int indent, struct drm_printer *printer);
+bool drm_dp_mst_remote_i2c_read_ok(const struct i2c_msg msgs[], int num);
+bool drm_dp_mst_remote_i2c_write_ok(const struct i2c_msg msgs[], int num);
 
 #endif /* !_DRM_DP_MST_HELPER_INTERNAL_H_ */
diff --git a/drivers/gpu/drm/tests/drm_dp_mst_helper_test.c b/drivers/gpu/drm/tests/drm_dp_mst_helper_test.c
index 9e0e2fb65944..d48e02d0e7be 100644
--- a/drivers/gpu/drm/tests/drm_dp_mst_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_dp_mst_helper_test.c
@@ -7,6 +7,8 @@
 
 #include <kunit/test.h>
 
+#include <linux/i2c.h>
+
 #include <drm/display/drm_dp_mst_helper.h>
 #include <drm/drm_print.h>
 
@@ -558,11 +560,64 @@ drm_dp_mst_sideband_msg_req_desc(const struct drm_dp_mst_sideband_msg_req_test *
 KUNIT_ARRAY_PARAM(drm_dp_mst_sideband_msg_req, drm_dp_mst_sideband_msg_req_cases,
 		  drm_dp_mst_sideband_msg_req_desc);
 
+static void drm_dp_mst_i2c_msgs_init(struct i2c_msg *msgs, int num, int writes)
+{
+	int i;
+
+	for (i = 0; i < num; i++) {
+		msgs[i].flags = i < writes ? 0 : I2C_M_RD;
+		msgs[i].len = 1;
+	}
+}
+
+static void drm_test_dp_mst_remote_i2c_read_limits(struct kunit *test)
+{
+	struct i2c_msg msgs[5];
+
+	/* 4 bytes + 3 bytes and the data of each write, at most 255 */
+	drm_dp_mst_i2c_msgs_init(msgs, 2, 1);
+	msgs[0].len = 248;
+	msgs[1].len = 255;
+	KUNIT_EXPECT_TRUE(test, drm_dp_mst_remote_i2c_read_ok(msgs, 2));
+	msgs[0].len = 249;
+	KUNIT_EXPECT_FALSE(test, drm_dp_mst_remote_i2c_read_ok(msgs, 2));
+
+	drm_dp_mst_i2c_msgs_init(msgs, 3, 2);
+	msgs[0].len = 255;
+	msgs[1].len = 255;
+	KUNIT_EXPECT_FALSE(test, drm_dp_mst_remote_i2c_read_ok(msgs, 3));
+
+	/* at most 3 write transactions */
+	drm_dp_mst_i2c_msgs_init(msgs, 4, 3);
+	msgs[0].len = 240;
+	KUNIT_EXPECT_TRUE(test, drm_dp_mst_remote_i2c_read_ok(msgs, 4));
+	msgs[0].len = 241;
+	KUNIT_EXPECT_FALSE(test, drm_dp_mst_remote_i2c_read_ok(msgs, 4));
+	drm_dp_mst_i2c_msgs_init(msgs, 5, 4);
+	KUNIT_EXPECT_FALSE(test, drm_dp_mst_remote_i2c_read_ok(msgs, 5));
+}
+
+static void drm_test_dp_mst_remote_i2c_write_limits(struct kunit *test)
+{
+	struct i2c_msg msgs[1];
+
+	/* 4 bytes + the data, at most 255 */
+	drm_dp_mst_i2c_msgs_init(msgs, 1, 1);
+	msgs[0].len = 251;
+	KUNIT_EXPECT_TRUE(test, drm_dp_mst_remote_i2c_write_ok(msgs, 1));
+	msgs[0].len = 252;
+	KUNIT_EXPECT_FALSE(test, drm_dp_mst_remote_i2c_write_ok(msgs, 1));
+	msgs[0].len = 255;
+	KUNIT_EXPECT_FALSE(test, drm_dp_mst_remote_i2c_write_ok(msgs, 1));
+}
+
 static struct kunit_case drm_dp_mst_helper_tests[] = {
 	KUNIT_CASE_PARAM(drm_test_dp_mst_calc_pbn_mode, drm_dp_mst_calc_pbn_mode_gen_params),
 	KUNIT_CASE_PARAM(drm_test_dp_mst_calc_pbn_div, drm_dp_mst_calc_pbn_div_gen_params),
 	KUNIT_CASE_PARAM(drm_test_dp_mst_sideband_msg_req_decode,
 			 drm_dp_mst_sideband_msg_req_gen_params),
+	KUNIT_CASE(drm_test_dp_mst_remote_i2c_read_limits),
+	KUNIT_CASE(drm_test_dp_mst_remote_i2c_write_limits),
 	{ }
 };
 

-- 
2.56.1


