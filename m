Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDC3606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DLJsLiya
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EFBB10FFCD;
	Wed,  9 Dec 2026 07:29:14 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 87BAF10FFCD
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 07:29:07 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso291627f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 23:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796801346; x=1797406146; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OzC+6v7FexK/eLc6YRwPxayblW+FQxhoLUJDvFVqrCw=;
 b=DLJsLiyaqAU5GeDbSAT3H+pD0VRrLUTMpx4HKK/eixH+H9BsBYGIOGL0WbZJ5Cobh4
 JgEZWzd7pfA37Rr1MYzxzw87+PQAk4OYyfILQGSRz8rIaNEpZf6tU7kZNnJhIyBu+1HB
 Y4TDVrFW1m+aKGrJLkr3/5twtiCkhDmYiTaqvyhAB2rhZcLC/kkjDdrhArNi0aqwKOa0
 T3+jyhnPQy7ogl7SPqcR28IGR6zNW5qtAmGSxdT4TjSGwkDpkbdMjAW3fM5Ayhc0NNOZ
 syfleRWbykB6s3c6SUglUKGWg5FAuaH8l70JirvpZNP3kFQKahYr/bl2IA4yo6ohdv13
 9NdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801346; x=1797406146;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OzC+6v7FexK/eLc6YRwPxayblW+FQxhoLUJDvFVqrCw=;
 b=kLVlrQo2V5DqDvbT7AOuaRDK2lwUJlXGBbi4CtCcHeFO9dKKsMc9NOjz7//0fcJ/Yd
 we0Opw6U1LhKnBN3G+EeE0ikW0WSrxr2yRsswMYVJYX6lRQS/HpU5GOhx/hVHo/lHg7X
 VCbFu/nZaUht+WHCyoUeUEXfVtpvAZDtzl23JZG/lBsD5TSub2z2AU0+76ROZgXK+aJM
 YzkckTi+KMQIQmlwed6/3A8fGkSQa/wyK+PWuj8Bh0Ev3qFk0vPcYMTkHyDnVl8V1O2K
 xWq49CAZq2gXZg3wVSyPh/+RMxzfGI+ujypU7AOAKPrcNoejC51dtTcZJ3/lxbjiloCi
 hRgw==
X-Gm-Message-State: AB4q+uEVuKXGijUqaA2SkxMFcznh49dVhlLJYrq4ygI6ehYUUyCeKccq
 jrTpuPjDCylKm+EOWt42h3TzYXCmA4AkDlI+jDzvy2fOG7gCD/EJFSAT
X-Gm-Gg: AZFdTZfLmtYzr9b7M3x+CBOMtxzr7Htc0gCfkj40ATZlZYh532z1cPTPWyNSG1K/yUJ
 6NBtFVL/dmOereHHeQlmCrKl5ymItFzMpy1UFX1R/ZrnqdTlzQtkT0jyiVYQh2XGRXGTgxKpW48
 z8/2UWvDGWJXdqGJ9lb2T/aJat7hNSgwvq8Byt1LuJwLwMOr4inIuVeVVfYxkyMVYZ1Y/0Gg/gC
 goNEt4PO4cHkXGQJt7nTtROOHtvtOEo4P6NuXqR8ZqUY1yH0SXD1FLo0Frl2PkAY0GZIJUoh32B
 daO5865mKQUaWhgI4ZPfnViyazJeEhA+N8eAqB+s5ObrJaht49e608YDoiIELwzfYnR8nzjMeHD
 PKe35OSR8T6MwMbHnepLvQzVBoEq/KuBuEvFRN6PU6rIhXEjwwqdS2EpLHdVm+uHFXD93bzK/dy
 9VBBtGWYDBSupjq0inlLn+O2hAcpTYJ3fd439c5gjsRLjgzi3aGCo28/4dIjiz3oPSG2JzrnASC
 OI3h0wtUKSVR9GsIOWGAiC7qsQXV9HIGmTlDmA2vj342Ot/EhGwB9s0tF9I8KF3UA10OdGYsK+1
 vBJF6Dhe3yQKwbphR32a8YIlbeMFY9XM+fSSww==
X-Received: by 2002:a05:6000:454f:b0:4b7:6dcb:e90c with SMTP id
 ffacd0b85a97d-4e04b4a34c2mr2124094f8f.17.1796801345719; 
 Tue, 08 Dec 2026 23:29:05 -0800 (PST)
Received: from [192.168.66.14] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006239sm4104600f8f.33.2026.12.08.23.28.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 23:29:05 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Wed, 09 Dec 2026 08:28:36 +0100
Subject: [PATCH RESEND v2 3/4] drm/vkms: add a KUnit test for the
 precomputed LUT table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-lut-v2-3-38e1ed2ce47c@gmail.com>
References: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
In-Reply-To: <20261209-lut-v2-0-38e1ed2ce47c@gmail.com>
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

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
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

