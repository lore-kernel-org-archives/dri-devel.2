Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8A2606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJqqKI+n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4275210FFBF;
	Wed,  9 Dec 2026 07:21:48 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09A5210FFBF
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:21:42 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso6427445e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796800900; x=1797405700; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rR+E0sPUkuIjJnFso683DY7g0sACW7Jy5z9rpwuy6Qs=;
 b=GJqqKI+niuj9cAQ/xTdIWAWVkbAYbEI5cU4q8JsbH9wvf8rSzeot93hYfS2lWOAaYY
 Y9Zc3u3CVAOuDYVU36iJohAm4uTMon8bq5b62M9SxDdgtTDp6YtNeW9WBgUt/1QYFd/e
 U5Y970wPDWn4mXbueYZOqBzNity5h1SeFaRdqnt1eyk09kcruGmjE0Dd2tzIGfrsdIaY
 u6nu4aI/PLEk334LiM12+oIsb+Ilnpq/iC7hHmNbiF2h8thBjoF/C1WTBQYt/ZgYOxNx
 0EL11RRoOXwqoHqD7YAoVrSbhs6ChrDyKRPLNVhLMBdqVF+hmuL0ynzlmon6PAUFbtXJ
 99bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796800900; x=1797405700;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rR+E0sPUkuIjJnFso683DY7g0sACW7Jy5z9rpwuy6Qs=;
 b=ejVQFvS6Sgsi1arB95SSHZaFrXEugvODQPdYoVu5mCs6XrVN9F/dltnOo7Oss7mKLZ
 zBdsqe9bx3eHMaMv6Ezm1n4eSgiQzm2UuGa54n9w86q1UlinYBIEG1M4W4p4t/USvanm
 C0Ut9CjN39XsM2t5BZq8/kT+d/LNd9+6mMz3irnY0vYikdYfE64aGth4XdXoIUqw/xmB
 ECFHgyNDdYLAnjFv0VVZOCyn9H0YCElGXimu504/UGL5ZdjgeHrlGzr1WGWxyH2N1QP8
 v9Dc+2qfrebGIMp8Y3dcqsSE+0vnhgN2AJnh5pilwej6PbkrGFKmREYc5TSxjizphsH6
 AXtg==
X-Gm-Message-State: APuU4Z9VrbA2cLRjWa+SkoBRSWQX5LFJDGngJp5Ffu+ON3MxUbd5Lktg
 xuQxMocWtKhpQlSZak+9C4RQ5MWkAQ66mdanfVPjtUonAG2mO9drZWue
X-Gm-Gg: AZFdTZfZ5irtgKXApy+CB8Jq7oPwMdjMGjebyq0Zg04HwwctRj7wZUkaxshVXFDGWxA
 tlwqRFsjmj2/1Ul3j9AqQ9dsPTWXhjsxinzk+9K9LTFE7T3oU0La2zLssxdA9x6MVa5lQhrAaDl
 0QT96GN7o9PrWxKxJ3IZusAcG+O589Cf11cAkujxtE3RZ5J930ctf59iKK/FD98IfMjGSaUGPiS
 hfprz1mQyHu9i130BXZMRPint+haJbRTwHYAK+A9l5y+2AS3pFXL8x8h0OTxIoQeMii0XU1FbdN
 ISFvNbKv8jZpv59O/rbt8hM780r122T7DMCDa7aNDxf1PErXHjQPgkd+ye6BeO4+UB+UORIE+P2
 3B001pjhO0xyRmzrO8XNma4emhJJL7mdk0p9ZyARGCxHX02tDU5TFLTcfdjRvPZWsCv3EzPPUDT
 VsFE0f7+bl1X66/2q1wlF0PA2Tcfb2XoKfLxbDKzgWPTZugvoZVbn6rNgzUZTXrX8dgppfjVmgQ
 7u6hbTN1W/NhjelSfe/ybVNf4sRFGaTky1y2gzgfMfl1fXwCOCTgkXx5vvRmj+OJ6G1hb0Asu8w
 aF9Ifjt1XCqZUnHFKiuK69EYxxDLhLJ8VKhfsJs+FO0TJWtPpj0BvVvwZAk=
X-Received: by 2002:a05:600c:548d:b0:4bb:68c4:2044 with SMTP id
 5b1f17b1804b1-4bc0ed2ff7bmr29982595e9.11.1796800900272; 
 Tue, 08 Dec 2026 23:21:40 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029c81365sm4376523f8f.52.2026.12.08.23.21.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:21:39 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:21:04 +0100
Subject: [PATCH v2 3/4] drm/vkms: add a KUnit test for the precomputed LUT
 table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-lut-v2-3-2011a8ad0c5f@gmail.com>
References: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
In-Reply-To: <20261209-lut-v2-0-2011a8ad0c5f@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mairacanal@riseup.net>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Arthur Grillo <arthurgrillo@riseup.net>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2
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

build_lut_table() turns a per-pixel interpolation into a table lookup, so
a wrong entry changes the composed output with no other symptom.

Compare every entry against apply_lut_to_channel_value() for the same
channel and value, for a 4-entry uniform LUT whose channels differ and
for the non-uniform sRGB LUT. The check stops at the first mismatch and
prints its channel, value and both results.

The tables are built with apply_lut_to_channel_value(), so this proves the
lookup matches the interpolation, not that the LUT arithmetic is right;
vkms_color_srgb_inv_srgb() covers the latter.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index c3c61037cb71..b2151b92b278 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -86,6 +86,21 @@ static const struct vkms_color_lut test_linear_lut = {
 	.channel_value2index_ratio = 0xf000fll
 };
 
+/* Channels differ, so a table built with the wrong channel does not match. */
+static struct drm_color_lut test_distinct_array[] = {
+	{ 0x0000, 0x0000, 0x0000, 0 },
+	{ 0x1000, 0x6000, 0xb000, 0 },
+	{ 0x2000, 0x4000, 0x9000, 0 },
+	{ 0xffff, 0xffff, 0xffff, 0 },
+};
+
+static const struct vkms_color_lut test_distinct_lut = {
+	.y = test_distinct_array,
+	.lut_length = ARRAY_SIZE(test_distinct_array),
+	/* drm_fixp_div(drm_int2fixp(lut_length - 1), drm_int2fixp(0xffff)) */
+	.channel_value2index_ratio = 0x30003ll
+};
+
 static void vkms_color_test_get_uniform_lut_index(struct kunit *test)
 {
 	s64 lut_index;
@@ -381,6 +396,44 @@ static void vkms_color_ctm_3x4_bt709(struct kunit *test)
 	KUNIT_EXPECT_LT(test, out.b, 0x100);
 }
 
+static void vkms_color_test_check_lut_table(struct kunit *test,
+					    const struct vkms_color_lut *lut,
+					    const u16 *table)
+{
+	int i;
+
+	for (i = 0; i < LUT_RESERVED * LUT_TABLE_ENTRIES; i++) {
+		enum lut_channel channel = i / LUT_TABLE_ENTRIES;
+		u16 value = i % LUT_TABLE_ENTRIES;
+		u16 expected = apply_lut_to_channel_value(lut, value, channel);
+
+		if (table[i] != expected) {
+			KUNIT_FAIL(test, "channel %d, value %#06x: 0x%04x != 0x%04x",
+				   channel, value, table[i], expected);
+			return;
+		}
+	}
+}
+
+static void vkms_color_test_build_lut_table(struct kunit *test)
+{
+	const struct vkms_color_lut *luts[] = {
+		&test_distinct_lut,
+		&srgb_eotf,
+	};
+	u16 *table;
+	int l;
+
+	table = kunit_kzalloc(test, LUT_RESERVED * LUT_TABLE_ENTRIES * sizeof(*table),
+			      GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, table);
+
+	for (l = 0; l < ARRAY_SIZE(luts); l++) {
+		build_lut_table(luts[l], table);
+		vkms_color_test_check_lut_table(test, luts[l], table);
+	}
+}
+
 static struct kunit_case vkms_color_test_cases[] = {
 	KUNIT_CASE(vkms_color_test_get_uniform_lut_index),
 	KUNIT_CASE(vkms_color_test_lerp),
@@ -388,6 +441,7 @@ static struct kunit_case vkms_color_test_cases[] = {
 	KUNIT_CASE(vkms_color_srgb_inv_srgb),
 	KUNIT_CASE(vkms_color_ctm_3x4_50_desat),
 	KUNIT_CASE(vkms_color_ctm_3x4_bt709),
+	KUNIT_CASE(vkms_color_test_build_lut_table),
 	{}
 };
 

-- 
2.56.1

