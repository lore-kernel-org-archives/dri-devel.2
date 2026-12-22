Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A737606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cPfAhle
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C35710F08D;
	Wed, 23 Dec 2026 08:44:23 +0000 (UTC)
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E4B110EF44
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:52:17 +0000 (UTC)
Received: by mail-dy2-f6.google.com with SMTP id
 5a478bee46e88-38d053e19edso21368eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961936; x=1798566736; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
 b=0cPfAhleeJTOq21YmRPGYvAkU3QumHSUQlaC7ZU+aN5PUe2kspauNIcnpaF6u4Jyao
 af9WdtgYut7sbQfpKbz1MnV1jaTfQwgSRYhSdETs02fNnfSiuc+/LYECn3h9bDykEOHS
 iFoD/0OUK01aRtoMTSWfVzUYiobGx62FWsqcbbSaLKT4Z3XdtP8qjzXsTVMqBK4AmspK
 GyXyk6nrfT8Gur0gTvs8EJiptQtuhxLJOLxe54vO1KmKbVqNcnZN8wP2ujT7uayvzmlw
 1w8g4O4rwuDGoBeXFZhwwJz/NzOzccAIT8SSrxAMA8rf4Bvpkup3rrEb29Txu++16hpG
 AASQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961936; x=1798566736;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S0NM71CWXIs7ZpXzwXZziBn4deBtlmL+S0fJONgHPI0=;
 b=0hZWktaA+nlFLH0wViIwu4cQV1FtvDjLGHh0xMv7jfqdGxBbaacvs4AJ7qf8OEhh0p
 xRQhWqKLHJnrKT3sSEY3RzLHgUTpHLd3kK8+yIuBsVPz/qMuX29bEa7SuWMCHx2yJX3L
 686f7kxFXVqDajCc6pVY6rQYQPxt7APedeJcS3AAbWKtzbKcGhGOpfkKhw0HyaskMLtf
 nugOcJo9o5LFmB6cjQ9tIrqwpmO89rxgaSmTViK4jpH/yCju0Z5PaSTXNSKADCYgABBv
 TZrfBU1ic+6+01m+ZgKPNRKB9fbJb984jmNLSrAQ3MoCt4jrGd6k5jqtRRrkbZyxcAxH
 CbLA==
X-Forwarded-Encrypted: i=1;
 AL+hErH02DPGTMIlpxiv3NdX6E/QrSkhLGdRveSbDJ0rS+2nGCvGa8XX2OfcRGSGjPcF8+jjRf1RYmLLsEI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG/AEjUT9GfJFFtoAJ/ODAPbWZMT6AuwLgibuuowsS+JGcoxCIH
 UBmZWNZhBSIp3+N1ZNI6BKFOn0/ak69q4xqYRqjeDt61oPPe/vIa9rw=
X-Gm-Gg: AZFdTZcj/HiJz4i77wJoyIp+ohfLgi1x/IWBykBbL1CENgyeM9Bs4Mxec8O3bsRCle+
 9IeQirpgMH34JReK6nFHBe/tFoJVlaQzq3v5DPJt9e5qWtQM/XUTm2IdmQkFc9w+OeNY3QMb+xJ
 IOOoVp3imzTxfV94zChSE6DuFNpRBixZE187NpkfEnYNZVGFBg/K/hRAbLRr/d/bZII1EcaTcYQ
 wWVhg9+VVDT6L2fPZzd4yhdNEy5aCNkTfzPjXdoAcqMM3vWtRxiYAuZfXUO83FBPlvqunEZPOsJ
 QiVNTyOh+z0tBaUpwty36Kr1Uq52Gp6DaS1hYuw9JzsVJLjkAEopg1/1qf+HRBaBGOsyUEpDwtP
 Ry0pj8pk6NIIAX2uz2LXUP61/jMnb929+yEJ6ghBygn63SXx47DzZTKzS3HDW40NconFjUoxjxY
 JdQC2qw0M1lZhXNxGOdMOWcxsp2Jfhn27Dxn+MA/GjYwqz1tu86Cg6nGJjPJ4yZ550X73i6YUNb
 6H8FTiWbM+Eoo9aZULgU1pOOcXyMp6DGCILxq/8Nh3qUTWUyFgDruP6GSXezU+ehVL2JvyjHbMg
 /QASJVv3JSEY5ruHuGmpjRYx+9btGedxgL/lIkeYfmfoASM8S5UU0v+lfvbX+4A=
X-Received: by 2002:a05:7301:22a8:b0:381:761b:f335 with SMTP id
 5a478bee46e88-38b278dc188mr4136217eec.6.1797961936271; 
 Tue, 22 Dec 2026 09:52:16 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.52.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:52:15 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] drm/amd/display: Test plane,
 EDID and FRL bandwidth error paths
Date: Tue, 22 Dec 2026 23:19:27 +0530
Message-ID: <20261222175049.1212607-5-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

Add KUnit tests for the paths fixed in this series:

- dm_helpers_read_local_edid() rejects an EDID that is larger than the
  raw_edid buffer. The leak itself only shows up with kmemleak.
- amdgpu_dm_plane_init() removes the plane from the device when the
  color pipeline cannot be created. This fails without the fix.
- get_conv_frl_bw() does not report values left over from a previous
  stream. This fails without the fix.

Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 .../amdgpu_dm/tests/amdgpu_dm_helpers_test.c  | 47 +++++++++++++++++++
 .../tests/amdgpu_dm_mst_types_test.c          | 22 +++++++++
 .../amdgpu_dm/tests/amdgpu_dm_plane_test.c    | 39 +++++++++++++++
 3 files changed, 108 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
index d45397b5b2483..bd32a8e9d244f 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_helpers_test.c
@@ -4888,6 +4888,52 @@ static void dm_test_read_local_edid_corrupt_checksum(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, fixture.aconnector->base.edid_corrupt);
 }
 
+/**
+ * dm_test_read_local_edid_too_long - Test rejecting an EDID that does not fit
+ * @test: The KUnit test context
+ *
+ * An EDID with more blocks than the sink's raw_edid buffer can hold is rejected
+ * and not copied. The test passes even if the EDID is leaked on that path; use
+ * kmemleak to check for that.
+ */
+static void dm_test_read_local_edid_too_long(struct kunit *test)
+{
+	struct dm_test_local_edid fixture = dm_test_setup_local_edid(test);
+	size_t size = sizeof(fixture.sink->dc_edid.raw_edid) + EDID_LENGTH;
+	u8 extensions = size / EDID_LENGTH - 1;
+	struct dm_test_vbios_edid *vbios;
+	u8 *raw;
+
+	vbios = kunit_kzalloc(test, sizeof(*vbios), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vbios);
+	raw = kunit_kzalloc(test, size, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, raw);
+
+	/* All-zero extension blocks have a valid checksum. */
+	memcpy(raw, fixture.aux->edid, EDID_LENGTH);
+	raw[126] = extensions;
+	raw[127] -= extensions;
+
+	vbios->bios.funcs = &dm_test_vbios_edid_funcs;
+	vbios->result = BP_RESULT_OK;
+	vbios->fake_edid = raw;
+	vbios->fake_edid_size = size;
+
+	fixture.ctx->dc_bios = &vbios->bios;
+	fixture.link->ctx = fixture.ctx;
+	fixture.link->aux_mode = false;
+	fixture.link->ddc_hw_inst = GPIO_DDC_LINE_UNKNOWN;
+	fixture.link->connector_signal = SIGNAL_TYPE_EDP;
+
+	KUNIT_EXPECT_EQ(test,
+			dm_helpers_read_local_edid(fixture.ctx, fixture.link, fixture.sink),
+			EDID_BAD_INPUT);
+	/* Make sure it was the size check, not the missing blob check. */
+	KUNIT_ASSERT_NOT_NULL(test, fixture.aconnector->base.edid_blob_ptr);
+	KUNIT_EXPECT_EQ(test, fixture.aconnector->base.edid_blob_ptr->length, size);
+	KUNIT_EXPECT_EQ(test, fixture.sink->dc_edid.length, 0U);
+}
+
 static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	/* edid_extract_panel_id */
 	KUNIT_CASE(dm_test_edid_extract_panel_id_basic),
@@ -5104,6 +5150,7 @@ static struct kunit_case amdgpu_dm_helpers_test_cases[] = {
 	KUNIT_CASE(dm_test_read_local_edid_i2c_no_response),
 	KUNIT_CASE(dm_test_read_local_edid_vbios_embedded),
 	KUNIT_CASE(dm_test_read_local_edid_corrupt_checksum),
+	KUNIT_CASE(dm_test_read_local_edid_too_long),
 	{}
 };
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
index 60647d0224539..5f68f19e2a6d1 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_mst_types_test.c
@@ -3122,6 +3122,27 @@ static void dm_mst_test_conv_frl_bw_bottleneck(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, dsc_bw_in_kbps, 6000U);
 }
 
+/**
+ * dm_mst_test_conv_frl_bw_stale_output - leftover output values are not reported
+ * @test: KUnit test context
+ *
+ * The caller reuses the same output variables for every stream on the link, so
+ * the values from an FRL sink must not leak into the next, non-FRL one.
+ */
+static void dm_mst_test_conv_frl_bw_stale_output(struct kunit *test)
+{
+	struct amdgpu_dm_connector *aconnector;
+	uint32_t bw_in_kbps = 9000;
+	uint32_t dsc_bw_in_kbps = 6000;
+
+	aconnector = dm_mst_test_alloc_frl_connector(test, true, DOWN_STREAM_DETAILED_HDMI,
+						     3, 0, 2);
+
+	KUNIT_EXPECT_FALSE(test, get_conv_frl_bw(aconnector, &bw_in_kbps, &dsc_bw_in_kbps));
+	KUNIT_EXPECT_EQ(test, bw_in_kbps, 0U);
+	KUNIT_EXPECT_EQ(test, dsc_bw_in_kbps, 0U);
+}
+
 /* Tests for log_dsc_params */
 
 /**
@@ -4210,6 +4231,7 @@ static struct kunit_case dm_mst_types_test_cases[] = {
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_not_hdmi_port),
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_sink_without_frl),
 	KUNIT_CASE(dm_mst_test_conv_frl_bw_bottleneck),
+	KUNIT_CASE(dm_mst_test_conv_frl_bw_stale_output),
 	/* log_dsc_params tests */
 	KUNIT_CASE(dm_mst_test_log_dsc_params),
 	/* find_crtc_index_in_state_by_stream tests */
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
index 0a8bebed0c665..58b9308c73a3a 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_plane_test.c
@@ -10,6 +10,7 @@
 #include <drm/drm_blend.h>
 #include "link_enc_cfg.h"
 #include "amdgpu_dm_plane.h"
+#include "amdgpu_dm_colorop.h"
 #include "amdgpu_dm_kunit_test_helpers.h"
 #include "amdgpu_rlc.h"
 #include "gc/gc_11_0_0_offset.h"
@@ -3246,6 +3247,43 @@ static void dm_test_plane_init_creates_color_pipeline(struct kunit *test)
 	KUNIT_EXPECT_NOT_NULL(test, plane->color_pipeline_property);
 }
 
+static struct drm_colorop *dm_test_colorop_alloc_fail(void)
+{
+	return NULL;
+}
+
+/* The first allocation fails, so none of the init hooks are reached. */
+static const struct amdgpu_dm_colorop_kunit_ops dm_test_colorop_alloc_fail_ops = {
+	.colorop_kzalloc_obj = dm_test_colorop_alloc_fail,
+};
+
+/**
+ * dm_test_plane_init_color_pipeline_fail() - Verify cleanup on pipeline failure.
+ * @test: KUnit test context.
+ *
+ * Verify if a plane whose color pipeline cannot be created is removed from the
+ * device again, because the caller frees it.
+ */
+static void dm_test_plane_init_color_pipeline_fail(struct kunit *test)
+{
+	struct amdgpu_device *adev;
+	struct drm_plane *plane;
+	int ret;
+
+	plane = dm_test_alloc_init_plane(test, &adev);
+	adev->dm.dc->ctx->dce_version = DCN_VERSION_3_0;
+
+	amdgpu_dm_colorop_kunit_set_ops(&dm_test_colorop_alloc_fail_ops);
+	ret = amdgpu_dm_plane_init(&adev->dm, plane, 1, NULL);
+	amdgpu_dm_colorop_kunit_set_ops(NULL);
+
+	KUNIT_EXPECT_EQ(test, ret, -ENOMEM);
+	/* If this fails, DRM still owns the plane and frees it on teardown. */
+	KUNIT_ASSERT_TRUE(test, list_empty(&adev->ddev.mode_config.plane_list));
+
+	kfree(plane);
+}
+
 static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_is_video_format() */
 	KUNIT_CASE(dm_test_plane_is_video_format_known_video),
@@ -3351,6 +3389,7 @@ static struct kunit_case amdgpu_dm_plane_test_cases[] = {
 	/* amdgpu_dm_plane_init() */
 	KUNIT_CASE(dm_test_plane_init_creates_optional_properties),
 	KUNIT_CASE(dm_test_plane_init_creates_color_pipeline),
+	KUNIT_CASE(dm_test_plane_init_color_pipeline_fail),
 	{}
 };
 
-- 
2.43.0

