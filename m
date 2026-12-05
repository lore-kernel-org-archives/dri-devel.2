Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496C0606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 09:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GR/2gYgP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5825510E248;
	Sat,  5 Dec 2026 09:16:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA82610E248
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 09:16:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6825441333;
 Sat,  5 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796462176;
 b=h1LAsuC3jNyCNrLGo9NNb3AdVd3Ft9hTvqWBx633FJaCpjkiSIh8iQ24oVxKkYGYR+1V
 yMsgc76PaFrjOC3H8l2uY8yZvRziAc2p7O1pp8JlmaXdVs5EUBr4FTcufs8MLvoYYAcTo
 lb5TMfdCUSF/ldOV72wGb0A70LgO/5ywvhRsBkIEDwlRf4eFj+2m1w20GsB7v2iOcLTxw
 ee6myiYjSZ92uIWNmJA3San8d0CZGs/S4Hd96HzOsgf8b51W2U6yBTClDikwRfPj5XzuX
 SbpxnT+OFI4k/RAZExHMzIItwymfFVAJo4RaLcwN5MOlbVPLhw/GSy77HoYVCEcoYsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796462176;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=60qHeoRCUbYWWGvh7ow8DiXx1cTMRiYYzsYLPYj71dg=;
 b=fg0KoJE4fZYUdE8GprCZcikx1v+eWeaN42b1AwZv9V6TuNqf7mg2Kc+vCrYSs3pzeACA
 Xv5VH7Cr70uOD4ugHYZcKZI976i7InrOqWhyhjTlPnb+rB0ZX9zPngdoaDj7RsrMPvN19
 EX+fRFePPFw7YVx7M4jXYYf+eGPKcA04jgnRmSTBjDgM3zPepr3s1PT/ztI1Y6Xkj2kwF
 1brOhjU08d/3uwtigXXl7LDOAGCyLfswhiSlQnlL7ivmh5OnGp1LkY2qz7NXIdPXGltlI
 J3ccz4AzVyvMsDhJGiJmTVUQnUD3FY52UmpQhHXUtJyNvjBfKnpHzOHY+dUcivlkY4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 9029B1F00A12;
 Sat,  5 Dec 2026 09:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796462176;
 bh=60qHeoRCUbYWWGvh7ow8DiXx1cTMRiYYzsYLPYj71dg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=GR/2gYgP5Mwh1nEq9FpjUS33HtwwvhLWvIFBkmu1hKcASFOSDHEkLxCUB4p6QVwyL
 /JAGsQ4uEZyHRiTmPM/ra2Aky+5i5e9wKUroendarvprc6djph5Ggp+qsbyH4hDh3P
 5ql43vsS9R6u10wc3quaRfys+cx+ynl+hF+32qZXn2RRA6Javkqdua7kpPJLfHLy/g
 /HjL3YpoAu2xRmWyVyeFDQNuq1F06hXdU7ZVgQedldr/N632z+c7WFnLlm/tkzX4zp
 9+bppYlvTM6O3KaLcEsLydMj41wKzUSUvIr3lM8J8lGXUYjJtJ1DTLApxvSyYkrAEt
 MTsTMd5F8zurg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2198C50252;
 Sat,  5 Dec 2026 09:16:15 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 17:16:09 +0800
Subject: [PATCH 2/2] drm/tests: Add a gray2 partial-byte regression test
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261205-patch-drm-format-helper-gray2-v1-2-af4f170ed511@gmail.com>
References: <20261205-patch-drm-format-helper-gray2-v1-0-af4f170ed511@gmail.com>
In-Reply-To: <20261205-patch-drm-format-helper-gray2-v1-0-af4f170ed511@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, 
 Marcus Folkesson <marcus.folkesson@gmail.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 =?utf-8?q?Jos=C3=A9_Exp=C3=B3sito?= <jose.exposito89@gmail.com>, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462173; l=4240;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=bh0P7IgRCjlsQx3zqYfQSS0LsfUWNFrAyNU2rrzXGcI=;
 b=vYNqicu3mWs4+0ncsZIGNKLwHR6X2YqACRE+5xDiNP1qIDoNZPFPQH8/ceQ8j5EdmsZcm/Q5N
 k4FLdzTP1RMAKjveciOobmIeyuDIsSgscuVq9aBXQOinKMw+eCru6i9
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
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
Reply-To: pavee.zheng@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pavee Zheng <pavee.zheng@gmail.com>

Add KUnit coverage for drm_fb_xrgb8888_to_gray2() for tails of one
to three pixels, including scanlines shorter than one packed byte.
Check the pixel order and verify that unused high bits are cleared
in a buffer prefilled with 0xff.

Cover the default pitch and a padded destination pitch with a clipped
color source. The expected bytes check BT.601 conversion with nonzero
X bytes, and include the row padding. Check a trailing guard byte to
catch writes past the destination rows.

Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 drivers/gpu/drm/tests/drm_format_helper_test.c | 78 ++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_format_helper_test.c b/drivers/gpu/drm/tests/drm_format_helper_test.c
index 981dada8f3a8..043b66d5e8f1 100644
--- a/drivers/gpu/drm/tests/drm_format_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_format_helper_test.c
@@ -1118,6 +1118,83 @@ static void drm_test_fb_xrgb8888_to_mono(struct kunit *test)
 	KUNIT_EXPECT_MEMEQ(test, buf, result->expected, dst_size);
 }
 
+struct convert_gray2_case {
+	const char *name;
+	struct drm_rect clip;
+	unsigned int dst_pitch;
+	u8 expected[8];
+};
+
+static const struct convert_gray2_case convert_gray2_cases[] = {
+	{
+		.name = "five_pixels",
+		.clip = DRM_RECT_INIT(0, 0, 5, 2),
+		.expected = { 0xe4, 0x03, 0x1b, 0x02 },
+	},
+	{
+		.name = "six_pixels",
+		.clip = DRM_RECT_INIT(0, 0, 6, 2),
+		.expected = { 0xe4, 0x07, 0x1b, 0x0e },
+	},
+	{
+		.name = "seven_pixels_clipped_with_padding",
+		.clip = DRM_RECT_INIT(1, 1, 7, 2),
+		.dst_pitch = 4,
+		.expected = {
+			0x86, 0x07, 0xff, 0xff,
+			0xc9, 0x36, 0xff, 0xff,
+		},
+	},
+	{
+		.name = "three_pixels",
+		.clip = DRM_RECT_INIT(2, 0, 3, 2),
+		.expected = { 0x3e, 0x21 },
+	},
+};
+
+KUNIT_ARRAY_PARAM_DESC(convert_gray2, convert_gray2_cases, name);
+
+static void drm_test_fb_xrgb8888_to_gray2(struct kunit *test)
+{
+	static const u32 xrgb8888_src[] = {
+		0x11000000, 0x22555555, 0x33aaaaaa, 0x44ffffff,
+		0x55ffffff, 0x66555555, 0x77aaaaaa, 0x88ffffff,
+
+		0x99ffffff, 0xaaaaaaaa, 0xbb555555, 0xcc000000,
+		0xddaaaaaa, 0xeeffffff, 0xff555555, 0x12000000,
+
+		0x21000000, 0x32ff0000, 0x4300ff00, 0x540000ff,
+		0x65ffff00, 0x7600ffff, 0x87ff00ff, 0x98ffffff,
+	};
+	const struct convert_gray2_case *params = test->param_value;
+	const unsigned int *dst_pitch = params->dst_pitch ? &params->dst_pitch : NULL;
+	struct drm_framebuffer fb = {
+		.format = drm_format_info(DRM_FORMAT_XRGB8888),
+		.pitches = { 8 * sizeof(xrgb8888_src[0]) },
+	};
+	struct iosys_map dst, src;
+	size_t dst_size;
+	__le32 *xrgb8888;
+	u8 *buf;
+
+	dst_size = conversion_buf_size(DRM_FORMAT_R2, params->dst_pitch, &params->clip, 0);
+	KUNIT_ASSERT_GT(test, dst_size, 0);
+	KUNIT_ASSERT_LE(test, dst_size, sizeof(params->expected));
+
+	buf = kunit_kmalloc(test, dst_size + 1, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, buf);
+	memset(buf, 0xff, dst_size + 1);
+	iosys_map_set_vaddr(&dst, buf);
+
+	xrgb8888 = cpubuf_to_le32(test, xrgb8888_src, ARRAY_SIZE(xrgb8888_src));
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, xrgb8888);
+	iosys_map_set_vaddr(&src, xrgb8888);
+
+	drm_fb_xrgb8888_to_gray2(&dst, dst_pitch, &src, &fb, &params->clip, &fmtcnv_state);
+	KUNIT_EXPECT_MEMEQ(test, buf, params->expected, dst_size);
+	KUNIT_EXPECT_EQ(test, buf[dst_size], 0xff);
+}
+
 static void drm_test_fb_swab(struct kunit *test)
 {
 	const struct convert_xrgb8888_case *params = test->param_value;
@@ -1720,6 +1797,7 @@ static struct kunit_case drm_format_helper_test_cases[] = {
 	KUNIT_CASE_PARAM(drm_test_fb_xrgb8888_to_xrgb2101010, convert_xrgb8888_gen_params),
 	KUNIT_CASE_PARAM(drm_test_fb_xrgb8888_to_argb2101010, convert_xrgb8888_gen_params),
 	KUNIT_CASE_PARAM(drm_test_fb_xrgb8888_to_mono, convert_xrgb8888_gen_params),
+	KUNIT_CASE_PARAM(drm_test_fb_xrgb8888_to_gray2, convert_gray2_gen_params),
 	KUNIT_CASE_PARAM(drm_test_fb_swab, convert_xrgb8888_gen_params),
 	KUNIT_CASE_PARAM(drm_test_fb_xrgb8888_to_xbgr8888, convert_xrgb8888_gen_params),
 	KUNIT_CASE_PARAM(drm_test_fb_xrgb8888_to_abgr8888, convert_xrgb8888_gen_params),

-- 
Git-157)


