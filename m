Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6824C606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mB839XeJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e+f21Gds
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCB8B10EC36;
	Wed, 30 Dec 2026 18:34:26 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A1DDE10E925
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:08 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQ3v82759917
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=; b=mB839XeJ0hP/5GZP
 OtSOTbbm6RZGnu45z1vyPrJqCpYXioYOOzEFLfsPQqjQLDattCmN2x/p2qIc8465
 8IzJrE5D5bkZjz8Z+jZR+LmmmmLWmgvRCINmlan88INsVtW0LmKlXNLPe8iXUVa0
 PSu+PzXyMvojZ/fZ7lXAgszK71Z0F+c/AodjPXCkH3VBcbi8skPSpnT75Ict12Rf
 x7q5XO/82yRzG6Fg61jVOr3Z8KR6Geuf6oP9F7Bim9suPqpXpzEhelVkbz6DCv+g
 HktoYeTPbNC38qIbrMgpeLA25pH39tshkMExErdDK5MfrFye4EBOAGe1WQDvZ5rW
 8966AA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8bq1f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f7720c6979so16168985ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655647; x=1799260447;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=;
 b=e+f21GdsIHOKMUnFg00/gl9d53GSTN4thTtA5ERmrCKd+eAid2dWVqiKyMGicR7aOd
 E1jPbNMIzj6lnClgQ5zNpkpDgpt0h1Hfa6GYR2aDvslI4h3fQAMKkWx5ZLSBTvBuzzwj
 zSGnfanXzTQ/u5oeJIuKFEoLtgz70/+0/+9QKuM0EDcQB0sGQwCHTQWbMmWtIGkbUPm3
 TxVXH4U2N6r/RalNV4aAlyNoZku2WjHXT56f6YYQ6uJkWeuce9O4y4iEprwwy32FQbIN
 GvDzvwH/A+QqAlFvU9QZFZdZHyuiqUJiLNtfMAsqwOiQ/V2uSjY7+/mHgaHjm4rxOhQg
 w88w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655647; x=1799260447;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tmri+b3zORUzD/jUQRlBcVfQ4DiS0qNwRXiHl8le7dU=;
 b=LPuW9PHlodzcqbUtfC87kZ/nrT5MVpEGwHLLuzTpA0AGyuhwq5It0YldXojJkw80MP
 +J24VRpkWdC9XsfZIfMjvNttAQwLk7h0tCWYx+t3yYiTQjpgrArBKnplmI0pZhdnubLG
 Ju9cKgobDBg8HSWySQstmIDMvKlA3KlwmjEXUINb5q4IjBywo/zJhkQKTQ1LKi/dMhVI
 YA66iaZP5u9WAtCU6SGBT4gjLwPgpMFxauEMVzkcJS1HluFMsMqu2lD0c1cb6EP7/3K+
 SEtneJFgmNCpLfQpvZ/k6GWufKTkzFPjbRMCpobigJ5SJ6u3XniTcBe+e51KbQDggR+5
 JJZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHlT9MBLErbwu0FBcYh9lCfVKjlfA0XjQZpcunS1TDS912tlYQC3+upOTmRbaVP1fgmTUjaAf52VXA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEEBndBv63csZDDMpkjTkr+tpENJffli8JLpyP/2skTLvObFL9+
 xmYsW9I5txLv0hyLOLimHO0fj6aJzs56dCXdwIiqW2jYzYRCg2OCKn7AonBJXrF87ZFBl6hEvm8
 WvWBbbpiUFfNToFxyvQUJ0kdsQLkkSAkQLRGYvGRUzlh5hOOskTPnvdCdl2pTWN3xR08YoN0=
X-Gm-Gg: AZFdTZeDK+fHBnal5YxVGQ9Qn2HkrVJXSQCyg9VYNvuBuDdvw33nzaRF3O5rcUeMax2
 RxClUKd0E9anpjROH3l2yqXnlnPPr1wNhCy4zAcKisQacZp3l0RWIFqeV0MXmCSoYjfLEUKFV3F
 QotFCls0nrKubfGA2pStQOhw8d30harYGxdBcy6qyAVzusHP1HcmCQDp3vy1Pgw3cgWWHkCXIC7
 gnri5i8IibBgnAa7EufwQ6+WNkTIwBG2sdrQ17wqfsrZUhIWiNSv0wXugWn5/e4J1IwCwHoWass
 tdmfSJDQ9og+T7iYLAxsNVJTEmnddT3rZacgJQkPY49vfjayyLicrtNTjwvqejjL6I/xrhEpQZ+
 FRCMb1vn5m/vUAxxnK4uO9CRyaF7gV+Y7zPgMuo+OiOZTn7q3aumVg4mc7PE29+ePInKxHFkfLh
 oomu6jAdzylsVnOXzwuGij
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id
 d9443c01a7336-2f77210e1afmr232608835ad.20.1798655647219; 
 Wed, 30 Dec 2026 10:34:07 -0800 (PST)
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id
 d9443c01a7336-2f77210e1afmr232608555ad.20.1798655646672; 
 Wed, 30 Dec 2026 10:34:06 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:06 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:40 +0530
Subject: [PATCH v3 04/15] drm/msm/dp: calculate DSC candidates within
 source and sink limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-4-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=14331;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=teVDw6wO+LB5+OKo+L0zRK8m6/veGZ1KBIRtzX602lA=;
 b=UyS8TtDCncjL2q2WGTpOYs7X0og14GwlcCA06LSDGOaF6HjPtdYxeVNIFB28Vkd++lSgGIG/2
 rdjjQs57RxlBIF8AWhzXQS1ncYqL2ux97Q8GcD1VqKPxPLO6kR+h1Xn
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX9uSRVVZt0Bjq
 hualsOLEv3XiBImEnCBdKjhvJAah2sHahao8iDEZtnrAbp9AZ7mjaBZO+jTtB0slJXHy8vKpaEf
 /00eFSTCZyzFQRB/0xxURGqojGWNGMB2YRlX2jOR4a+39dcmXurG6s3RnGj2nfy1q2ENCRrWD9H
 XigPHerOgc5KIy/53t5K04OJyvFs8LnAsRgG68TsSEBqskpwH5dvS90GrZ58SPg0ma8wq6nU4+u
 /sRVyIdUvDfyjnk/VGbvKSJhD7IIj+vWhy/GuKAOoL3K6WZeMi3URBy3y2Th5nrkP8Tl6EAOiI/
 2M5r+JZM47ks5t+GAg/Z+NRsK2WdkhRKSePMM+fIwkT0AOSLjTXX7J9GjKKuXBLU5O9EbUrEnAH
 wxYO/AWYJ9jt/cPJjbTDVBHan1pCxeB+ionr5IOYunqo58oPGE3T2dp+vlA1eb++5him7SfnS6D
 M0NaQTHhUJFH1ylAfmQ==
X-Proofpoint-ORIG-GUID: _NmrGMyMvax-9IS2g9qBBlncAo9gVgFt
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b354ea0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=L-5fNAHhw_fhWf_X4VQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: _NmrGMyMvax-9IS2g9qBBlncAo9gVgFt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX4yeZa4iBLSTE
 ZqlZ+DRIh94hF7DCDjCRRI1NC+WnDdlwAAUUR8rL2CFoZs5fanBdO/F+FeMQ6tGib7BFJoBBWA1
 2lufZG6mt1Q8aP/06YAZiG1lgGRc0sk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071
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

When FEC is enabled, its overhead has to be considered while checking
whether a DSC mode fits the available DP link bandwidth.

Add DP DSC helpers that build an RGB DSC configuration from the cached
sink DSC DPCD block and source encoder limits. Validate the sink input
depth, slice width, slice throughput, supported slice count and available
link bandwidth before marking the mode as DSC-enabled.

Store the selected DSC configuration and transport accounting in the
caller-owned display mode so later patches can reuse the same values for
MST payload calculation, TU programming and hardware setup.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig       |   1 +
 drivers/gpu/drm/msm/Makefile      |   1 +
 drivers/gpu/drm/msm/dp/dp_dsc.c   | 268 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_dsc.h   |  35 +++++
 drivers/gpu/drm/msm/dp/dp_panel.c |   3 +
 drivers/gpu/drm/msm/dp/dp_panel.h |  11 ++
 6 files changed, 319 insertions(+)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index ed1c4775d1e9..65b49aeca6e4 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -122,6 +122,7 @@ config DRM_MSM_DP
 	select RATIONAL
 	select DRM_DISPLAY_DP_AUX_BUS
 	select DRM_DISPLAY_DP_HELPER
+	select DRM_DISPLAY_DSC_HELPER
 	default y
 	help
 	  Compile in support for DP driver in MSM DRM driver. DP external
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index b394a7ccebd4..cc14c5a47fb9 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -146,6 +146,7 @@ msm-display-$(CONFIG_DRM_MSM_DP)+= dp/dp_aux.o \
 	dp/dp_debug.o \
 	dp/dp_display.o \
 	dp/dp_drm.o \
+	dp/dp_dsc.o \
 	dp/dp_link.o \
 	dp/dp_panel.o \
 	dp/dp_audio.o \
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.c b/drivers/gpu/drm/msm/dp/dp_dsc.c
new file mode 100644
index 000000000000..51c5560ab394
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.c
@@ -0,0 +1,268 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved. */
+
+#include <linux/gcd.h>
+#include <drm/display/drm_dsc_helper.h>
+
+#include "dp_dsc.h"
+
+#define MSM_DP_DSC_TGT_BPP	8
+
+/*
+ * Below this, groups_total in drm_dsc_compute_rc_parameters() can drop to
+ * <= 71 with slice_height's new >= 8 floor, truncating the u16
+ * slice_bpg_offset, and slice_bits can underflow against num_extra_mux_bits.
+ */
+#define MSM_DP_DSC_MIN_SLICE_WIDTH	32
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes,
+			  bool is_mst)
+{
+	if (is_mst)
+		/* MST MTP slots align each slice to 4 bytes with 4 bytes of EOC. */
+		return (roundup(dsc->slice_chunk_size, 4) + 4) * dsc->slice_count;
+
+	/* Each slice ends with lane padding and one EOC symbol per lane. */
+	return (roundup(dsc->slice_chunk_size, lanes) + lanes) * dsc->slice_count;
+}
+
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes,
+			bool is_mst)
+{
+	if (mode->dsc_enabled)
+		return DIV_ROUND_UP(msm_dp_dsc_line_bytes(&mode->dsc, lanes, is_mst) * 8 * 16,
+				    mode->drm_mode.hdisplay);
+
+	return (mode->bpp << 4) / (mode->out_fmt_is_yuv_420 ? 2 : 1);
+}
+
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes, bool is_mst)
+{
+	u64 required, available;
+	u32 fec_num = is_mst ? MSM_DP_MST_FEC_PAYLOAD_NUM : MSM_DP_FEC_PAYLOAD_NUM;
+	u32 fec_den = is_mst ? MSM_DP_MST_FEC_PAYLOAD_DEN : MSM_DP_FEC_PAYLOAD_DEN;
+
+	if (!rate || !is_lane_count_valid(lanes) || mode->drm_mode.hdisplay <= 0)
+		return false;
+
+	required = (u64)mode->drm_mode.clock *
+		   msm_dp_dsc_line_bytes(&mode->dsc, lanes, is_mst) * 8 * fec_den;
+	available = (u64)rate * lanes * 8 * mode->drm_mode.hdisplay * fec_num;
+
+	return required <= available;
+}
+
+static bool msm_dp_dsc_bpc_supported(const u8 *dpcd, u8 bpc)
+{
+	u8 bpcs[3];
+	int i, count;
+
+	count = drm_dp_dsc_sink_supported_input_bpcs(dpcd, bpcs);
+	for (i = 0; i < count; i++)
+		if (bpcs[i] == bpc)
+			return true;
+
+	return false;
+}
+
+static bool msm_dp_dsc_source_supported(const struct msm_dp_dsc_caps *caps,
+					const struct msm_dp_panel *panel,
+					const struct msm_dp_display_mode *mode)
+{
+	const struct drm_display_mode *drm_mode = &mode->drm_mode;
+
+	if (!caps->num_encoders || panel->stream_id > DP_STREAM_1 ||
+	    mode->out_fmt_is_yuv_420)
+		return false;
+
+	/* DP wide-bus halves every horizontal timing value. */
+	return !((drm_mode->hdisplay | drm_mode->hsync_start |
+		  drm_mode->hsync_end | drm_mode->htotal) & 1);
+}
+
+static bool msm_dp_dsc_sink_supported(const struct msm_dp_panel *panel, u8 bpc)
+{
+	const u8 *dpcd = panel->dsc_dpcd;
+
+	return drm_dp_sink_supports_dsc(dpcd) &&
+	       drm_dp_sink_supports_fec(panel->fec_capability) &&
+	       drm_dp_dsc_sink_supports_format(dpcd, DP_DSC_RGB) &&
+	       (bpc == 8 || bpc == 10) &&
+	       msm_dp_dsc_bpc_supported(dpcd, bpc);
+}
+
+static int msm_dp_dsc_pick_slices(const u8 *dpcd,
+				  const struct msm_dp_dsc_caps *caps,
+				  struct msm_dp_display_mode *mode)
+{
+	static const u8 counts[] = { 1, 2, 4 };
+	const struct drm_display_mode *drm_mode = &mode->drm_mode;
+	u32 mask = drm_dp_dsc_sink_slice_count_mask(dpcd, false);
+	u32 max_width = drm_dp_dsc_sink_max_slice_width(dpcd);
+	unsigned int count, encoders, slice_width, slice_clock;
+	int throughput, i;
+
+	throughput = drm_dp_dsc_sink_max_slice_throughput(dpcd, drm_mode->clock, true);
+	if (!max_width || throughput <= 0 || !caps->max_input_width)
+		return -EINVAL;
+
+	for (i = 0; i < ARRAY_SIZE(counts); i++) {
+		count = counts[i];
+		if (!(mask & drm_dp_dsc_slice_count_to_mask(count)) ||
+		    drm_mode->hdisplay % count)
+			continue;
+
+		slice_width = drm_mode->hdisplay / count;
+		slice_clock = DIV_ROUND_UP(drm_mode->clock, count);
+		if (slice_width < MSM_DP_DSC_MIN_SLICE_WIDTH ||
+		    slice_width > max_width || slice_clock > throughput)
+			continue;
+
+		/*
+		 * Hardware can feed at most two soft slices per hard encoder.
+		 * A wide mode can also need more encoders to stay within the
+		 * per-encoder input-width limit.
+		 */
+		encoders = max_t(unsigned int, DIV_ROUND_UP(count, 2),
+				 DIV_ROUND_UP(drm_mode->hdisplay,
+					      caps->max_input_width));
+		if (encoders > min_t(unsigned int, caps->num_encoders, 2) ||
+		    count % encoders || drm_mode->hdisplay % encoders)
+			continue;
+
+		mode->dsc.slice_count = count;
+		mode->dsc.slice_width = slice_width;
+		mode->dsc_num_encoders = encoders;
+		return 0;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static u16 msm_dp_dsc_slice_height(u16 height)
+{
+	u16 slice_height;
+
+	if (!height)
+		return 0;
+
+	/* Prefer the DSC 1.2 recommendation, then an even divisor of the frame. */
+	if (!(height % 108))
+		return 108;
+
+	/*
+	 * drm_dsc_setup_rc_params() loads first_line_bpg_offset = 12 from
+	 * the 8bpp RC table below; VESA DSC requires slice_height >= 8 for
+	 * that offset to stay in spec.
+	 */
+	for (slice_height = min_t(u16, height, 16) & ~1; slice_height >= 8;
+	     slice_height -= 2)
+		if (!(height % slice_height))
+			return slice_height;
+
+	return 0;
+}
+
+static void msm_dp_dsc_dto(struct msm_dp_display_mode *mode)
+{
+	u32 bpp = mode->dsc.bits_per_pixel >> 4;
+	u32 divisor = gcd(bpp, 24);
+	u32 source_clocks = mode->drm_mode.hdisplay / 2;
+	u32 produced_acks, missing_acks, tail_clocks, residual_clocks;
+
+	mode->dsc_bytes_per_line = mode->dsc.slice_chunk_size * mode->dsc.slice_count;
+	mode->dsc_pclk_per_line = DIV_ROUND_UP(mode->dsc_bytes_per_line, 6);
+	mode->dsc_dto_n = bpp / divisor;
+	mode->dsc_dto_d = 24 / divisor;
+
+	/*
+	 * Restart the DTO at a complete group boundary. Credit the residual
+	 * source clocks only after simulating the remaining acknowledgements.
+	 */
+	produced_acks = (source_clocks / mode->dsc_dto_d) * mode->dsc_dto_n;
+	if (produced_acks >= mode->dsc_pclk_per_line)
+		return;
+
+	missing_acks = mode->dsc_pclk_per_line - produced_acks;
+	tail_clocks = ((missing_acks - 1) * mode->dsc_dto_d / mode->dsc_dto_n) + 1;
+	residual_clocks = source_clocks % mode->dsc_dto_d;
+	if (tail_clocks > residual_clocks)
+		mode->dsc_extra_pclk = tail_clocks - residual_clocks;
+}
+
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp,
+			   bool is_mst)
+{
+	struct drm_dsc_config *dsc = &mode->dsc;
+	const u8 *dpcd = panel->dsc_dpcd;
+	u8 bpc = mode->bpp / 3;
+	u8 rev = dpcd[DP_DSC_REV - DP_DSC_SUPPORT];
+	int ret;
+
+	mode->dsc_enabled = false;
+	mode->dsc_extra_pclk = 0;
+	memset(dsc, 0, sizeof(*dsc));
+
+	if (!msm_dp_dsc_source_supported(caps, panel, mode))
+		return -EOPNOTSUPP;
+	if (!msm_dp_dsc_sink_supported(panel, bpc))
+		return -EOPNOTSUPP;
+
+	dsc->dsc_version_major = (rev & DP_DSC_MAJOR_MASK) >> DP_DSC_MAJOR_SHIFT;
+	dsc->dsc_version_minor = min3((u8)((rev & DP_DSC_MINOR_MASK) >> DP_DSC_MINOR_SHIFT),
+				      (u8)2, caps->max_dsc_minor);
+	if (dsc->dsc_version_major != 1 || !dsc->dsc_version_minor)
+		return -EOPNOTSUPP;
+
+	dsc->bits_per_component = bpc;
+	dsc->pic_width = mode->drm_mode.hdisplay;
+	dsc->pic_height = mode->drm_mode.vdisplay;
+	dsc->slice_height = msm_dp_dsc_slice_height(dsc->pic_height);
+	dsc->line_buf_depth = min_t(u8, drm_dp_dsc_sink_line_buf_depth(dpcd), bpc + 1);
+	if (!dsc->slice_height || !dsc->line_buf_depth)
+		return -EINVAL;
+
+	ret = msm_dp_dsc_pick_slices(dpcd, caps, mode);
+	if (ret)
+		return ret;
+
+	dsc->block_pred_enable = dpcd[DP_DSC_BLK_PREDICTION_SUPPORT - DP_DSC_SUPPORT] &
+		DP_DSC_BLK_PREDICTION_IS_SUPPORTED;
+	dsc->convert_rgb = true;
+	dsc->rc_model_size = DSC_RC_MODEL_SIZE_CONST;
+
+	if (max_bpp < MSM_DP_DSC_TGT_BPP)
+		return -ENOSPC;
+
+	dsc->bits_per_pixel = MSM_DP_DSC_TGT_BPP << 4;
+	drm_dsc_set_const_params(dsc);
+	drm_dsc_set_rc_buf_thresh(dsc);
+	ret = drm_dsc_setup_rc_params(dsc, dsc->dsc_version_minor >= 2 ?
+				    DRM_DSC_1_2_444 : DRM_DSC_1_1_PRE_SCR);
+	if (ret)
+		return ret;
+
+	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
+	ret = drm_dsc_compute_rc_parameters(dsc);
+	if (ret)
+		return ret;
+
+	if (!msm_dp_dsc_fits_link(mode, panel->link_info.rate, panel->link_info.num_lanes,
+				  is_mst))
+		return -ENOSPC;
+
+	msm_dp_dsc_dto(mode);
+	mode->dsc_enabled = true;
+
+	return 0;
+}
+
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode, bool is_mst)
+{
+	return msm_dp_dsc_prepare_bpp(panel, caps, mode, 15, is_mst);
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.h b/drivers/gpu/drm/msm/dp/dp_dsc.h
new file mode 100644
index 000000000000..6d7b3f64126c
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _DP_DSC_H_
+#define _DP_DSC_H_
+
+#include "dp_panel.h"
+
+/* The TU calculation reserves 2.4% of link symbols for FEC. */
+#define MSM_DP_FEC_PAYLOAD_NUM 976
+#define MSM_DP_FEC_PAYLOAD_DEN 1000
+
+/* DP 1.4a FEC payload fraction for MST payload and rate-governor budgets. */
+#define MSM_DP_MST_FEC_PAYLOAD_NUM 97582
+#define MSM_DP_MST_FEC_PAYLOAD_DEN 100000
+
+struct msm_dp_dsc_caps {
+	u8 num_encoders;
+	u16 max_input_width;
+	u8 max_dsc_minor;
+};
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes,
+			  bool is_mst);
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes,
+			bool is_mst);
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes, bool is_mst);
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode, bool is_mst);
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp,
+			   bool is_mst);
+
+#endif /* _DP_DSC_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index dde2b0a2fe72..bb6730ea2583 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -189,6 +189,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	panel = container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
 	dpcd = msm_dp_panel->dpcd;
+	memset(&msm_dp_panel->link_info, 0, sizeof(msm_dp_panel->link_info));
 	rc = drm_dp_read_dpcd_caps(panel->aux, dpcd);
 	if (rc)
 		return rc;
@@ -378,6 +379,8 @@ int msm_dp_panel_read_link_caps(struct msm_dp_panel *msm_dp_panel,
 		return -EINVAL;
 	}
 
+	msm_dp_panel->link_info = panel->link->link_caps;
+
 	if (drm_dp_is_branch(msm_dp_panel->dpcd)) {
 		count = drm_dp_read_sink_count(panel->aux);
 		if (!count) {
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 38b08a157565..f26e989ced3a 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -7,6 +7,7 @@
 #define _DP_PANEL_H_
 
 #include <drm/drm_modes.h>
+#include <drm/display/drm_dsc.h>
 #include <drm/msm_drm.h>
 
 #include "dp_aux.h"
@@ -20,6 +21,15 @@ struct msm_dp_display_mode {
 	u32 h_active_low;
 	u32 v_active_low;
 	bool out_fmt_is_yuv_420;
+	bool dsc_enabled;
+	struct drm_dsc_config dsc;
+	/* DP transport uses six compressed bytes per wide-bus pixel clock. */
+	u32 dsc_bytes_per_line;
+	u32 dsc_pclk_per_line;
+	u32 dsc_extra_pclk;
+	u8 dsc_dto_n;
+	u8 dsc_dto_d;
+	u8 dsc_num_encoders;
 };
 
 struct msm_dp_panel_psr {
@@ -50,6 +60,7 @@ struct msm_dp_panel {
 	u8 dsc_dpcd[DP_DSC_RECEIVER_CAP_SIZE];
 
 	struct drm_connector *connector;
+	struct msm_dp_link_info link_info;
 	struct msm_dp_display_mode msm_dp_mode;
 	struct msm_dp_panel_psr psr_cap;
 	bool video_test;

-- 
2.34.1

