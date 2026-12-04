Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECF5606A686
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=N3J3ohhD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 037D9112FFB;
	Fri,  4 Dec 2026 14:55:17 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 068E4113008
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 14:55:11 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796396104; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=SxRE2RIqabbBKgzgaGNP2HqGsrCHXIW1JTeoHjQDXa9q+e6VIm4LFR++bv1Srfb03fsNLK1BAS6zujbC7INTmKRfXtLXJlFI9lfrNeF8ZdjjfB9JBgwOCyn0oeaTAtKxS4M/lcXrEDlgVTuBNaXWKn0mfjB7Htiue3Gq+X1KtM8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796396104;
 h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=XVq4s3wCg2U0x21H6ubDcIdTcGf+v2N3VBPWafXyTv4=; 
 b=QAQkGXJfuKR1d8gFJqxsCEm4nN0E3n6dR40bdQHpFv+NqKsEY/nEoo7k7lJG5SNjhxIvsP4LgSLdqctewyT+xz+iF07VfN9wsRqHBj4/hLyfQba0cQlX3+7GNGECi4WbdM7YifhiGPcG8AYbZSjnDjCKthO63Lhnx3jXQ49rM24=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=robert.mader@collabora.com;
 dmarc=pass header.from=<robert.mader@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=N3J3ohhD2TfBvTNshwvCjcGeAMc+l2GTWRSp/rZKYY4HFCOY3psVY3P7LLNZr2ayn8PatfbOQVnscHBwQMy31CjSMEAEaw7tw+eFzgx/tw+BZ4cJVYKY9pqNOyf4JsRJx2az1j3ERvcsN1AacTwHiC5cyzTgqUD7mdv0w8THujM=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=XVq4s3wCg2U0x21H6ubDcIdTcGf+v2N3VBPWafXyTv4=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796396102263195.19334577829272; 
 Fri, 4 Dec 2026 06:55:02 -0800 (PST)
From: Robert Mader <robert.mader@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Robert Mader <robert.mader@collabora.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/4] drm/vkms: Make LUT test reusable
Date: Fri,  4 Dec 2026 15:53:41 +0100
Message-ID: <20261204145427.221618-3-robert.mader@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204145427.221618-1-robert.mader@collabora.com>
References: <20261204145427.221618-1-robert.mader@collabora.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Factor out the logic so we can reuse it for other LUTs and, While on it,
add an average error which will become useful in follow-up commits.

Signed-off-by: Robert Mader <robert.mader@collabora.com>
---
 drivers/gpu/drm/vkms/tests/vkms_color_test.c | 32 +++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_color_test.c b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
index c3c61037cb71..c031718b0a41 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_color_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_color_test.c
@@ -120,20 +120,36 @@ static void vkms_color_test_linear(struct kunit *test)
 	}
 }
 
-static void vkms_color_srgb_inv_srgb(struct kunit *test)
+static void vkms_color_test_inv_lut(struct kunit *test,
+				    const struct vkms_color_lut *lut,
+				    const struct vkms_color_lut *inv_lut,
+				    u16 tolerance_max,
+				    u16 tolerance_avg)
 {
-	u16 srgb, final;
-	u16 tolerance = 11;
-	u32 x;
+	u32 sum = 0;
+	u16 count = 0;
 
 	for (u32 i = 0; i <= 4095; i++) {
+		u16 tmp, final;
+		u32 x;
+
 		x = i * U16_MAX / 4095;
-		srgb = apply_lut_to_channel_value(&srgb_eotf, x, LUT_RED);
-		final = apply_lut_to_channel_value(&srgb_inv_eotf, srgb, LUT_RED);
+		tmp = apply_lut_to_channel_value(lut, x, LUT_RED);
+		final = apply_lut_to_channel_value(inv_lut, tmp, LUT_RED);
 
-		KUNIT_EXPECT_GE(test, final, (int)x - tolerance);
-		KUNIT_EXPECT_LE(test, final, (int)x + tolerance);
+		KUNIT_EXPECT_GE(test, final, (int)x - tolerance_max);
+		KUNIT_EXPECT_LE(test, final, (int)x + tolerance_max);
+
+		sum += abs((int)x - final);
+		count++;
 	}
+
+	KUNIT_EXPECT_LE(test, sum / count, tolerance_avg);
+}
+
+static void vkms_color_srgb_inv_srgb(struct kunit *test)
+{
+	vkms_color_test_inv_lut(test, &srgb_eotf, &srgb_inv_eotf, 11, 0);
 }
 
 #define FIXPT_HALF        (DRM_FIXED_ONE >> 1)
-- 
2.56.1

