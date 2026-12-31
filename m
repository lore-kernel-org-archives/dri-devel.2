Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6460B606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qqFmzsXE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6AF210E8E3;
	Thu, 31 Dec 2026 01:16:08 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28AF710E8D4
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679721;
 bh=CoU/CeN2ZqgoTqjVRAldBXHcofFfS+pq20u9Jjal/Eo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=qqFmzsXE7LYwp46h3IpcrVlptadW/s1eTfgAM8koBaI8RvraM+SLQGPZJayvLUHxq
 PS5fovgs4KqIqLHDO3QgklvkxsNqenGbekSe/HUMDR2L01LMh9pYc3bjdBycDZ7iG7
 G390adLnSPLkDq+/u1Lr666bxD4rv14QUG+oopcnfP+FDh0F1NywG5TQSCCpywKibK
 ULO4HFrWHgvWN/8jIPl5OueY+1wZA18IhVmUGEijv01jHiDHyFEYErBl8obz9VUL0o
 tpIl+mCePSNiOa/hQ04Akp9GHEHgbv8C2fdbLXP4PptN0dDcWox0PKYxtrQQrYSv+3
 xHKZmEJRNJ8+Q==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id D6E7917E0FC6;
 Thu, 31 Dec 2026 02:15:20 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:19 +0200
Subject: [PATCH 08/11] drm/tests: Add KUnit tests for HF-VSIF helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-8-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
In-Reply-To: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Daniel Stone <daniel.stone@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, kernel@collabora.com, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add KUnit coverage for the HDMI Forum Vendor Specific InfoFrame
(HF-VSIF) helpers, checking:

- the initialized frame and the packed minimal frame (header, OUI byte
  order, checksum)
- the ALLM and CCBPC fields in PB5
- the 3D payloads (Frame Packing, Side-by-Side (Half) with 3D_Ext_Data,
  3D_AddInfo, disparity data followed by metadata), each with a
  pack/unpack round-trip
- rejection of inconsistent frames or reserved CCBPC values by
  hdmi_forum_vendor_infoframe_check()
- rejection of truncated buffers, unknown OUIs or unsupported HF-VSIF
  versions by hdmi_infoframe_unpack(), while ignoring trailing padding

The HDMI infoframe library has no KUnit coverage of its own and DRM is
its main user, hence place the suite under drivers/gpu/drm/tests/ and
build it as part of CONFIG_DRM_KUNIT_TEST.  CONFIG_DRM already selects
CONFIG_HDMI, so no further dependencies are needed.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/tests/Makefile                  |   1 +
 drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c | 353 ++++++++++++++++++++++++
 2 files changed, 354 insertions(+)

diff --git a/drivers/gpu/drm/tests/Makefile b/drivers/gpu/drm/tests/Makefile
index 42207df1d1c8..80a7983645a6 100644
--- a/drivers/gpu/drm/tests/Makefile
+++ b/drivers/gpu/drm/tests/Makefile
@@ -16,6 +16,7 @@ obj-$(CONFIG_DRM_KUNIT_TEST) += \
 	drm_format_test.o \
 	drm_framebuffer_test.o \
 	drm_gem_shmem_test.o \
+	drm_hdmi_infoframe_test.o \
 	drm_hdmi_state_helper_test.o \
 	drm_managed_test.o \
 	drm_mm_test.o \
diff --git a/drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c b/drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c
new file mode 100644
index 000000000000..be541507206c
--- /dev/null
+++ b/drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c
@@ -0,0 +1,353 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * KUnit tests for the HDMI infoframe library
+ *
+ * Currently focused on the HDMI Forum Vendor Specific InfoFrame
+ * (HF-VSIF) helpers defined by the HDMI 2.1 specification.
+ */
+
+#include <kunit/test.h>
+#include <linux/hdmi.h>
+#include <linux/string.h>
+
+/* Recompute the checksum of a modified infoframe of @len bytes. */
+static void hdmi_test_fix_checksum(u8 *buf, size_t len)
+{
+	u8 csum = 0;
+	size_t i;
+
+	buf[3] = 0;
+	for (i = 0; i < len; i++)
+		csum += buf[i];
+	buf[3] = (u8)(0x100 - csum);
+}
+
+static void drm_test_hdmi_forum_init_minimal(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe frame;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+
+	KUNIT_EXPECT_EQ(test, frame.type, HDMI_INFOFRAME_TYPE_VENDOR);
+	KUNIT_EXPECT_EQ(test, frame.version, 1);
+	KUNIT_EXPECT_EQ(test, frame.oui, HDMI_FORUM_IEEE_OUI);
+	KUNIT_EXPECT_EQ(test, frame.hf_vsif_ver, 1);
+	KUNIT_EXPECT_EQ(test, frame.length, HDMI_FORUM_VENDOR_INFOFRAME_SIZE);
+	KUNIT_EXPECT_EQ(test, frame.s3d_f_struct, HDMI_3D_STRUCTURE_INVALID);
+	KUNIT_EXPECT_FALSE(test, frame.s3d_valid);
+	KUNIT_EXPECT_FALSE(test, frame.allm);
+
+	KUNIT_EXPECT_EQ(test, hdmi_forum_vendor_infoframe_check(&frame), 0);
+}
+
+static void drm_test_hdmi_forum_pack_minimal(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe frame;
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+
+	ret = hdmi_forum_vendor_infoframe_pack(&frame, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, HDMI_INFOFRAME_HEADER_SIZE +
+				   HDMI_FORUM_VENDOR_INFOFRAME_SIZE);
+
+	/* Header. */
+	KUNIT_EXPECT_EQ(test, buf[0], HDMI_INFOFRAME_TYPE_VENDOR);
+	KUNIT_EXPECT_EQ(test, buf[1], 1);
+	KUNIT_EXPECT_EQ(test, buf[2], HDMI_FORUM_VENDOR_INFOFRAME_SIZE);
+	/* OUI: 0xc45dd8, transmitted little-endian. */
+	KUNIT_EXPECT_EQ(test, buf[4], 0xd8);
+	KUNIT_EXPECT_EQ(test, buf[5], 0x5d);
+	KUNIT_EXPECT_EQ(test, buf[6], 0xc4);
+	/* HF-VSIF version. */
+	KUNIT_EXPECT_EQ(test, buf[7], 1);
+	/* PB5: CCBPC=0, ALLM=0, 3D_Valid=0. */
+	KUNIT_EXPECT_EQ(test, buf[8], 0);
+
+	/* Checksum must validate (sum of all bytes is zero modulo 256). */
+	{
+		u8 sum = 0;
+		size_t i;
+
+		for (i = 0; i < (size_t)ret; i++)
+			sum += buf[i];
+		KUNIT_EXPECT_EQ(test, sum, 0);
+	}
+}
+
+static void drm_test_hdmi_forum_pack_allm_ccbpc(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe frame;
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+	frame.allm = true;
+	frame.ccbpc = 5; /* 12 bpc */
+
+	ret = hdmi_forum_vendor_infoframe_pack(&frame, buf, sizeof(buf));
+	KUNIT_ASSERT_GT(test, ret, 0);
+
+	/* PB5 layout: (ccbpc << 4) | (allm << 1) | 3d_valid */
+	KUNIT_EXPECT_EQ(test, buf[8], (5 << 4) | (1 << 1));
+}
+
+static void drm_test_hdmi_forum_pack_3d_frame_packing(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe in, out;
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&in), 0);
+	in.s3d_valid = true;
+	in.s3d_f_struct = HDMI_3D_STRUCTURE_FRAME_PACKING;
+	in.allm = true;
+
+	ret = hdmi_forum_vendor_infoframe_pack(&in, buf, sizeof(buf));
+	KUNIT_ASSERT_GT(test, ret, 0);
+
+	/* Length grew by 1 (PB6) over the minimum. */
+	KUNIT_EXPECT_EQ(test, buf[2], HDMI_FORUM_VENDOR_INFOFRAME_SIZE + 1);
+
+	/* Round-trip through any_infoframe_unpack via hdmi_infoframe_unpack(). */
+	ret = hdmi_infoframe_unpack((union hdmi_infoframe *)&any, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, any.any.oui, HDMI_FORUM_IEEE_OUI);
+
+	out = any.hdmi_forum;
+	KUNIT_EXPECT_TRUE(test, out.allm);
+	KUNIT_EXPECT_TRUE(test, out.s3d_valid);
+	KUNIT_EXPECT_EQ(test, out.s3d_f_struct, HDMI_3D_STRUCTURE_FRAME_PACKING);
+	KUNIT_EXPECT_FALSE(test, out.s3d_addinfo_present);
+	KUNIT_EXPECT_FALSE(test, out.s3d_dispdata_present);
+	KUNIT_EXPECT_FALSE(test, out.s3d_metadata_present);
+}
+
+static void drm_test_hdmi_forum_pack_3d_side_by_side_half(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe in;
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&in), 0);
+	in.s3d_valid = true;
+	in.s3d_f_struct = HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF;
+	in.s3d_f_ext_data = 5;
+
+	ret = hdmi_forum_vendor_infoframe_pack(&in, buf, sizeof(buf));
+	KUNIT_ASSERT_GT(test, ret, 0);
+
+	/* SbS(half) requires the 3D_Ext_Data byte. */
+	KUNIT_EXPECT_EQ(test, buf[2], HDMI_FORUM_VENDOR_INFOFRAME_SIZE + 2);
+
+	ret = hdmi_infoframe_unpack((union hdmi_infoframe *)&any, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.s3d_f_struct,
+			HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF);
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.s3d_f_ext_data, 5);
+}
+
+static void drm_test_hdmi_forum_pack_3d_addinfo(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe in;
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&in), 0);
+	in.s3d_valid = true;
+	in.s3d_f_struct = HDMI_3D_STRUCTURE_FRAME_PACKING;
+	in.s3d_addinfo_present = true;
+	in.s3d_dualview = true;
+	in.s3d_view_depend = HDMI_3D_VIEW_DEPEND_RIGHT;
+	in.s3d_pref_2d_view = HDMI_3D_PREF_2D_VIEW_ANY;
+
+	ret = hdmi_forum_vendor_infoframe_pack(&in, buf, sizeof(buf));
+	KUNIT_ASSERT_GT(test, ret, 0);
+
+	/* PB7: DualView (4), ViewDependency (3:2), Preferred2DView (1:0) */
+	KUNIT_EXPECT_EQ(test, buf[10], BIT(4) | (1 << 2) | 3);
+
+	ret = hdmi_infoframe_unpack((union hdmi_infoframe *)&any, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_TRUE(test, any.hdmi_forum.s3d_dualview);
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.s3d_view_depend,
+			HDMI_3D_VIEW_DEPEND_RIGHT);
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.s3d_pref_2d_view,
+			HDMI_3D_PREF_2D_VIEW_ANY);
+}
+
+static void drm_test_hdmi_forum_pack_3d_dispdata_metadata(struct kunit *test)
+{
+	static const u8 disp[] = { 0xd0, 0xd1, 0xd2 };
+	static const u8 meta[] = { 0xe0, 0xe1 };
+	struct hdmi_forum_vendor_infoframe in;
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&in), 0);
+	in.s3d_valid = true;
+	in.s3d_f_struct = HDMI_3D_STRUCTURE_FRAME_PACKING;
+	in.s3d_dispdata_present = true;
+	in.s3d_dispdata_version = 1;
+	in.s3d_dispdata_length = sizeof(disp);
+	in.s3d_metadata_present = true;
+	in.s3d_metadata_type = 2;
+	in.s3d_metadata_length = sizeof(meta);
+	memcpy(in.s3d_data, disp, sizeof(disp));
+	memcpy(in.s3d_data + sizeof(disp), meta, sizeof(meta));
+
+	ret = hdmi_forum_vendor_infoframe_pack(&in, buf, sizeof(buf));
+	KUNIT_ASSERT_GT(test, ret, 0);
+
+	/* PB7: disparity header, PB8..: data, then metadata header and data. */
+	KUNIT_EXPECT_EQ(test, buf[10], (1 << 5) | sizeof(disp));
+	KUNIT_EXPECT_MEMEQ(test, &buf[11], disp, sizeof(disp));
+	KUNIT_EXPECT_EQ(test, buf[14], (2 << 5) | sizeof(meta));
+	KUNIT_EXPECT_MEMEQ(test, &buf[15], meta, sizeof(meta));
+
+	ret = hdmi_infoframe_unpack((union hdmi_infoframe *)&any, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.s3d_dispdata_length, sizeof(disp));
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.s3d_metadata_length, sizeof(meta));
+	KUNIT_EXPECT_MEMEQ(test, any.hdmi_forum.s3d_data, in.s3d_data,
+			   sizeof(disp) + sizeof(meta));
+}
+
+static void drm_test_hdmi_forum_check_invalid(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe frame;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+
+	frame.version = 2; /* invalid */
+	KUNIT_EXPECT_LT(test, hdmi_forum_vendor_infoframe_check(&frame), 0);
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+	frame.oui = HDMI_IEEE_OUI; /* wrong OUI */
+	KUNIT_EXPECT_LT(test, hdmi_forum_vendor_infoframe_check(&frame), 0);
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+	/* s3d_valid asserted but f_struct is INVALID. */
+	frame.s3d_valid = true;
+	KUNIT_EXPECT_LT(test, hdmi_forum_vendor_infoframe_check(&frame), 0);
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+	frame.ccbpc = 9; /* 16 bpc, highest valid value */
+	KUNIT_EXPECT_EQ(test, hdmi_forum_vendor_infoframe_check(&frame), 0);
+	frame.ccbpc = 10; /* reserved */
+	KUNIT_EXPECT_LT(test, hdmi_forum_vendor_infoframe_check(&frame), 0);
+}
+
+static void drm_test_hdmi_forum_unpack_rejects_short_buffer(struct kunit *test)
+{
+	union hdmi_vendor_any_infoframe any = { 0 };
+	/* Header + PB1-PB5 = 9 bytes, but claim length=20. */
+	u8 buf[HDMI_INFOFRAME_HEADER_SIZE + 5] = {
+		HDMI_INFOFRAME_TYPE_VENDOR, 1, 20,
+		0, 0xd8, 0x5d, 0xc4, 1,
+	};
+
+	KUNIT_EXPECT_LT(test,
+			hdmi_infoframe_unpack((union hdmi_infoframe *)&any,
+					      buf, sizeof(buf)),
+			0);
+}
+
+static void drm_test_hdmi_forum_unpack_rejects_bad_oui(struct kunit *test)
+{
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_HEADER_SIZE + 5] = {
+		HDMI_INFOFRAME_TYPE_VENDOR, 1, 5,
+		0,
+		0x11, 0x22, 0x33, /* unknown OUI */
+		1, 0,
+	};
+
+	hdmi_test_fix_checksum(buf, sizeof(buf));
+
+	KUNIT_EXPECT_LT(test,
+			hdmi_infoframe_unpack((union hdmi_infoframe *)&any,
+					      buf, sizeof(buf)),
+			0);
+}
+
+static void drm_test_hdmi_forum_unpack_rejects_bad_version(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe frame;
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+
+	ret = hdmi_forum_vendor_infoframe_pack(&frame, buf, sizeof(buf));
+	KUNIT_ASSERT_GT(test, ret, 0);
+
+	/* PB4: HF-VSIF version, only version 1 is defined. */
+	buf[7] = 2;
+	hdmi_test_fix_checksum(buf, ret);
+
+	KUNIT_EXPECT_LT(test,
+			hdmi_infoframe_unpack((union hdmi_infoframe *)&any,
+					      buf, sizeof(buf)),
+			0);
+}
+
+static void drm_test_hdmi_forum_unpack_ignores_padding(struct kunit *test)
+{
+	struct hdmi_forum_vendor_infoframe frame;
+	union hdmi_vendor_any_infoframe any = { 0 };
+	u8 buf[HDMI_INFOFRAME_SIZE(MAX)] = { 0 };
+	ssize_t ret;
+
+	KUNIT_ASSERT_EQ(test, hdmi_forum_vendor_infoframe_init(&frame), 0);
+	frame.allm = true;
+
+	ret = hdmi_forum_vendor_infoframe_pack(&frame, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, HDMI_INFOFRAME_HEADER_SIZE +
+				   HDMI_FORUM_VENDOR_INFOFRAME_SIZE);
+
+	/* Declare 3 extra (zero) padding bytes beyond the payload. */
+	buf[2] = HDMI_FORUM_VENDOR_INFOFRAME_SIZE + 3;
+	hdmi_test_fix_checksum(buf, HDMI_INFOFRAME_HEADER_SIZE + buf[2]);
+
+	ret = hdmi_infoframe_unpack((union hdmi_infoframe *)&any, buf, sizeof(buf));
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_ASSERT_EQ(test, any.any.oui, HDMI_FORUM_IEEE_OUI);
+	KUNIT_EXPECT_TRUE(test, any.hdmi_forum.allm);
+	KUNIT_EXPECT_EQ(test, any.hdmi_forum.length,
+			HDMI_FORUM_VENDOR_INFOFRAME_SIZE);
+	KUNIT_EXPECT_EQ(test, hdmi_forum_vendor_infoframe_check(&any.hdmi_forum), 0);
+}
+
+static struct kunit_case drm_hdmi_forum_infoframe_tests[] = {
+	KUNIT_CASE(drm_test_hdmi_forum_init_minimal),
+	KUNIT_CASE(drm_test_hdmi_forum_pack_minimal),
+	KUNIT_CASE(drm_test_hdmi_forum_pack_allm_ccbpc),
+	KUNIT_CASE(drm_test_hdmi_forum_pack_3d_frame_packing),
+	KUNIT_CASE(drm_test_hdmi_forum_pack_3d_side_by_side_half),
+	KUNIT_CASE(drm_test_hdmi_forum_pack_3d_addinfo),
+	KUNIT_CASE(drm_test_hdmi_forum_pack_3d_dispdata_metadata),
+	KUNIT_CASE(drm_test_hdmi_forum_check_invalid),
+	KUNIT_CASE(drm_test_hdmi_forum_unpack_rejects_short_buffer),
+	KUNIT_CASE(drm_test_hdmi_forum_unpack_rejects_bad_oui),
+	KUNIT_CASE(drm_test_hdmi_forum_unpack_rejects_bad_version),
+	KUNIT_CASE(drm_test_hdmi_forum_unpack_ignores_padding),
+	{}
+};
+
+static struct kunit_suite drm_hdmi_forum_infoframe_test_suite = {
+	.name = "drm_hdmi_forum_infoframe",
+	.test_cases = drm_hdmi_forum_infoframe_tests,
+};
+
+kunit_test_suite(drm_hdmi_forum_infoframe_test_suite);
+
+MODULE_AUTHOR("Cristian Ciocaltea <cristian.ciocaltea@collabora.com>");
+MODULE_DESCRIPTION("KUnit test for the HDMI infoframe library");
+MODULE_LICENSE("GPL");

-- 
2.56.0

