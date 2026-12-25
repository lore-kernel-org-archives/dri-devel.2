Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CF7606A31F
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzLMFN4L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5829410E777;
	Fri, 25 Dec 2026 23:17:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 122C510E21E
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:16:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E96F543E51;
 Fri, 25 Dec 2026 23:16:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798240611;
 b=rhYzjF6womWWY2Bp3tJIv9YsKRFh/gEDARRunS2afem70b0aUMqQFSXyL/iC8LK6Rclv
 psv7h6aHruWWxDIXoAg4jKuBLIXVpPkEh32LDftKtSipCV9vrpSan2ZbcJznRRXxCygG1
 1669UZdsy9JCeFS8MqlCyCI/TNVWy4+y1jF02ZaaWaJ0vh4Y+SKN0dlfQG2HfbNkIjo/R
 2F9HuzVy8lE6nvH4EH1T1LDn8ptWdQpdWD0rbElyNuDzafypQuX8K8HK6kDRKH12MEcRH
 PPPtj27l0gpefuE7nDyis8U1ur+KDL5r5Osk+4AUk1Yx6LlDPTQGaa2gNCiBbKXVxPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798240611;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Cxv3djSjz5iMA1O5fBhJasDfKtx2/5g/G7mI/ocW2f0=;
 b=tncZSjLj+JQADLsGiNPNC4I75elfD9jzmma/Qn18ETEo1/gvTYNZmMNNxV3RZt9Lta5r
 K71dOKaMAyWp6B6JAAluFiFItLAWe4qpePpgvmWcMDDETgu9ZeJJoCai6iweNFQrnwn7k
 6uiQrT4wSoLsMH6I/qAb77/k7Wj4UA/1+3m0o98YhG6rWB0nVlEChXJym2yYL23xKVOgz
 ZC9mgqQytK6HPo97phF8iso4Pt6RTwP2N4CJui3oJVrr9TRaXNO0IabdNKIiPwY3IXfPS
 iMadHn+BlwgObUiInTjZVjuA0GIwZrYhBQNLnXsedp1r9efq/Lypkq427v8t4csMu5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0A17F1F000DC;
 Fri, 25 Dec 2026 23:16:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798240611;
 bh=Cxv3djSjz5iMA1O5fBhJasDfKtx2/5g/G7mI/ocW2f0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=WzLMFN4LiDlqTW+Ot6qFrtekDknFncRDwu8dh2pHAxtj0lRHOmRmlNoDG2NnMnBp9
 0aVvMieBLDcaO8qOd3Q+Rp/yts5TD2WO1Z+z0zj5xNLdWLD0L0OYYwqD9MVXmRssWo
 BpseDGg5K42XHzQeMwMSUzQw6yjZ2UOf09yrgKRdQljZx2z7rfcKvNWi2ASLFcU/VJ
 hr9e0S0INU3EUQJ8Y5pv53MjJSHP2OJxGKEM89CdPUHaKvVNnfrnZqqAMkoswKmlhp
 xt+Q7FDb/0DkLTCmCGJ6x7Z8wQ0O0RNeR7qu63Gpy/UCQEcSnOsK2Tm78UjIMrvJol
 Z7mmySAGE/ocw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8B9B157AA7;
 Fri, 25 Dec 2026 23:16:50 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 16:16:32 -0700
Subject: [PATCH v3 3/3] drm/vkms: Add KUnit tests for RGB565 and BGR565
 read conversions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-rgb565-test-v3-3-9415d61c3173@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798240609; l=5299;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=xv7rKhbgPA1IIqO/pXCat8FixC7K2Qj3YgOLcCVlgbQ=;
 b=lxhZYZb3OzazLUPfZY5xBugIIrFWYUllPRthJ1Ux48u9b5zuQopizoyyEnuiqxcGsQch5Kfkv
 Xd+S+gYPy+PBZobG9iJ2bAWfByB1WqlhoXOjGI/1mZtaHRCWlmBm4bd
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

argb_u16_from_RGB565() and argb_u16_from_BGR565() now use the
channels_to_argb_u16() helper added in commit 3d50b0358bb1 ("drm/vkms:
add a helper for channel to argb_u16 conversion"). Test them against
hand-computed values, using the same table-driven layout.

Make both functions visible to KUnit.

Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 41 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           |  6 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |  2 ++
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index 4364d292b265..e5a4c1d8f4ef 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -392,10 +392,51 @@ static void vkms_format_test_argb_u16_from_u8(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, out.a, 0xffff);
 }
 
+struct u16_565_read_case {
+	const char *name;
+	struct pixel_argb_u16 (*read)(const __le16 *pixel);
+	u16 in;
+	u16 r, g, b;
+};
+
+static const struct u16_565_read_case u16_565_read_cases[] = {
+	{ "RGB565/zero",       argb_u16_from_RGB565, 0x0000,     0,     0,     0 },
+	{ "RGB565/max",        argb_u16_from_RGB565, 0xffff, 65535, 65535, 65535 },
+	{ "RGB565/red-only",   argb_u16_from_RGB565, 0xf800, 65535,     0,     0 },
+	{ "RGB565/green-only", argb_u16_from_RGB565, 0x07e0,     0, 65535,     0 },
+	{ "RGB565/blue-only",  argb_u16_from_RGB565, 0x001f,     0,     0, 65535 },
+	{ "RGB565/low",        argb_u16_from_RGB565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
+	{ "RGB565/mid",        argb_u16_from_RGB565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
+	{ "RGB565/distinct",   argb_u16_from_RGB565, 0xfc00, 65535, 33288,     0 }, /* 31,32,0 */
+	{ "BGR565/zero",       argb_u16_from_BGR565, 0x0000,     0,     0,     0 },
+	{ "BGR565/max",        argb_u16_from_BGR565, 0xffff, 65535, 65535, 65535 },
+	{ "BGR565/red-only",   argb_u16_from_BGR565, 0x001f, 65535,     0,     0 },
+	{ "BGR565/green-only", argb_u16_from_BGR565, 0x07e0,     0, 65535,     0 },
+	{ "BGR565/blue-only",  argb_u16_from_BGR565, 0xf800,     0,     0, 65535 },
+	{ "BGR565/low",        argb_u16_from_BGR565, 0x0821,  2114,  1040,  2114 }, /* 1,1,1 */
+	{ "BGR565/mid",        argb_u16_from_BGR565, 0x8410, 33825, 33288, 33825 }, /* 16,32,16 */
+	{ "BGR565/distinct",   argb_u16_from_BGR565, 0x041f, 65535, 33288,     0 }, /* 31,32,0 */
+};
+
+KUNIT_ARRAY_PARAM_DESC(u16_565_read, u16_565_read_cases, name);
+
+static void vkms_format_test_argb_u16_from_le16(struct kunit *test)
+{
+	const struct u16_565_read_case *c = test->param_value;
+	__le16 px = cpu_to_le16(c->in);
+	struct pixel_argb_u16 out = c->read(&px);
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
 	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_u8, u8_read_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_from_le16, u16_565_read_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index ed76d926bb88..6adff4b87b26 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -251,21 +251,23 @@ static struct pixel_argb_u16 channels_to_argb_u16(u16 in_r, u16 in_g, u16 in_b,
 	return out_pixel;
 }
 
-static struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel)
 {
 	u16 rgb_565 = le16_to_cpu(*pixel);
 
 	return channels_to_argb_u16((rgb_565 >> 11) & 0x1f, (rgb_565 >> 5) & 0x3f,
 				    rgb_565 & 0x1f, 0xffff, 5, 6, 5, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_RGB565);
 
-static struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
+VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel)
 {
 	u16 bgr_565 = le16_to_cpu(*pixel);
 
 	return channels_to_argb_u16(bgr_565 & 0x1f, (bgr_565 >> 5) & 0x3f,
 				    (bgr_565 >> 11) & 0x1f, 0xffff, 5, 6, 5, 0);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_from_BGR565);
 
 VISIBLE_IF_KUNIT struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel)
 {
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index 368b778592d4..32d6f8f12bf5 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -22,6 +22,8 @@ struct pixel_argb_u16 argb_u16_from_RGB332(u8 pixel);
 struct pixel_argb_u16 argb_u16_from_BGR233(u8 pixel);
 void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+struct pixel_argb_u16 argb_u16_from_RGB565(const __le16 *pixel);
+struct pixel_argb_u16 argb_u16_from_BGR565(const __le16 *pixel);
 #endif
 
 #endif /* _VKMS_FORMATS_H_ */

-- 
2.53.0


