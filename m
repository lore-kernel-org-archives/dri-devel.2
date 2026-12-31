Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59599606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 05:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czicqPtC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0FF810E02E;
	Thu, 31 Dec 2026 05:33:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 297A810F1B8
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 05:33:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 611226060A;
 Thu, 31 Dec 2026 05:33:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798695185;
 b=LEWOA5MkL8HQM58mMzsIcaBIqeU/TI9JeYNg0JrQ0L/3q8RatN3Glh0G8YvdwCLt69Ox
 RoGc/8x4DJv7RYxhmKXiX3rEnRs6y6IUT/6mcjN4Z75jy1dg3kiayDDuHjZ4wosjJJtbG
 JH+9ujBdDomzsJj3JXX86yxBLjaCY4bTGCM31Pb51lni4eOupuVpYY7cc9kpphxOu4Lpk
 gIKzyjZpGfzodqgV2sm1Qb7hibYCtyPhhI9tL7McnJUH2KKXmuNImRkxVU9+Hd7SWw6gp
 5UhqcRkeAZbJkAtj/HQW1ATkYzf5D47GXw8F13+0iPxgIYsYgisdRNPaXBRUCXWQdCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798695185;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+By9W2QJ6GToIf/epW6ev943h2xKEkkysiB1oOxmolM=;
 b=tmLQhYgq2R8ENkxs7Kg+niR87Z47+AGCBhi1KN3LG4s1HW593p2PsbJajQWSap5eZrxs
 9KZIvdcriAN+8gNmkWF/qRJiM0lCE9iGj9HFSja28O69SfAc2sTZE17OBhcx7KMms2QcA
 LczQtYJ5Df3KlO1dEkmtvpWyZycglg69DM/YCrFOeuz91l9uL1UStMzSEOYH4afZhztI8
 RtSDtKwTE3ds1AT8f2cW1GPJYiWkJqjFJr52mn1PnjmXnjZjN7b30Z0zcmdSZwrkyadjZ
 hEwdda7QuHXVV28yedRq/oNK2uKm+DiUxxFFlUd4owCDCDX6g7urSTZGU8ZNqXMlM9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 590051F000DC;
 Thu, 31 Dec 2026 05:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798695185;
 bh=+By9W2QJ6GToIf/epW6ev943h2xKEkkysiB1oOxmolM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=czicqPtC2MPQJgv0mPQhA/LV3TnDxKOMGE6GjgDIrzmaE7rzP9do6Vb6XwIfcvEvl
 AE9mtlSWXjK7uLN9yylOlpsSuJrdjnf02loFlAbKN78uMaBsRWl1WU7KdD2zX0M99e
 3enD6GIQ4ugpG35V1LB3jXkx3u+E4H3dsR6i1e44WCXRT65py7SZuwfP7sUX3IURQ2
 SSRiDCz+yaMk7jcL9upMhGDnEWJbGIbO7LPWoy1oa/typOPDJd3U+jkvpbTI/CNXPa
 tc0XuCyyCKXqDc2xj3KykIE7IrV5ZQ9uHTku4AEXk2H/shb32juF9Dq8rPSlXllXMl
 NFBfowTYcVT/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D8FF858D65;
 Thu, 31 Dec 2026 05:33:03 +0000 (UTC)
From: Sidharth Saha via B4 Relay <devnull+ssaha2000.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 22:32:59 -0700
Subject: [PATCH v4 1/3] drm/vkms: Add KUnit tests for packed RGB writeback
 conversions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-rgb565-test-v4-1-df36eee3529b@gmail.com>
References: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
In-Reply-To: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Sidharth Saha <ssaha2000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798695183; l=9081;
 i=ssaha2000@gmail.com; s=20261116; h=from:subject:message-id;
 bh=EuaZRfeKJQii68mpVjOyfIHz1zkRt1+hRm2aIZbyLRo=;
 b=f8nugN55dTDf3EO3Eg1UBYYRxTNrElMnxyRvYZ9bykBI75/Fc1lfJ9zZu9n4rXFrAItwuuDPk
 fEiJolTYek1D3pb7NS2zXMG1VlR7vV1y3C+NErqg028UbPzK/pPTqab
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sidharth Saha <ssaha2000@gmail.com>

Add a table-driven test for the RGB565, BGR565, RGB332 and BGR233
writeback conversions. Each row names the converter, its input and the
expected packed value, so a new format only needs new rows.

The RGB565 rounding fixed in commit ab87f558dcfb ("drm/vkms: Fix RGB565
pixel conversion") was lost once in a refactor and restored by
commit 13d8b253a899 ("drm/vkms: make argb_u16_to_RGB565 round
resulting values"). The below-step and above-step rows guard it.

Make the four converters visible to KUnit.

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
Acked-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Sidharth Saha <ssaha2000@gmail.com>
---
 drivers/gpu/drm/vkms/tests/vkms_format_test.c | 89 +++++++++++++++++++++++++++
 drivers/gpu/drm/vkms/vkms_formats.c           | 12 ++--
 drivers/gpu/drm/vkms/vkms_formats.h           |  4 ++
 3 files changed, 101 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vkms/tests/vkms_format_test.c b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
index bbb1ad18c99f..9fb48defc423 100644
--- a/drivers/gpu/drm/vkms/tests/vkms_format_test.c
+++ b/drivers/gpu/drm/vkms/tests/vkms_format_test.c
@@ -265,8 +265,97 @@ KUNIT_ARRAY_PARAM(yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_cases,
 		  vkms_format_test_yuv_u16_to_argb_u16_case_desc
 );
 
+struct packed_write_case {
+	const char *name;
+	pixel_write_t write;
+	struct pixel_argb_u16 in;
+	u16 expected;
+	size_t width;
+};
+
+static const struct packed_write_case packed_write_cases[] = {
+	{ "RGB565/zero", argb_u16_to_RGB565,
+	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x0000, 2 },
+	{ "RGB565/max", argb_u16_to_RGB565,
+	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xffff, 2 },
+	{ "RGB565/midpoint", argb_u16_to_RGB565,	/* r=16, g=32, b=16 */
+	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x8410, 2 },
+	{ "RGB565/below-step", argb_u16_to_RGB565,	/* r=0, g=0, b=0 */
+	  { .a = 0xffff, .r = 1057, .g = 0, .b = 0 }, 0x0000, 2 },
+	{ "RGB565/above-step", argb_u16_to_RGB565,	/* r=1, g=0, b=0 */
+	  { .a = 0xffff, .r = 1058, .g = 0, .b = 0 }, 0x0800, 2 },
+	{ "RGB565/distinct", argb_u16_to_RGB565,	/* r=31, g=32, b=0 */
+	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0xfc00, 2 },
+	{ "BGR565/zero", argb_u16_to_BGR565,
+	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x0000, 2 },
+	{ "BGR565/max", argb_u16_to_BGR565,
+	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xffff, 2 },
+	{ "BGR565/midpoint", argb_u16_to_BGR565,	/* r=16, g=32, b=16 */
+	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x8410, 2 },
+	{ "BGR565/below-step", argb_u16_to_BGR565,	/* r=0, g=0, b=0 */
+	  { .a = 0xffff, .r = 1057, .g = 0, .b = 0 }, 0x0000, 2 },
+	{ "BGR565/above-step", argb_u16_to_BGR565,	/* r=1, g=0, b=0 */
+	  { .a = 0xffff, .r = 1058, .g = 0, .b = 0 }, 0x0001, 2 },
+	{ "BGR565/distinct", argb_u16_to_BGR565,	/* r=31, g=32, b=0 */
+	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0x041f, 2 },
+	{ "RGB332/zero", argb_u16_to_RGB332,
+	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x00, 1 },
+	{ "RGB332/max", argb_u16_to_RGB332,
+	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xff, 1 },
+	{ "RGB332/red-only", argb_u16_to_RGB332,
+	  { .a = 0xffff, .r = 0xffff, .g = 0, .b = 0 }, 0xe0, 1 },
+	{ "RGB332/green-only", argb_u16_to_RGB332,
+	  { .a = 0xffff, .r = 0, .g = 0xffff, .b = 0 }, 0x1c, 1 },
+	{ "RGB332/blue-only", argb_u16_to_RGB332,
+	  { .a = 0xffff, .r = 0, .g = 0, .b = 0xffff }, 0x03, 1 },
+	{ "RGB332/midpoint", argb_u16_to_RGB332,	/* r=4, g=4, b=2 */
+	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0x92, 1 },
+	{ "RGB332/steps-1", argb_u16_to_RGB332,	/* r=1, g=0, b=0 */
+	  { .a = 0xffff, .r = 4682, .g = 4681, .b = 10922 }, 0x20, 1 },
+	{ "RGB332/steps-2", argb_u16_to_RGB332,	/* r=0, g=1, b=1 */
+	  { .a = 0xffff, .r = 4681, .g = 4682, .b = 10923 }, 0x05, 1 },
+	{ "RGB332/round-trip", argb_u16_to_RGB332,	/* r=4, g=5, b=2 */
+	  { .a = 0xffff, .r = 37449, .g = 46811, .b = 43690 }, 0x96, 1 },
+	{ "RGB332/distinct", argb_u16_to_RGB332,	/* r=7, g=4, b=0 */
+	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0xf0, 1 },
+	{ "BGR233/zero", argb_u16_to_BGR233,
+	  { .a = 0xffff, .r = 0, .g = 0, .b = 0 }, 0x00, 1 },
+	{ "BGR233/max", argb_u16_to_BGR233,
+	  { .a = 0xffff, .r = 0xffff, .g = 0xffff, .b = 0xffff }, 0xff, 1 },
+	{ "BGR233/red-only", argb_u16_to_BGR233,
+	  { .a = 0xffff, .r = 0xffff, .g = 0, .b = 0 }, 0x07, 1 },
+	{ "BGR233/green-only", argb_u16_to_BGR233,
+	  { .a = 0xffff, .r = 0, .g = 0xffff, .b = 0 }, 0x38, 1 },
+	{ "BGR233/blue-only", argb_u16_to_BGR233,
+	  { .a = 0xffff, .r = 0, .g = 0, .b = 0xffff }, 0xc0, 1 },
+	{ "BGR233/midpoint", argb_u16_to_BGR233,	/* r=4, g=4, b=2 */
+	  { .a = 0xffff, .r = 0x8000, .g = 0x8000, .b = 0x8000 }, 0xa4, 1 },
+	{ "BGR233/steps-1", argb_u16_to_BGR233,	/* r=1, g=0, b=0 */
+	  { .a = 0xffff, .r = 4682, .g = 4681, .b = 10922 }, 0x01, 1 },
+	{ "BGR233/steps-2", argb_u16_to_BGR233,	/* r=0, g=1, b=1 */
+	  { .a = 0xffff, .r = 4681, .g = 4682, .b = 10923 }, 0x48, 1 },
+	{ "BGR233/round-trip", argb_u16_to_BGR233,	/* r=4, g=5, b=2 */
+	  { .a = 0xffff, .r = 37449, .g = 46811, .b = 43690 }, 0xac, 1 },
+	{ "BGR233/distinct", argb_u16_to_BGR233,	/* r=7, g=4, b=0 */
+	  { .a = 0xffff, .r = 0xffff, .g = 0x8000, .b = 0 }, 0x27, 1 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(packed_write, packed_write_cases, name);
+
+static void vkms_format_test_argb_u16_to_packed(struct kunit *test)
+{
+	const struct packed_write_case *c = test->param_value;
+	__le16 expected = cpu_to_le16(c->expected);
+	u16 out[1] = {};
+
+	c->write((u8 *)out, &c->in);
+
+	KUNIT_EXPECT_MEMEQ(test, out, &expected, c->width);
+}
+
 static struct kunit_case vkms_format_test_cases[] = {
 	KUNIT_CASE_PARAM(vkms_format_test_yuv_u16_to_argb_u16, yuv_u16_to_argb_u16_gen_params),
+	KUNIT_CASE_PARAM(vkms_format_test_argb_u16_to_packed, packed_write_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 9baf88d209b2..79e99c330533 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -693,7 +693,7 @@ static void argb_u16_to_channels(u16 *out_r, u16 *out_g, u16 *out_b, u16 *out_a,
 		*out_a = u16_to_channel(a_size, in_pixel->a);
 }
 
-static void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	__le16 *pixel = (__le16 *)out_pixel;
 	u16 r, g, b;
@@ -702,8 +702,9 @@ static void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*pixel = cpu_to_le16(r << 11 | g << 5 | b);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_RGB565);
 
-static void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	__le16 *pixel = (__le16 *)out_pixel;
 	u16 r, g, b;
@@ -712,8 +713,9 @@ static void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*pixel = cpu_to_le16(b << 11 | g << 5 | r);
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR565);
 
-static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	u16 r, g, b;
 
@@ -721,8 +723,9 @@ static void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*out_pixel = r << 5 | g << 2 | b;
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_RGB332);
 
-static void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
+VISIBLE_IF_KUNIT void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel)
 {
 	u16 r, g, b;
 
@@ -730,6 +733,7 @@ static void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pi
 
 	*out_pixel = b << 6 | g << 3 | r;
 }
+EXPORT_SYMBOL_IF_KUNIT(argb_u16_to_BGR233);
 
 /**
  * vkms_writeback_row() - Generic loop for all supported writeback format. It is executed just
diff --git a/drivers/gpu/drm/vkms/vkms_formats.h b/drivers/gpu/drm/vkms/vkms_formats.h
index d969cc669a5e..dda4604c95b5 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.h
+++ b/drivers/gpu/drm/vkms/vkms_formats.h
@@ -16,6 +16,10 @@ void get_conversion_matrix_to_argb_u16(u32 format, enum drm_color_encoding encod
 #if IS_ENABLED(CONFIG_KUNIT)
 struct pixel_argb_u16 argb_u16_from_yuv161616(const struct conversion_matrix *matrix,
 					      u16 y, u16 channel_1, u16 channel_2);
+void argb_u16_to_RGB565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+void argb_u16_to_BGR565(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+void argb_u16_to_RGB332(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
+void argb_u16_to_BGR233(u8 *out_pixel, const struct pixel_argb_u16 *in_pixel);
 #endif
 
 #endif /* _VKMS_FORMATS_H_ */

-- 
2.53.0


