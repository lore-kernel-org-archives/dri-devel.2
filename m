Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F8E606A339
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pHYDB9Nk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aFC9pqJI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDD6D10E864;
	Sun, 20 Dec 2026 13:39:03 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BE1B10E181
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:47 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9plft2182531
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=; b=pHYDB9Nk5nZuHf5F
 rNFseYvqkGLV7Y/puTb1RqQqrQDrDmMrCe4Si0fm45yodVhYCzcn8funQOV2x+PL
 GWdCcQZnJYseS9E2TNWKXQH9Eb7069qa3jLkfNUt5D53w/PazVcgylXfHSYItSR1
 D8jeiKEf5xAzybXuNo2cqpwHpMnoeMv+xfmLVMdxlJ+lEqCiudUG98TnzBSiDVTm
 IgIhVSWu2U7L9HDUATGoxcZFtLwn+K8OTl2yxoWBex3caO+6z8qe6dh7fE6SWkbz
 OlBDIX47VrlpHwqwLdKRlT8Hb6UC0Az6hVXlzvXSYM2l4Nsosli3VeoA82AmpbVY
 FRde3Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79tycu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:46 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so5116248a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773926; x=1798378726;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=;
 b=aFC9pqJIhGueSyGJL7b/SWMB9VtxHofn0FB8NEoUtjx7AnVJdRLcAkaAGqve3hF0t6
 r8KFXB7nVVdMUHRCCwnE+xBsqdn6ecjUFvFpECB4mOxtPsslaFvO01sap3R3oMWBU95g
 OP7k3Td3VgkvB8rauyhvdc2bR9AfS+Jg+OC09WH2X8/tdc2DqtMlKOgqOkRafPRUgXrP
 b64Ti93Bz86QkwuqKxk72UL4sIi6j5rcedWCJAx33ijQu2DOzPkKUaNz+HRA9RMfAEGs
 0DyQmupEaNk+GyPNg79Z1Wb0529dBasAr4Pn+cHLDpsVJQwEsPAwmfKwCRyuvo8fQnw5
 M9sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773926; x=1798378726;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8CPruLMtnJ0yOGmiMJPV8barTY3tyavBTDqKN9GG6Hk=;
 b=ahrRHzrzjLutg/bnkmYWwNpvaVZ3pkuGR+YXpRsaNuiyitMndsESo7GWBGHrIuVTsV
 fvM/y521+Zo67ZQKzDe15LdhOl3p6kGJRTjqPbgCnWixTSyghELhhRD94zdXNCv4uO7r
 3zPPURNtTmM+MMkMv140ZtPI0IrMGcWZP3THp0XEx0Q83FmKtSJLhB9ZSur2ANUuP6w+
 MqdLN/SqH5A5QhpueMv3bvrg4isPN4pQmMf9FTnv8apTUEePFjajTRqYAMGAZvI509x/
 u4rrJzlkqoKmx8Bc5NHApYkOxeOE9YkNxkUOZcbJzL9p3QjnTDFfTFSeZcAvJQsJD98e
 hYjw==
X-Forwarded-Encrypted: i=1;
 AL+hErHHUl5sfbid/8IE8n+EMjsFoAYhNlkufN336j0GlsMlKXcXyO1+PNZVgYUD8KEBbVplI81fsR1FoHU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEGB6AVlm/VvD5xTSPapEOOwONyrgTwq9p2dzRHeBHOO18yD4Qy
 xo70bnpnyRIEMhzuL3sa63qOPM9mz+y/XCZGQHZFSNCiw8wnNbB1cxqdBKrzbtHz8rbUTzIIdy+
 dKV3YiXgCwCHKKGVicJYbiMHBVsqJsRo6xN/Dnb22Z7eb79n4DOP1MnVcWMRSXV2Y2CdnX4txIF
 u35hk=
X-Gm-Gg: AZFdTZflOe+7nZulRwMjufrZjBDrU9wQXiNTAu+BP+I11V62246OFyqNXL1l77NLvLJ
 I0lG71+E7FJbZ7wz0D8m4p93sOv/vc2zqSjneQhhURH/xido3OoTL0IJZQDHJp17vUPhRoqePWv
 Scn8LWtYN/pZmDgkcLbsRnyxRHpkweaWnINIUd4csTd27JXs4PRO9wnIx+bfKuIVtpl5gO9ATtf
 QY2PY9xjpg7NbYoc+Aww6Egh2+RRd2EnsLwFYtVaZYk8UnSB8brklfP6B8fRtYV1GYkSky+LqQR
 DNs2pLKxG0QGmsm5cEBylV/Vsd9bHUi2f8bFx3vqfmtmcFcP6kOFCEOP/gqLiV56O3eeYIkWt3x
 40zPAiW/Vw6uLdXD6emnRR55Idiv8FfpPEVhz44yexZeUxuVJ+qEFFyHzzgQEqpEieEMqsFHLX1
 cSLaY0ITKUIzVF3TVKmrwA
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3b9b6925baamr3388585a91.49.1797773925902; 
 Sun, 20 Dec 2026 05:38:45 -0800 (PST)
X-Received: by 2002:a17:90b:2704:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3b9b6925baamr3388557a91.49.1797773925326; 
 Sun, 20 Dec 2026 05:38:45 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:45 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:15 +0530
Subject: [PATCH v2 04/15] drm/msm/dp: calculate DSC candidates within
 source and sink limits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-4-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=12869;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=XImeW5cAegmz6zUNyW1hQz5nXGn1Uyp6QZWtknhc6xw=;
 b=mbRg9xclTyVnwTe6TwZQv9uNryqVH57ufAqJV5QxNQbo5uDzY8QpH853U3zFnd4XYtvszsre/
 Vv2a+bpx6pKCrDURc2smoUetFfn5gt93LVp9/YhX+rW4ZTZbpMm9DGG
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7NjKTeIUL1x4
 a9XbMSIrqJkc+zazVXd5F5xRktfu7+gJ3wUKtKP+DKqmuWSWPx1Aql5Im6stEYGfH37Vfjwgt+g
 2FfVqjg8C/7z0Sb6AWI0VaZbXeIrJLw=
X-Proofpoint-GUID: QxWrcBkdsyWNH85mFXjKMIn9Bf0xXcYw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX6BqXrO5KozrK
 7BO2SuQzSo6HoaMI1SjpPK7fyeRJgnQBscpj2wARfwSFlTSICM/hry+q0MNZW+iQ9ESAyqxpb8l
 AD3MWUXNx3WkUna0Z6iT26eynsJPKv/Ghv2h6ixMRZH0I3a4FqFXL3whtGH2R8Mi3Q8donyYgJ2
 ymtDS2UeEiz0iTZLEhOl6kvapyecp8rtaYQcZxQITckUY3QyJg3gmr5CC5ou0OAadcbqmKTR0fy
 CoA4S1Kj7E5zkMYhEkHpk030bYMPKbUMvsKZGXX6rr4U4XqCQ+lLvg9Lcz0EAublWgCRhyL/aNb
 mU7CH9jhaKkRm7Wc4FzN6BzxM5Qy6Fv3OzQNiNM3NIujcPhHY6Z/TqqIaHcfU2q7+i076IJp+6R
 8e7uY8khJneAKHEcs1KLj5hI4PwhtwYuTqgNnR6R7csqNsj7D5N7Qm1NU++yNCVTmvd2aopkL+N
 v+OjiXoiFOX2V9mpq1A==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b27da66 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=1GUEMtpwfFK-qUypj5gA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: QxWrcBkdsyWNH85mFXjKMIn9Bf0xXcYw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040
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
 drivers/gpu/drm/msm/dp/dp_dsc.c   | 240 ++++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_dsc.h   |  31 +++++
 drivers/gpu/drm/msm/dp/dp_panel.c |   1 +
 drivers/gpu/drm/msm/dp/dp_panel.h |  11 ++
 6 files changed, 285 insertions(+)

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
index 000000000000..c6355c95e842
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.c
@@ -0,0 +1,240 @@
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
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes)
+{
+	/* Each slice ends with lane padding and one EOC symbol per lane. */
+	return (roundup(dsc->slice_chunk_size, lanes) + lanes) * dsc->slice_count;
+}
+
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes)
+{
+	if (mode->dsc_enabled)
+		return DIV_ROUND_UP(msm_dp_dsc_line_bytes(&mode->dsc, lanes) * 8 * 16,
+				    mode->drm_mode.hdisplay);
+
+	return (mode->bpp << 4) / (mode->out_fmt_is_yuv_420 ? 2 : 1);
+}
+
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes)
+{
+	u64 required, available;
+
+	if (!rate || !is_lane_count_valid(lanes) || mode->drm_mode.hdisplay <= 0)
+		return false;
+
+	required = (u64)mode->drm_mode.clock *
+		   msm_dp_dsc_line_bytes(&mode->dsc, lanes) * 8 * MSM_DP_FEC_PAYLOAD_DEN;
+	available = (u64)rate * lanes * 8 * mode->drm_mode.hdisplay * MSM_DP_FEC_PAYLOAD_NUM;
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
+		if (slice_width > max_width || slice_clock > throughput)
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
+	/* Prefer the DSC 1.2 recommendation, then an even divisor of the frame. */
+	if (!(height % 108))
+		return 108;
+	for (slice_height = min_t(u16, height, 16) & ~1; slice_height >= 2;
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
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp)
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
+	dsc->dsc_version_minor = min_t(u8, (rev & DP_DSC_MINOR_MASK) >> DP_DSC_MINOR_SHIFT, 2);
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
+	if (!msm_dp_dsc_fits_link(mode, panel->link_info.rate, panel->link_info.num_lanes))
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
+		       struct msm_dp_display_mode *mode)
+{
+	return msm_dp_dsc_prepare_bpp(panel, caps, mode, 15);
+}
diff --git a/drivers/gpu/drm/msm/dp/dp_dsc.h b/drivers/gpu/drm/msm/dp/dp_dsc.h
new file mode 100644
index 000000000000..6e5defb4ab3f
--- /dev/null
+++ b/drivers/gpu/drm/msm/dp/dp_dsc.h
@@ -0,0 +1,31 @@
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
+};
+
+u32 msm_dp_dsc_line_bytes(const struct drm_dsc_config *dsc, unsigned int lanes);
+u32 msm_dp_mode_bpp_x16(const struct msm_dp_display_mode *mode, unsigned int lanes);
+bool msm_dp_dsc_fits_link(const struct msm_dp_display_mode *mode,
+			  unsigned int rate, unsigned int lanes);
+int msm_dp_dsc_prepare(const struct msm_dp_panel *panel,
+		       const struct msm_dp_dsc_caps *caps,
+		       struct msm_dp_display_mode *mode);
+int msm_dp_dsc_prepare_bpp(const struct msm_dp_panel *panel,
+			   const struct msm_dp_dsc_caps *caps,
+			   struct msm_dp_display_mode *mode, unsigned int max_bpp);
+
+#endif /* _DP_DSC_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index bc8f12f8fb09..883521229e76 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -321,6 +321,7 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 	if (drm_dp_enhanced_frame_cap(dpcd))
 		link_info->capabilities |= DP_LINK_CAP_ENHANCED_FRAMING;
 
+	msm_dp_panel->link_info = *link_info;
 	msm_dp_panel_read_psr_cap(panel);
 
 	return rc;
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

