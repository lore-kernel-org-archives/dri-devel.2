Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC899606A681
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pDV+ttYk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E8FF10F473;
	Mon,  7 Dec 2026 16:12:06 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C4E210F460
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:11:57 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a214c5c4c0so35492765e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 08:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796659916; x=1797264716;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
 b=pDV+ttYkywoJbXIJQal0KzIOg7i6Szy+MQa5eo9UepRKGnoopOl0aMo1IffUBPM5ez
 /Stsruyq+LTuqp/2J5jzQUWP9DuJlr0l+gWyT0Hkfi4SJfuCfNkwN3mylfllg+r1Hl9Q
 /N3/1SOUXgJOlMLcfj7aUsKf+LztPD/RrEACAC0OQB44asHk34B2S2YwfYYos1u0bJFO
 iCOzFnrILrffIyXoN8zLYlvU/t1m8VSdBaHVliLyzrWor/M0cxxzfX2WDdIhBj4dpHA+
 fi8GW/kC3ZaIfBunI021C8oTiSc+yAXKEO5ZkDjaW8c8hTBsEXrf/91cXLD/O/sNABDE
 nd/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659916; x=1797264716;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
 b=ONhwyl7NOIMH0bpOkPBDJUol7ebC8ymczBFw6weYSn9U11DONA6PSSpFywJ4QecrHz
 3zrAopwic30O7XJ5k736t7WoiG0eWG5fgxzTDWEdCp4P1E7CdCyrla90bBoaIvOTnGcK
 +ld42Z5mmUeFBCgqjrpsXz36b/2Z9Gdh+NOBdojOKxWWPMZw404vzqlZVVC4iioJe9R+
 hXQLXsjBUH3SO4u217pFqGyyjswJcH8ihmOKjzsK5/51CrWJldBYs8u1MqGV255xbo2X
 JhsIahuVf2DfrpkoISWN0LuKX8oYxiJs2IPKulnIUYTKFkyJ4pFWS908KD7YqwM+1usM
 SyDA==
X-Gm-Message-State: APuU4Z/C+LaruXwku49YdDGiIKN7A92JEtmQ6AoC2h9HDeNvAn+ZlWI+
 dClplVAnZOT/r+lReNASKRJ3ZSBvACFv2n55pY+qC9rFLhAmgsbR6dk3JIqOiPyCtD8=
X-Gm-Gg: AZFdTZfTMIqxxQ/K02Q5sObCGOOGMzR2TXt2lAmXJUF5QKaRD21qYFfeUWKcaycFNLu
 fpmxqYKgdLU12MHc/hogHQaY5WP7aT8PpOYF211dzx0s/Gq1mVjJoKewStvWwSkfDRuX33YDhvI
 RNlIhnIKWYOSkUkl0D/Frc5ZFP1pldwftGz/5LytNG1rQyWNM9HmK5slo5cWcxtaHvZECZ658vG
 jl7d6wa17EW7EYtGV4zv4b7aLQmFUvRZzTiA7kdOr8n/B2UHvnNRvbvAnpHbRJo/vVCm1WBTz1A
 QgaKrCz5z/UqoaA4pRu4bcQY+QtAgK2uJeWLuB7M7sjF6aBN8r26yNkLdCeeg1QmET0vKDQqiQb
 kSxcFQ+0O04YHUbnKYk54hTy1lfYyjAcJ4wVVn1U4Pk/fgHJWvEjbF/yFoGzzNp9XCEZGx4F1NS
 bGilIAiK8Es0Sw7vdnLQQLWhXMViOY2i489Hy/vGyuAbsY0/st+4Ip4x9n9AKZ6uJqD6cBd+KkO
 /dVBKa1mXNmjs4/kIT/iDvtslYIZNoF51/M02y//n3wuO120FXWlgONEObcmcBj9bM9CnUeoazB
 RDAZ4Zsyw1Il/FNEHv56TQ1ETeexvois03xT
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id
 5b1f17b1804b1-4bbeb6eeddbmr230099065e9.2.1796659915622; 
 Mon, 07 Dec 2026 08:11:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:11:55 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:54 +0100
Subject: [PATCH v5 10/11] drm/rect: avoid overflow when clipping distant
 rectangles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-meson-g12a-osd2-v5-10-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=5475;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=un0yF3Qvdkrra/T+Og68sLxSMCTrLQbsLJFfldffoBQ=;
 b=RDv92EYPPID7S5wmA9LiFbh3dMRALhrI//9w+GvdJ7wD2dU3mlwySqn7lgEG9kpnbbwiOAwKk
 hSbtq4z4jD+DvFheCPPnSomeb4Inkp9sE8amb4oVwbKPiigbxagpCE5
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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

CRTC_X and CRTC_Y can be INT_MIN. Subtracting that coordinate from
the viewport origin overflows an int and can leave a fully off-screen
plane visible. Compute the distance in 64 bits before limiting it to
the destination width or height. Clamp the distance even on an empty
axis so its extent stays zero.

Fixes: 3512f976d252 ("drm: Add struct drm_rect and assorted utility functions")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/drm_rect.c            | 19 +++++++++----------
 drivers/gpu/drm/tests/drm_rect_test.c | 29 +++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_rect.c b/drivers/gpu/drm/drm_rect.c
index 492acce0516f..bd20a7535620 100644
--- a/drivers/gpu/drm/drm_rect.c
+++ b/drivers/gpu/drm/drm_rect.c
@@ -52,15 +52,14 @@ bool drm_rect_intersect(struct drm_rect *r1, const struct drm_rect *r2)
 }
 EXPORT_SYMBOL(drm_rect_intersect);
 
-static u32 clip_scaled(int src, int dst, int *clip)
+static u32 clip_scaled(int src, int dst, s64 *clip)
 {
 	u64 tmp;
 
-	if (dst == 0)
-		return 0;
-
 	/* Only clip what we have. Keeps the result bounded. */
-	*clip = min(*clip, dst);
+	*clip = min_t(s64, *clip, dst);
+	if (!dst)
+		return 0;
 
 	tmp = mul_u32_u32(src, dst - *clip);
 
@@ -91,9 +90,9 @@ static u32 clip_scaled(int src, int dst, int *clip)
 bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 			  const struct drm_rect *clip)
 {
-	int diff;
+	s64 diff;
 
-	diff = clip->x1 - dst->x1;
+	diff = (s64)clip->x1 - dst->x1;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -101,7 +100,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x1 = src->x2 - new_src_w;
 		dst->x1 += diff;
 	}
-	diff = clip->y1 - dst->y1;
+	diff = (s64)clip->y1 - dst->y1;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
@@ -109,7 +108,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->y1 = src->y2 - new_src_h;
 		dst->y1 += diff;
 	}
-	diff = dst->x2 - clip->x2;
+	diff = (s64)dst->x2 - clip->x2;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -117,7 +116,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x2 = src->x1 + new_src_w;
 		dst->x2 -= diff;
 	}
-	diff = dst->y2 - clip->y2;
+	diff = (s64)dst->y2 - clip->y2;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
diff --git a/drivers/gpu/drm/tests/drm_rect_test.c b/drivers/gpu/drm/tests/drm_rect_test.c
index 3402f993d7d3..a5cccde28fb3 100644
--- a/drivers/gpu/drm/tests/drm_rect_test.c
+++ b/drivers/gpu/drm/tests/drm_rect_test.c
@@ -39,6 +39,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 
 	drm_rect_init(&src, 0, 0, 0, 0);
 	drm_rect_init(&dst, 3, 3, 0, 0);
@@ -47,6 +49,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 }
 
 static void drm_test_rect_clip_scaled_not_clipped(struct kunit *test)
@@ -210,6 +214,30 @@ static void drm_test_rect_clip_scaled_signed_vs_unsigned(struct kunit *test)
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
 }
 
+static void drm_test_rect_clip_scaled_extreme_coordinates(struct kunit *test)
+{
+	const struct drm_rect clip = DRM_RECT_INIT(0, 0, 32, 32);
+	const struct drm_rect positions[] = {
+		DRM_RECT_INIT(INT_MIN, 0, 32, 32),
+		DRM_RECT_INIT(0, INT_MIN, 32, 32),
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(positions); i++) {
+		struct drm_rect src = DRM_RECT_INIT(0, 0, 32 << 16, 32 << 16);
+		struct drm_rect dst = positions[i];
+
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &clip));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+
+		/* Clip the opposite edge across the same distance. */
+		dst = clip;
+		drm_rect_init(&src, 0, 0, 32 << 16, 32 << 16);
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &positions[i]));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+	}
+}
+
 struct drm_rect_intersect_case {
 	const char *description;
 	struct drm_rect r1, r2;
@@ -545,6 +573,7 @@ static struct kunit_case drm_rect_tests[] = {
 	KUNIT_CASE(drm_test_rect_clip_scaled_not_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_signed_vs_unsigned),
+	KUNIT_CASE(drm_test_rect_clip_scaled_extreme_coordinates),
 	KUNIT_CASE_PARAM(drm_test_rect_intersect, drm_rect_intersect_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_hscale, drm_rect_scale_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_vscale, drm_rect_scale_gen_params),

-- 
2.34.1

