Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F1F606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW5nAPsP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A9EC1123E1;
	Wed,  9 Dec 2026 15:52:20 +0000 (UTC)
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44FD6112212
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 11:41:51 +0000 (UTC)
Received: by mail-dy2-f8.google.com with SMTP id
 5a478bee46e88-389b4de3b08so345773eec.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 03:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796816510; x=1797421310; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sFqSzqpM65aNsrKYcTQE0h2duXIcRHb7xWfvV/MHKwY=;
 b=xW5nAPsPqJy1HRMRJX/s2nATMtUtoY9ApFoXM1rAeh9nzgsFwNhAYqLgF5mrZlEcAy
 LedhSKVSxI/jR/wA2vXt44tCAxcgthVLD+7me9bcVBjLICrtHmJOeT3AH/WxeoJbOJTv
 Il09iXR5IH3KMl+4j7tEGfneFWGvm1Nezl9EVt3WgkOaRuAiW+aOGnQpYx8fkao5UZ5T
 3qRfdZP8N4Lknmpzss7VCUrKf88pW7m2M+Dq5J9LmJ9Gpxjwo+JJTHZ+q2WzyohvryyO
 Fe6K4AMFdsUBC3/NGHGDeJq+INNqYnmPMPzNnmiTnGdjnL3Eo0/fNyKsoADUu5z2sjjs
 0hXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796816510; x=1797421310;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sFqSzqpM65aNsrKYcTQE0h2duXIcRHb7xWfvV/MHKwY=;
 b=zEcXxjmwYHZbyf8RT9VT/hK0vySkkK7UZv9xZqxQM6u93I3/tOWCJg/kIYSUD6/5kP
 WxOR71CAQkO63hTBuejN2TMTUBn43nTXZ37uqO/vsNVSD6QASjVb5r5ukOZZMolcHL1O
 GGic0HvfEMCL8OeqGT2utlJaXdD88CMUpWf/+TXwaC9pcoVqAWH7nW6LZdNG6CGZvyQk
 MumobGaZCyUnrW+6Ifrzotc9SDUCg+2TT4GFIhzDfO+9dg//bX5Mqosj9Eo4iaLn3+bF
 eXg+1+usdWRo7xbVjhfvGPi52Z7n557H7D2TDOvzp72GeSM3t0UhWN9mIZXQJJa/8dZA
 deNQ==
X-Gm-Message-State: APuU4Z/UdxgHZqs9oDDdzvoG32khl87M9H0qyS5bDacZLkH17aOGIctq
 UQ2FwtuvKDAdUhGF1Fla0M7uteImPknZRc+WWSwAdIZTDyAupBo+KEmY
X-Gm-Gg: AZFdTZeEnsBAuyHesUCxI+m3u0wc1SOTuIvpmgs6xEivSAoxj/R9MpZQTFIdqi4sAsP
 t3GVakJZFe5AwpMmU6DBjkjoHfGhcQCxGqkpZOluvXaDlorzvzPaZ5DaemLI+cW4ZyRuopKCwar
 7/M+U4+SHwP0wJcdlVb8uvXHYj/P0MTJU5AJnRcrAkx6o8q8aeHlFQz8XKZERxfUHV1Yr252+IP
 p7xmgH0mdeR6XFopjsCvQz/53ibZQXJ6kuo789cdim24oK2DF/HpRU2O9JC15xJxwdVFD96uNnv
 d8pl7J0djcx3n8PLKOQXNKg91hb1Ve5BJwQIqjEjtWyuJN5rkpzAMxSFhvOncjl1zzXWvaZ/B/K
 P1zol1QzaQGiiO09u46Y+O2Slyt8tvFtjOIb2DMXUTq/1paYIh+HE7OJXkhz8dLy03JxKRQRE6x
 dJ20i940+g4/rX4dXyCbC4ias07jkkcc/DdAHsDuJei9ZnI6p8j10UBLgWi4TYmt0ovxRDF25GY
 IKIO7EA/CRXA0BbX3ALQ6rVaN6+ck3J4gPT0dn42fd1FRetn592opNOuDKWwu+UB9agz4IF2Lau
 L3coFlyfhhNnBO/tsqdzO2S82HSA1Vyc9hUGfJHaQpP3iUI=
X-Received: by 2002:a05:701b:4651:10b0:1b5:a00c:b733 with SMTP id
 a92af1059eb24-1b5fe877270mr1817384c88.36.1796816510165; 
 Wed, 09 Dec 2026 03:41:50 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe6a2b5bsm7037227c88.12.2026.12.09.03.41.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:41:49 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: maarten.lankhorst@linux.intel.com, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Harry Wentland <harry.wentland@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH] drm/fixed: Round negative values up in drm_fixp2int_ceil()
Date: Wed,  9 Dec 2026 19:41:42 +0800
Message-ID: <20261209114142.345742-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:52:19 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_fixp2int_ceil() returns -2 for both -1 and -0.5. The arithmetic
right shift in drm_fixp2int() already rounds down. Subtracting almost
one before the shift moves a negative value further from its ceiling.

Add one minus the smallest 32.32 increment before the shift for either
sign. This leaves exact integers unchanged and carries a nonzero
fraction into the next integer.

Booting an x86-64 QEMU guest with kunit.filter_glob=drm_fixp reproduced
four failures in the new ceiling tests. All seven inputs passed with
the fix, as did the two existing DRM fixed-point tests.

OpenAI Codex identified the rounding error, wrote the fix, tests and
changelog, and ran the two kernels under QEMU TCG.

Fixes: 64566b5e767f ("drm: Add drm_fixp_from_fraction and drm_fixp2int_ceil")
Signed-off-by: liruijian <li.richking@gmail.com>
---
Independent review used Claude (claude-opus-5-5) for the diff and
Codex to rerun the drm_fixp suite on x86-64 QEMU 8.2.2 (TCG).
The result also held one 32.32 step below INT_MAX and at INT_MAX.
Above INT_MAX the mathematical ceiling is outside the return type.
Both kernels returned INT_MIN for INT_MAX plus one fractional step.

 drivers/gpu/drm/tests/drm_fixp_test.c | 24 ++++++++++++++++++++++++
 include/drm/drm_fixed.h               |  5 +----
 2 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tests/drm_fixp_test.c b/drivers/gpu/drm/tests/drm_fixp_test.c
index dd77fdedb2a9..36c2dc0a6543 100644
--- a/drivers/gpu/drm/tests/drm_fixp_test.c
+++ b/drivers/gpu/drm/tests/drm_fixp_test.c
@@ -53,9 +53,33 @@ static void drm_test_int2fixp(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, -(1ll << 31), drm_fixp_from_fraction(1, 2) - drm_int2fixp(1));
 }
 
+static const struct drm_ceil_case {
+	const char *name;
+	s64 value;
+	int expected;
+} drm_ceil_cases[] = {
+	{ "minus_one_and_a_half", -(3LL << 31), -1 },
+	{ "minus_one", -(1LL << 32), -1 },
+	{ "minus_one_half", -(1LL << 31), 0 },
+	{ "min_value", S64_MIN, INT_MIN },
+	{ "zero", 0, 0 },
+	{ "one_half", 1LL << 31, 1 },
+	{ "one", 1LL << 32, 1 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(drm_ceil, drm_ceil_cases, name);
+
+static void drm_test_fixp2int_ceil(struct kunit *test)
+{
+	const struct drm_ceil_case *param = test->param_value;
+
+	KUNIT_EXPECT_EQ(test, drm_fixp2int_ceil(param->value), param->expected);
+}
+
 static struct kunit_case drm_fixp_tests[] = {
 	KUNIT_CASE(drm_test_int2fixp),
 	KUNIT_CASE(drm_test_sm2fixp),
+	KUNIT_CASE_PARAM(drm_test_fixp2int_ceil, drm_ceil_gen_params),
 	{ }
 };
 
diff --git a/include/drm/drm_fixed.h b/include/drm/drm_fixed.h
index 21d822aeed55..1621fde1b42a 100644
--- a/include/drm/drm_fixed.h
+++ b/include/drm/drm_fixed.h
@@ -113,10 +113,7 @@ static inline int drm_fixp2int_round(s64 a)
 
 static inline int drm_fixp2int_ceil(s64 a)
 {
-	if (a >= 0)
-		return drm_fixp2int(a + DRM_FIXED_ALMOST_ONE);
-	else
-		return drm_fixp2int(a - DRM_FIXED_ALMOST_ONE);
+	return drm_fixp2int(a + DRM_FIXED_ALMOST_ONE);
 }
 
 static inline unsigned drm_fixp_msbset(s64 a)
