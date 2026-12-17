Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FD8606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F7JsXUdL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76118112FDE;
	Thu, 17 Dec 2026 12:42:00 +0000 (UTC)
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C280610EFD2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:41:51 +0000 (UTC)
Received: by mail-dl2-f4.google.com with SMTP id
 a92af1059eb24-1b5e3f5d33eso349779c88.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797511311; x=1798116111; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wajI/SAmNVcrz/7+19G+THUuEl1+GhhiNtz4TjdqMmg=;
 b=F7JsXUdLngsEmby8Liy+lqwIc47MiPc8OBfhZbGwMM9xAEyItoO+gqimVBp+qx3jWZ
 qW6bg8Ue2W1n6GlMOOk580n1n31V+kPclTp1AXLY8Mmh64hvyqxKihVrBni3KUPWAso/
 8MFJIOVTiuoiXAB8ry/xRriD1Ec1okqSHVFK+zOhYBaO1V9CZJFoOnEStV0Zb+BnSIYm
 krl7aDwhs6WK764s6+euoERsldyrErHCey2iXfmqHIuZvR5N6YaaIyvzSZPDliTdLqAf
 zFg/9mjzBzCf/MnEaNqmEgYXBci//nBA7e/0sXKWaeS2PbOmqYadltv8JyJOSegpKSIF
 8H9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797511311; x=1798116111;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wajI/SAmNVcrz/7+19G+THUuEl1+GhhiNtz4TjdqMmg=;
 b=f2TLnCBe3HmOSdoAGIlyJ7Zioa3HfS5X+tPqm/zG8fC6L3g6VBLCLaOqEasWdRZTFF
 pap0kcuvOMycewKam9RYzB0c/1pzyK0g5Yorlo8PfItovERY7+OFPp0qMp6mar1Jer/0
 E93yq4m1dsnCg3dEnNAUrcJhzJSyhwhXG3cS8k2mTj1y036krSgPfveM3e6CC05mb6UN
 rkwvLAbEgx2vPyQaWOjVg+zdfEckp1sc7z9ntTpW5h3NgIr2pW89EqKf+oUtCHtaUJtm
 uoCQbRhxJRfsQwtGZxrOH73nR8H2noIWqq3vKmNuuxUEWYksKVfhFT+XyvyvNtpeyu8W
 2Gkw==
X-Forwarded-Encrypted: i=1;
 AL+hErFviR+auVIVmJMMDTHIcCSj8kysxupi2KVUSKJQHw9oiP4ATSW1yYARQc1dXBK0J7isIVWQw8qqyuE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGirDsv7sCVpOLsNJ8nhkiGaa8EGhdzM4S2QUOyHNyhmF8znGfM
 4/H71ZzYvAfDmT6E++ZUVxp31VeWOec8J45LeKWMhr02JEUtOxBV/p1P
X-Gm-Gg: AZFdTZeBTFml5GpS/tJTxS9RJh65fIBbosfIAomOtNgsRhg8KQXIPTHT2DNXMRHVvD8
 pjQvA7L89SFIumueV+mxJv9+SA5Kc74vOq+5WIeN88u6IHPIj8vgOZK+5vPAOVeuW5IHIFVFlji
 YXs+8D3c64s23SIGisUFiE3Opw0tkmYb2AHB8/yVAqYzrokSHxRjGkQ7Y29QB2YaTYjwshK1wh6
 Z/j5EKj+2SBpoHHzdsvaBkwznM0PrtJxAsVYbSk4O+q/jgrvVyNxYl2xnA0lh7x8B7r3qQVCV+w
 zjA+V1hhBhuGpSckRP4WxAi242xY7enpvqwmnsJGM61zymzST69yibJtJCvlPNjOcGJ4YYpAYzE
 MPs1kjtSBY776VEXj8D/20HSmoXJSdJI+XbhiOkqRhT+XkEHgquGjsxTtn7o2LeKVZp6wHcIgJm
 J6ZU8sEuhglKFFYtO1PtWBmfhW7xvYs6j/Vy9UP8Gch//q/mhimg8PV3AdIAZWpLy6ZEnUtau/3
 Ajeb7mAa3bqWXivCbRN2xYkGMFGksblwqOT/iBk8FreqxTvuRPxL99yIvxthEjEbvn3KsOY0lEE
 yKc8llFJDxRDzIij/8iSzXPJO7mYOSZCyb4qoLv9GsVr/w==
X-Received: by 2002:a05:7023:d201:20b0:1b7:8073:c168 with SMTP id
 a92af1059eb24-1bc0a40cd47mr1511195c88.6.1797511310761; 
 Thu, 17 Dec 2026 04:41:50 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm17405062c88.6.2026.12.17.04.41.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:41:50 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Chris Wilson <chris@chris-wilson.co.uk>,
 Alex Deucher <alexander.deucher@amd.com>, dri-devel@lists.freedesktop.org
Subject: [PATCH] drm/modes: Restore 250 kHz pixel clock steps in drm_cvt_mode()
Date: Thu, 17 Dec 2026 20:41:43 +0800
Message-ID: <20261217124144.2400368-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without EDID, virtio-gpu can add both a DMT mode and a preferred CVT
mode for the same resolution. For 1680x1050 at 60 Hz, the CVT clock
is 146357 kHz instead of 146250 kHz. This keeps
drm_connector_list_update() from merging the otherwise identical modes.

The conversion to a 64-bit intermediate left the remainder calculation
reading the zero-initialized mode clock. Store the quotient first, then
round the clock down to a multiple of 250 kHz. Check both normal and
reduced blanking against the corresponding DMT clocks in KUnit.

OpenAI Codex identified the bug, wrote the fix and test, and ran KUnit.

Fixes: 8a5bbf327aa1 ("drm: Use u64 for intermediate dotclock calculations")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Booted next-20261216 with CONFIG_DRM_KUNIT_TEST=y on x86_64 and i386
under QEMU 8.2.2 TCG. With only the test hunk, drm_modes_cvt failed
on both (146357 and 119217 kHz). With the fix, both clocks match the
DMT entries (146250 and 119000 kHz). All 664 tests selected by
kunit.filter_glob=drm* passed on each architecture.

A separate local KUnit check used drm_add_modes_noedid() followed by
the preferred CVT mode and drm_connector_list_update(). Both normal
blanking entries merged into one and the reduced blanking mode stayed
distinct. No physical display was used.

For stable trees without drm_kunit_add_mode_destroy_action(), apply
only the drm_modes.c hunk. Codex also drafted this message as part
of a review of DRM timing arithmetic.

 drivers/gpu/drm/drm_modes.c            |  2 +-
 drivers/gpu/drm/tests/drm_modes_test.c | 34 +++++++++++++++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_modes.c b/drivers/gpu/drm/drm_modes.c
index e1eed13a8e94f57666037189c39b9423dd057a2d..6dcc13254e43e57aceca37a8db8385f96008703f 100644
--- a/drivers/gpu/drm/drm_modes.c
+++ b/drivers/gpu/drm/drm_modes.c
@@ -803,8 +803,8 @@ struct drm_display_mode *drm_cvt_mode(struct drm_device *dev, int hdisplay,
 	tmp = drm_mode->htotal; /* perform intermediate calcs in u64 */
 	tmp *= HV_FACTOR * 1000;
 	do_div(tmp, hperiod);
-	tmp -= drm_mode->clock % CVT_CLOCK_STEP;
 	drm_mode->clock = tmp;
+	drm_mode->clock -= drm_mode->clock % CVT_CLOCK_STEP;
 	/* 18/16. Find actual vertical frame frequency */
 	/* ignore - just set the mode flag for interlaced */
 	if (interlaced) {
diff --git a/drivers/gpu/drm/tests/drm_modes_test.c b/drivers/gpu/drm/tests/drm_modes_test.c
index f5b20f92df8be73ad9ef46aedae8b855e637e4dd..c79056617d0eaf2a5e71a57ce1b85d68aff89d97 100644
--- a/drivers/gpu/drm/tests/drm_modes_test.c
+++ b/drivers/gpu/drm/tests/drm_modes_test.c
@@ -201,7 +201,39 @@ static struct kunit_suite drm_modes_analog_tv_test_suite = {
 	.test_cases = drm_modes_analog_tv_tests,
 };
 
-kunit_test_suite(drm_modes_analog_tv_test_suite);
+static void drm_test_modes_cvt_clock(struct kunit *test)
+{
+	struct drm_test_modes_priv *priv = test->priv;
+	struct drm_display_mode *mode;
+	int ret;
+
+	/* DMT 0x3a: 1680x1050 at 60 Hz */
+	mode = drm_cvt_mode(priv->drm, 1680, 1050, 60, false, false, false);
+	KUNIT_ASSERT_NOT_NULL(test, mode);
+	ret = drm_kunit_add_mode_destroy_action(test, mode);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, mode->clock, 146250);
+
+	/* DMT 0x39: same mode with reduced blanking */
+	mode = drm_cvt_mode(priv->drm, 1680, 1050, 60, true, false, false);
+	KUNIT_ASSERT_NOT_NULL(test, mode);
+	ret = drm_kunit_add_mode_destroy_action(test, mode);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, mode->clock, 119000);
+}
+
+static struct kunit_case drm_modes_cvt_tests[] = {
+	KUNIT_CASE(drm_test_modes_cvt_clock),
+	{ }
+};
+
+static struct kunit_suite drm_modes_cvt_test_suite = {
+	.name = "drm_modes_cvt",
+	.init = drm_test_modes_init,
+	.test_cases = drm_modes_cvt_tests,
+};
+
+kunit_test_suites(&drm_modes_analog_tv_test_suite, &drm_modes_cvt_test_suite);
 
 MODULE_AUTHOR("Maxime Ripard <maxime@cerno.tech>");
 MODULE_DESCRIPTION("Kunit test for drm_modes functions");

base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
