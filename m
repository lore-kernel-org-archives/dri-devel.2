Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66205606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFX6FlKW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33DFA10E41F;
	Fri, 25 Dec 2026 23:16:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4204510E41F
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:16:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2128E4426D;
 Fri, 25 Dec 2026 23:16:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798240612;
 b=W5O6oJx/tqagONvgRmxDybEHaD8wS6LfG0L6fEhD3gbndH4ccuu5q8s5cPfLnhFQP7V8
 Z9Hkw8ROIHI2Ht7h+xboaPpS5LuGNJ9v8oI3iCSveLNU8/oSP8/ZyL/6glAzhxcDpu7Fw
 v3wU0QVBoTsU7VYltRJklNnAQuFPrP2DjhZFhQZdquSeVILb/GYkb1hbkBeuKGqazHdJe
 7NjNZvbB6MOdF8ndqh4DzPogVvOdRxup4jHsH+jTBjrMIp0/Ht4UPK5aEkvbX6taiT9S9
 qj01D3uOrHFzMBsCMxJ4fuPufIQY2z4cpFBwnxAeQ+8fCBFyopT4Zc1CJBVKe/fbpYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798240612;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=/UYWFGxk5wH2x874Q9Axj5dnm2+X2DF7bxCtThpeH4U=;
 b=AC5T7nz7tZmc3LUkIr/S0ZwhHQxnqSwRYAd6Wda2PVZpwN8JsSUDN/bOMPzusnrsLcRE
 gYfqjPEYJAFIcF03ocIXfyHNgRgrbvCGLU5jLJgKJrxUw2jHaf6bylhrulKoLQww0eY9W
 TLoFHJWYzgBoDZb2ziyPVVvUc/qyVkAWYMUN+B4m/SdfemlpCpz+AZc7Z4ZXIISPnXULc
 WFT2vGEp+lihx7DgkTWjGIFX+UvsGVbrsHfhyoNymvXcr2jd3NDBdbtgkiIESwTuJdN2s
 h7f8LhjjUpkFXCvwcJJKWr+wf8BdzuhtgzVkGC425/DsYJIVlZQeWd8VzQyFIM2JnZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C259E1F000DB;
 Fri, 25 Dec 2026 23:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798240612;
 bh=/UYWFGxk5wH2x874Q9Axj5dnm2+X2DF7bxCtThpeH4U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=PFX6FlKWtxEJxu7qky29AKeMkM29x8VKHveOKL3cxejeas91C5ih7mvUHgbAZvlr2
 fBzufF+f+bs923Kf19lOFoVP/yp+hhx1+1iHEgceqMNsk6g5gizYxtklikepTyN2Q3
 C1YUFel5AYgKPgjVdCn5AfXUFblz+RzSlffws8MdpZzSXAE4YLsF+JI3k446rUUERx
 lhoULTwE+aoXWj74BPD4dFLhyNpx2skKxSr+Aa3lQd7uN7uai0dn9iBfhC6sD5o4mL
 M0hHC2LX9wcTvQU9JiOIyNttNTpfJO7HMgs4qej8deA8cuSgH5ho9WYpifehKmojK3
 8AksnOomJOlbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4F51457AA3;
 Fri, 25 Dec 2026 23:16:50 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 16:16:31 -0700
Subject: [PATCH v3 2/3] drm/vkms: Add KUnit tests for RGB332 and BGR233
 read conversions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-rgb565-test-v3-2-9415d61c3173@gmail.com>
References: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
In-Reply-To: <20261225-rgb565-test-v3-0-9415d61c3173@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sidharth Saha <ssaha2000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798240609; l=5234;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=p7J1kRilQt27OrFRpvP/jg7A47sxlIbItSJw+TBpq3Y=;
 b=GwrOE5X9TtcI70XvpU/QbFBx5ulqpbXlYJxXWg8Xz2rLlhWCXlQlUa07DNfq/5QMn1y8tSXgq
 w6dLW5hDj9lBq02H1w0TQvEymhWdYhsHDAHMCAVdQsS8DcQovnPzMUc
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

Test argb_u16_from_RGB332() and argb_u16_from_BGR233(), which expand
3/3/2-bit channels to 16 bits, using the same table-driven layout as
the writeback test. The expected values are computed by hand and
include channel values 4-6, where the result must be rounded up.

Make both functions visible to KUnit.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 40 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
 3 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index 0cbd524711c2..4364d292b265 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -353,9 +353,49 @@ static void vkms_format_test_argb_u16_to_packed(struct kunit *test)
 	KUNIT_EXPECT_MEMEQ(test, out, &expected, c->width);
 }
 
+struct u8_read_case {
+	const char *name;
+	struct pixel_argb_u16 (*read)(u8 pixel);   /* which converter to test */
+	u8 in;
+	u16 r, g, b;                               /* expected result */
+};
+
+static const struct u8_read_case u8_read_cases[] = {
+	{ "RGB332/zero",       argb_u16_from_RGB332, 0x00,     0,     0,     0 },
+	{ "RGB332/max",        argb_u16_from_RGB332, 0xff, 65535, 65535, 65535 },
+	{ "RGB332/red-only",   argb_u16_from_RGB332, 0xe0, 65535,     0,     0 },
+	{ "RGB332/green-only", argb_u16_from_RGB332, 0x1c,     0, 65535,     0 },
+	{ "RGB332/blue-only",  argb_u16_from_RGB332, 0x03,     0,     0, 65535 },
+	{ "RGB332/low-steps",  argb_u16_from_RGB332, 0x29,  9362, 18724, 21845 }, /* r=1 g=2 b=1 */
+	{ "RGB332/round-up",   argb_u16_from_RGB332, 0x96, 37449, 46811, 43690 }, /* r=4 g=5 b=2 */
+	{ "RGB332/mixed",      argb_u16_from_RGB332, 0xcc, 56173, 28086,     0 }, /* r=6 g=3 b=0 */
+	{ "BGR233/zero",       argb_u16_from_BGR233, 0x00,     0,     0,     0 },
+	{ "BGR233/max",        argb_u16_from_BGR233, 0xff, 65535, 65535, 65535 },
+	{ "BGR233/red-only",   argb_u16_from_BGR233, 0x07, 65535,     0,     0 },
+	{ "BGR233/green-only", argb_u16_from_BGR233, 0x38,     0, 65535,     0 },
+	{ "BGR233/blue-only",  argb_u16_from_BGR233, 0xc0,     0,     0, 65535 },
+	{ "BGR233/low-steps",  argb_u16_from_BGR233, 0x51,  9362, 18724, 21845 }, /* r=1 g=2 b=1 */
+	{ "BGR233/round-up",   argb_u16_from_BGR233, 0xac, 37449, 46811, 43690 }, /* r=4 g=5 b=2 */
+	{ "BGR233/mixed",      argb_u16_from_BGR233, 0x1e, 56173, 28086,     0 }, /* r=6 g=3 b=0 */
+};
+
+KUNIT_ARRAY_PARAM_DESC(u8_read, u8_read_cases, name);
+
+static void vkms_format_test_argb_u16_from_u8(struct kunit *test)
+{
+	const struct u8_read_case *c = test->param_value;
+	struct pixel_argb_u16 out = c->read(c->in);
+
+	KUNIT_EXPECT_EQ(test, out.r, c->r);
+	KUNIT_EXPECT_EQ(test, out.g, c->g);
+	KUNIT_EXPECT_EQ(test, out.b, c->b);
+	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
+}
+
 static struct kunit_case vkms_format_test_cases[] = {
 	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_packed, packed_write_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_u8, u8_read_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 79e99c330533..ed76d926bb88 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -267,17 +267,19 @@ static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
 				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
 }
 
-static struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
 {
 	return channels_to_argb_u16((pixel >> 5) & 0x7, (pixel >> 2) & 0x7,
 				    pixel & 0x3, 0xffff, 3, 3, 2, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB332);
 
-static struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel)
 {
 	return channels_to_argb_u16(pixel & 0x7, (pixel >> 3) & 0x7,
 				    (pixel >> 6) & 0x3, 0xffff, 3, 3, 2, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR233);
 
 static struct pixel_argb_u16 argb_u16_from_gray8(u8 gray)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index dda4604c95b5..368b778592d4 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -18,6 +18,8 @@ struct pixel_argb_u16 argb_u16_from_yuv161616(const struct conversion_matrix *ma
 					      u16 y, u16 channel_1, u16 channel_2);
 void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
+struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
 void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 #endif

-- 
2.53.0


