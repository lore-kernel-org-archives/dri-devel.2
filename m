Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9595A606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:53:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PP+tn4QZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5D7C10E3B1;
	Mon, 21 Dec 2026 21:53:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC16A10EA26
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 21:53:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1B59161F12;
 Mon, 21 Dec 2026 21:53:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797890000;
 b=ptlM31ZLjshH5HGylJC9Yv3yavtgmMquGxd/Zqu8lU66a+K+qX/ZvYNpp5emumQwKIKe
 +q1bd4/BkzUOjuW85ZnaQXmQbM3+Tm2pghK/aSSNxqmr7Do8qOfjT5nep5RW4zS23Ca02
 arjJwFxjgHQgF3iXzXUa9TXVJLP51QgpeF6Sbb6Ivf8QyxbgkggNy2WHHo282z7LY94dm
 xBca7eztWNuyXnZZm4OQbjfKBkgcMBr0A+1GrRI03GhgC5bwss2QMZLdpTV/To8PZmH+v
 d4UwVagOtOz1LrYLMzc3YPKvVviahJOqPcXsdNwg5TxhryLEtYHYdTQYL2J+Wu6RSmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797890000;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=pRxWdPdSTWm5akdS0qhi3tT92sTFK65yNL6TdNrwSZ4=;
 b=VSpLLrE+ojiz9XcHQzIOJ2XPPwe+7JDEIa9naAFdDvwOJIWmpI/W12WL9TRjRBQZchiw
 Cfbb2VKH6HvMdy8ckRb/lC2Fh3MHwyGEdx7G2EHf6b+XLafkY9M07MVTC7jEZEp4KW6XV
 swlNo6tWQteSR9v5qWh9vQUmWBxhtpHGwAHRsl/Cv8kOibh6v5cNTCK8xpQl9ebQ4Klu4
 +jpX8HdfAJT0PAbF7O81S6GV3txjlnzgBbZtq9MnAA1uY63Hi6gFuyzCwrseujN8BZXxq
 TRy9ch4y7I1uwly1F3M3TrnxC8GCcGzP4/8ut4X92WhDIdHo8Wvb3fZGe6fNQmMLUEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1D2BB1F000DC;
 Mon, 21 Dec 2026 21:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797890000;
 bh=pRxWdPdSTWm5akdS0qhi3tT92sTFK65yNL6TdNrwSZ4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=PP+tn4QZC7F43KYJl3uNGahrbblpcQVgCRzY5+KGrvXCImDDj4UNGonVlk3dg29rP
 mtc5oxlQpxYEwt1d0M6pnDcru4SokvMVpByx2uvVIPcOoH5NOt7Ao7OAuI3iGugIhv
 i9fSdTSDshVNpSFuDB02kJreOiJOs20MOWYinUmpIRQilK3jkiJkiMcSUE0nPtqxQf
 HmqZT4bGhMKl6JgAA1j9om9/fhYa4bUYzWoEjr6PQVN/JsASiz9IUYrCgrchbj12BJ
 unTNYtSlLkaQCR5oOYkSZ7RVDkS3NLCJg65YDzt9Ic5xRHhiEnariBHwz6CuNUSc1D
 nLNbs9BKJrLOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A597C564AD;
 Mon, 21 Dec 2026 21:53:19 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 14:53:20 -0700
Subject: [PATCH v2 4/5] drm/vkms: Add KUnit tests for RGB332 and BGR233
 writeback conversion
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-rgb565-test-v2-4-f6826e52c6f8@gmail.com>
References: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
In-Reply-To: <20261221-rgb565-test-v2-0-f6826e52c6f8@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sidharth Saha <ssaha2000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797889998; l=5593;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=4U+IM6mC6os3j/pFOtVVRn/ibq8u4HJu06jin4qDRv8=;
 b=vNa8+bAlHvL+81RvfuEejl+M6qfrEzrJI5RTu7xqI6LUzbUxjoY+V3fME/x0zVbdVgJ9Xwn1q
 odX0o/Y5smsD7QxQCbDwnAlD5w/iMHySugzxDev4/3dgiC2YABE6ajJ
X-Developer-Key: i=ssaha2000@gmail.com; a=ed25519;
 pk=wMWW9xOklVZkO7Yh4yIXvhVVRs/3ROsqgjTt8XBGybI=
X-Endpoint-Received: by B4 Relay for ssaha2000@gmail.com/20261116 with
 auth_id=1541
X-Original-From: Sidharth Saha <ssaha2000@gmail.com>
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
Reply-To: ssaha2000@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sidharth Saha <ssaha2000@gmail.com>

Test argb_u16_to_RGB332() and argb_u16_to_BGR233(), which reduce 16-bit
channels to 3/3/2 bits. Cases cover the 0x8000 midpoint, inputs on
either side of the first rounding step for both 3- and 2-bit channels,
and a round trip using values produced by the read conversion.

Make both functions visible to KUnit so the tests can call them.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 51 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
 3 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index 6a61fb3c7c97..6dd264b1e50b 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -362,12 +362,63 @@ static void vkms_format_test_argb_u16_from_BGR233(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
 }
 
+struct u8_write_case {
+	const char *name;
+	struct pixel_argb_u16 in;
+	u8 rgb332, bgr233;	/* expected output, packed both ways */
+};
+
+static struct u8_write_case u8_write_cases[] = {
+	{ "zero",       { .a = 0xffff, .r = 0,      .g = 0,      .b = 0      }, 0x00, 0x00 },
+	{ "max",        { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xff, 0xff },
+	{ "red-only",   { .a = 0xffff, .r = 0xffff, .g = 0,      .b = 0      }, 0xe0, 0x07 },
+	{ "green-only", { .a = 0xffff, .r = 0,      .g = 0xffff, .b = 0      }, 0x1c, 0x38 },
+	{ "blue-only",  { .a = 0xffff, .r = 0,      .g = 0,      .b = 0xffff }, 0x03, 0xc0 },
+	/* r=4, g=4, b=2 */
+	{ "midpoint",   { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x92, 0xa4 },
+	/* r=1, g=0, b=0 */
+	{ "steps-1",    { .a = 0xffff, .r = 4682,   .g = 4681,   .b = 10922  }, 0x20, 0x01 },
+	/* r=0, g=1, b=1 */
+	{ "steps-2",    { .a = 0xffff, .r = 4681,   .g = 4682,   .b = 10923  }, 0x05, 0x48 },
+	/* r=4, g=5, b=2 */
+	{ "round-trip", { .a = 0xffff, .r = 37449,  .g = 46811,  .b = 43690  }, 0x96, 0xac },
+	/* r=7, g=4, b=0 */
+	{ "distinct",   { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0      }, 0xf0, 0x27 },
+};
+
+static void vkms_format_test_u8_write_case_desc(struct u8_write_case *t, char *desc)
+{
+	snprintf(desc, KUNIT_PARAM_DESC_SIZE, "%s", t->name);
+}
+
+KUNIT_ARRAY_PARAM(u8_write, u8_write_cases, vkms_format_test_u8_write_case_desc);
+
+static void vkms_format_test_argb_u16_to_RGB332(struct kunit *test)
+{
+	const struct u8_write_case *c = test->param_value;
+	u8 out;
+
+	argb_u16_to_RGB332(&out, &c->in);
+	KUNIT_EXPECT_EQ(test, out, c->rgb332);
+}
+
+static void vkms_format_test_argb_u16_to_BGR233(struct kunit *test)
+{
+	const struct u8_write_case *c = test->param_value;
+	u8 out;
+
+	argb_u16_to_BGR233(&out, &c->in);
+	KUNIT_EXPECT_EQ(test, out, c->bgr233);
+}
+
 static struct kunit_case vkms_format_test_cases[] = {
 	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_RGB565, rgb565_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_BGR565, rgb565_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_RGB332, u8_read_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_BGR233, u8_read_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_RGB332, u8_write_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_BGR233, u8_write_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index d37a0f15aa89..ed76d926bb88 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -717,7 +717,7 @@ VISIBLE_IF_KUNIT void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_
 }
 EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR565);
 
-static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	u16 r, g, b;
 
@@ -725,8 +725,9 @@ static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*out_pixel = r << 5 | g << 2 | b;
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_RGB332);
 
-static void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	u16 r, g, b;
 
@@ -734,6 +735,7 @@ static void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*out_pixel = b << 6 | g << 3 | r;
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR233);
 
 /**
  * vkms_writeback_row() - Generic loop for all supported writeback format. It is executed just
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index e23f4e810ed9..368b778592d4 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -20,6 +20,8 @@ void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
 struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
+void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 #endif
 
 #endif /* _VKMS_FORMATS_H_ */

-- 
2.53.0


