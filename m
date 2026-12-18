Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4953606C182
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7Ueii4h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8B4C113B0F;
	Fri, 18 Dec 2026 23:13:18 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DDF80113AE0;
 Fri, 18 Dec 2026 23:12:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 61006625C2;
 Fri, 18 Dec 2026 23:12:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635559;
 b=mAh3HmcpSN1rxKN638quPUzBnHle9PwrWgqU9xpgqlikqUnSfjY79hXobqzGDJ8CC0wH
 CD1vwN05UjyP3mreVW74uJbwgtIuNfss5k8WcmhDeeDRN/YwBTikyilgPy6s25oZypqTT
 nhRcX2/JeBIHGi4Poi0M20OmjlZHSP8qbMMO5PI2Jf+MOQuGAD1CmNSfIDmmCLInC64Ao
 vXn3ejpdEN8b6ivm0idInnr7dyzh/WAkQn4uDrVU8jz3jiQJBV9cCxdD7+EKNiqvQa472
 eA+qhUCkEOpOzCw7i0ikghXGTi8PHCjFJJkFgjrMw0yadT8ruPq5mHu6Bwc7F7Gf2VQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635559;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=y3RgV+KSgqXUU725jh6g+wB1Kn6gRaQiF4O6OlB5GJs=;
 b=WWrs1z5qiOdg1M2WNKzwbuHNgYGQHrlkpibhfvo3fXp5+BeEhMIo6iTwiShUBR0gad7B
 uEJ2C5e76I/qJRDYkiShM1esCmieOq7Pq8GeDmOxzZhqJGcZedkE3oQEBJlKgcTB+OAde
 fJJ4prvTvmCv0Yb1FOa6WZ7GC0lrltUi8bYlP00qwcivi+WBGytdJK2ZqJmKTGcCipwn2
 3m6SL4oal4PTcTs+gJUCgrWR42xiBKOfnGPjyOrrDCZ1d/RGj4Gfy0whKsajBJSOkJY5J
 KbX0QHkmq/OOUURJgBaK6j7npeSAy0obFIox+UYxb3cxdtV2XtzQtrsO6dVdeDEk9yw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BD05F1F00AE8;
 Fri, 18 Dec 2026 23:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635559;
 bh=y3RgV+KSgqXUU725jh6g+wB1Kn6gRaQiF4O6OlB5GJs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=B7Ueii4h0dJHorz8r3mgMbgr1fBpqCOQBl3Oap6AqGaubjYl2bRpPFyQEhzx2ZSi1
 hCVEk2TYNLl634JXQf/14UHMrOmY3AJiRd4hO5LWq0pxOkhcPMgWUQqrNRrHn0DIa1
 TlYV0wbMpM48L7vWHEsvrWqMoR8S40TGRAbBfi51q9taBcHFRSCt6T4dDway9Te/FH
 qm59JyrB0rQxcgKKp4KEndnBBhmq+jGI54eL09HgbgeONhxSJn2lFbP/rn0B5Ao2/p
 JGU0blbYpWlF+aycjs6pvmnA/TLjR/CHpgZqgiKG6AZlusuPXrDCRqntzxdtQTylg0
 i+SiUd5TAgHGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id E7DCB555BF;
 Fri, 18 Dec 2026 23:12:22 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:03 +0200
Subject: [PATCH v16 37/70] pmdomain: qcom: cpr3-gfx: apply the MSM8996
 fused closed-loop offsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-37-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8KBM5QdGUoP0s12AYlIkD3AN7DpmTf4Ikz4vxLwwQZs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb23QWkAG5N5N/LLEYt4aDDFJNEoo6Uk7aq4g
 nY0OJDHyLiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9twAKCRCLPIo+Aiko
 1T79CACWfM7JPyPJl+2RuO3D6oxfCa/W3LO1RBOzfQCpQTnZl7mAVK6kJQa/ZvPhCipwLp5zjHa
 4bPDCXBMRDyY2quyN5sTD8F2wuyZ3Bgk4Jx4KXTc/Nn5V7vZj1mnX4p8D/jLIlimUSAH51F5zA6
 6LTewZL8lmssnQGy8mMyuNV+2xvNss+D/5m3lIO/gu0tCfldCA8VKEzdO63pYwihGIU+GJlio1Y
 jO58KEUlM72G0vTek0LKLUAoj0dhr4TJQ+NqL4u/FJEfJUg6o/Yg/tVuVQTq8jaHEjevU8/xemt
 K14MVh+K9Js/bvVXh/oREm1ZCyp25ZrdfrkQsHPNUl3gq3L/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

From fusing revision 4 on, MSM8996 fuses closed-loop voltage offsets
for the SVS and Turbo fuse corners of the GPU rail. The vendor driver
shifts the target quotients of the 133-401.8 MHz corners and the
624 MHz corner by them. This driver ignores them, so on such parts the
closed loop settles where the fuses say it should not.

Read the two fuses, 3- and 4-bit sign-magnitude values in 10 mV steps,
and map them to the corners they adjust. Like the vendor driver, after
shifting the quotients restore their order: forward from the bottom
when an offset is positive, backward from the top otherwise.

Both offsets are fused to zero on the db820c here. Forcing them to
+10 and -10 mV moved the corners by the expected 20 quotients.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 91 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index 765b133b6d65..9fd7d2470e5d 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -68,6 +68,8 @@ struct cpr_thread_desc {
 #define CPR_GFX_LIMITATION_UNSUPPORTED		2
 #define CPR_GFX_LIMITATION_NO_CPR		3
 
+#define CPR_GFX_OFFSET_FUSE_STEP		10000
+
 #define CPR_GFX_AGING_TRIES			5
 
 struct cpr_cl_corner_data {
@@ -83,6 +85,9 @@ struct cpr_cl_corner_data {
  * @volt_adjust:       per rev-group, per corner closed-loop adjustments
  * @rev_group:         fusing revision to @volt_adjust row
  * @floor_range:       per corner maximum floor to ceiling distance in uV
+ * @offset_map:        per corner fused closed-loop offset (1-based), 0 for none
+ * @offset_width:      per fuse corner bit-width of the offset fuse, 0 for none
+ * @offset_min_rev:    lowest fusing revision applying the offsets
  */
 struct cpr_cl_desc {
 	const struct cpr3_loop_desc *loop;
@@ -92,6 +97,9 @@ struct cpr_cl_desc {
 	const int *volt_adjust;
 	const u8 *rev_group;
 	const int *floor_range;
+	const u8 *offset_map;
+	u8 offset_width[CPR_GFX_NUM_FUSE_CORNERS];
+	u8 offset_min_rev;
 };
 
 /**
@@ -167,6 +175,7 @@ struct cpr_drv {
 	struct regmap		*tcsr;
 	u32			fusing_rev;
 	u32			limitation;
+	int			offset_uV[CPR_GFX_NUM_FUSE_CORNERS];
 	u32			last_uV;
 	int			fuse_level_set;
 	unsigned int		vreg_step;
@@ -572,6 +581,47 @@ static void cpr_cl_corner_init(struct cpr_drv *drv, struct cpr_corner *corner,
 	}
 }
 
+/*
+ * Apply the fused closed-loop offsets to the target quotients. A positive
+ * offset may break the increasing order upwards, a negative one downwards.
+ */
+static void cpr_cl_apply_offsets(struct cpr_thread *thread)
+{
+	struct cpr_drv *drv = thread->drv;
+	const struct cpr_cl_desc *cl = drv->desc->cl;
+	struct cpr_corner *corners = thread->corners;
+	bool increasing = false;
+	int i, j, off;
+
+	for (i = 0; i < thread->num_corners && i < cl->num_corners; i++) {
+		if (!cl->offset_map[i])
+			continue;
+
+		off = drv->offset_uV[cl->offset_map[i] - 1];
+		if (off > 0)
+			increasing = true;
+
+		for (j = 0; j < CPR3_RO_COUNT; j++)
+			if (corners[i].quot[j])
+				corners[i].quot[j] +=
+					cpr_quot_adjustment(cl->ro_scale[j], off);
+	}
+
+	for (j = 0; j < CPR3_RO_COUNT; j++) {
+		if (increasing) {
+			for (i = 1; i < thread->num_corners; i++)
+				if (corners[i].quot[j] &&
+				    corners[i].quot[j] < corners[i - 1].quot[j])
+					corners[i].quot[j] = corners[i - 1].quot[j];
+		} else {
+			for (i = thread->num_corners - 2; i >= 0; i--)
+				if (corners[i + 1].quot[j] &&
+				    corners[i].quot[j] > corners[i + 1].quot[j])
+					corners[i].quot[j] = corners[i + 1].quot[j];
+		}
+	}
+}
+
 static void cpr_gfx_corner_aging(struct cpr_thread *thread)
 {
 	struct cpr_drv *drv = thread->drv;
@@ -701,6 +751,9 @@ static int cpr3_corner_init(struct cpr_thread *thread)
 		prev_corner = corner;
 	}
 
+	if (desc->cl && desc->cl->offset_map)
+		cpr_cl_apply_offsets(thread);
+
 	cpr_gfx_corner_aging(thread);
 
 	return 0;
@@ -823,6 +876,10 @@ static const int msm8996_gfx_cl_floor_range[] = {
 	70000, 70000, 75000, 80000, 90000, 95000, 100000,
 };
 
+static const u8 msm8996_gfx_cl_offset_map[] = {
+	2, 2, 2, 2, 0, 0, 4,
+};
+
 static const struct cpr3_loop_thread_desc cpr_gfx_cl_thread = {
 	.sensor_first = 0,
 	.sensor_last = 34,
@@ -852,6 +909,9 @@ static const struct cpr_cl_desc msm8996_gfx_cl_desc = {
 	.volt_adjust = msm8996_gfx_cl_volt_adjust,
 	.rev_group = msm8996_gfx_cl_rev_group,
 	.floor_range = msm8996_gfx_cl_floor_range,
+	.offset_map = msm8996_gfx_cl_offset_map,
+	.offset_width = { 0, 3, 0, 4 },
+	.offset_min_rev = 4,
 };
 
 static const struct cpr_desc msm8996_gfx_cpr_desc = {
@@ -1323,6 +1383,31 @@ static int cpr_gfx_aging_init(struct cpr_drv *drv)
 	return 0;
 }
 
+static int cpr_gfx_read_offsets(struct cpr_drv *drv)
+{
+	const struct cpr_cl_desc *cl = drv->desc->cl;
+	int i, ret;
+
+	for (i = 0; i < CPR_GFX_NUM_FUSE_CORNERS; i++) {
+		char name[] = "cpr_offset_voltageX";
+		u32 val;
+
+		if (!cl->offset_width[i])
+			continue;
+
+		name[sizeof(name) - 2] = '1' + i;
+		ret = nvmem_cell_read_variable_le_u32(drv->dev, name, &val);
+		if (ret)
+			return ret;
+
+		if (drv->fusing_rev >= cl->offset_min_rev)
+			drv->offset_uV[i] = cpr_fused_uV(val, cl->offset_width[i],
+							 CPR_GFX_OFFSET_FUSE_STEP, 0);
+	}
+
+	return 0;
+}
+
 static int cpr_check_soc_version(struct device *dev, u32 min_version)
 {
 	u32 version;
@@ -1417,6 +1502,12 @@ static int cpr_probe(struct platform_device *pdev)
 	if (drv->limitation == CPR_GFX_LIMITATION_UNSUPPORTED)
 		return dev_err_probe(dev, -EPERM, "unsupported part\n");
 
+	if (desc->cl && desc->cl->offset_map) {
+		ret = cpr_gfx_read_offsets(drv);
+		if (ret)
+			return ret;
+	}
+
 	if (drv->limitation != CPR_GFX_LIMITATION_NO_CPR) {
 		ret = cpr_cl_init(pdev, drv);
 		if (ret)

-- 
2.47.3


