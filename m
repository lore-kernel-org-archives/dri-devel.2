Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D12606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kov/MtYt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZBNKhmOT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9ACE310EC6E;
	Wed, 30 Dec 2026 18:34:27 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6093510E8D3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:14 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQCJH3620663
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 255KtL4rjjOu3TiJpKKdL6ldW7VQ5QaL6w9yE0Ahjf8=; b=kov/MtYtl1HW9rB9
 lX8k6TjgSEspjUOSwg/QSa8vf/pJXkr7IMrvCL1XvUbvHNy8fXiUl0IXg68GoirS
 d3EnZxDSya1RacSj+Gv/o7LytfBJSduAqImREGIYnf2C2FsQ7X8f9IyLWSOhK1KQ
 En1z20g/Gd4/FCVUWfhwLaXnR5vPpmeMjeCHl+tq0r7Y3cEqMQJUxvCNt7JH4JnG
 fNkNC/muWktoD+zr8GpDuv+eu1LEtAlS1LUx574EANsO7asAfWbpZgDKzeAsjJN5
 /nejMLEruDawbXhoO+E4r15Pr+PbqmnUSoaQ/XVPLYvNzY7rjXchyJTgqOWpVwm+
 MYKHTw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5hqej-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:13 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f716ab12f6so89761815ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655652; x=1799260452;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=255KtL4rjjOu3TiJpKKdL6ldW7VQ5QaL6w9yE0Ahjf8=;
 b=ZBNKhmOTvXCz8lWPXU7AmsQ73J/f3ELX2Kr5RKXh3dQ2wkRk5KU4GezeH1JmIZ+7NS
 Joni3kUhaJkBH+AFxcD3S8BbmCfzLPclwr7vK/5I5SViAmItoQKgCFlsCmsqWzqkkydj
 IfwS1Gx4m1tRcreuj7m9eYnJIvNkEkKC0sR1SdEjeAi8yXYQmNGpoiY2+iqzuGPoegUj
 WNETMdo168QfItLCDw1t8ShTfHbqnW4hQhWUk7Y7JR++IxWfbaj6p84MsUDltfCN4XlC
 NfCQnZpJGp/VtJ5SQyZFh7J1yCueWAX8Ww8iFEH67HJBCix7EbPo/Vz7zLavZabm4xVF
 AJAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655652; x=1799260452;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=255KtL4rjjOu3TiJpKKdL6ldW7VQ5QaL6w9yE0Ahjf8=;
 b=tmbBHde9EvJT7x0huezTeZDFO5tELm1tloes0RvujhUVf9OqUQgcnKwShJ/x+VcWmU
 vfuqyNt2kSttEW5Mz0bsKsfwQcSmpM80hunN9gCdQCud8eM3amZu30KDCQHhXprRyn0g
 HPGEuoPXQW+6tJAJ2klu3lRZdAhWmBJEzhh6/qQkJUb978pxs84urC6prdU+fouLmutu
 EuSbzMHYulMw7R/dsDpY4bBuGcffSSqPs7nqLplqhJpc+IPm0KXnXEVp8XL8wbE87RhG
 0RAC6h8AQm9meSXSTJZGfSUB/FT+PjiSRKO4+iX7vBaUpojUUjniQLWGkFMagwvYvs20
 wDMg==
X-Forwarded-Encrypted: i=1;
 AL+hErG+vgDB+74mb3FccjBUpwWwjfORsz1WNDI/I40kuFGC/QNhKqkKENoxNhz6usJPx0a9wLftTUfE5MU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHaegnyjmk5xloBfncJC8b7LjfmM+Ld7pR9uSoRUfaWX/xP5552
 qCXTwRSD+l/1b17A8jK9LQaX8t+A+IhCbAZ8N0VcdTE6SNKuUtJNpL1tsEfcE5VWdyYTFlbsS6H
 rTXX1hDZkb8weK/gFTMMvDnKKKZ0flBSVN8zESHiRAogOz8D26+bNoyacMiINTDyVxUHsUNY=
X-Gm-Gg: AZFdTZe1gkxKlw439v1M9+6/DYT1gRxVqspUHus+c8AMAi+qxoOw2lvhTopu2aR7fiT
 F9rkDt+C1QX/7XvFQweFpJKOKiTtnzDQxnG+fkhubY/9C6d7wvFzAooWl+E1EpyVwd4GBuO635N
 bmu1RgNouYv48l7lwCvVn6EHgyhAQtYuAfuWh6Ca499/iNv/6YM/7IL5aRkw5Qs6JCl2V7lun87
 7WeYkSsi74hyEzV/eWwducgBRX30qSKOwUoUtUTCUmS8FHsfzLH7N7AeJ1rQ8+SLBw+bpqbBxtr
 DNhGtiOc690zIolGWyNMXKOBC4fS6b5IoSqLZuyGa/SrhDEu+yL0k/Z60L3Wepon5/JqF1e99ck
 CNdAEX8AwBqdH0zHZQzo3Otq3XGVDU+Srg7EllGqO7cgjJh3g/BrD5H/lHM1ckV7VV9LnrkTxGe
 fcCxDL6TyyZqneDFhlzDwW
X-Received: by 2002:a17:903:19e5:b0:2ed:f9c:3e5b with SMTP id
 d9443c01a7336-2f772160291mr242358395ad.52.1798655651887; 
 Wed, 30 Dec 2026 10:34:11 -0800 (PST)
X-Received: by 2002:a17:903:19e5:b0:2ed:f9c:3e5b with SMTP id
 d9443c01a7336-2f772160291mr242358125ad.52.1798655651327; 
 Wed, 30 Dec 2026 10:34:11 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:10 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:41 +0530
Subject: [PATCH v3 05/15] drm/msm/dp: program the DSC PPS and data transfer
 offset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-5-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=12515;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=kEDN5skQLZ5JIB1ZKRaukoMBr+U7buDag3qAeKM5fM8=;
 b=ausbFBVHQtLezSnui3EV/av8xpLdbwyuzd2lNJyP4jWWUPeEKb0yWN3r1fu555uTR5hdbLsP2
 2Y0en//y/AqDPj97lY2rBRDtE8ewg0N6bBzLg1dGeAdgHLa4JHIZCxx
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: EEK7pYnz2ztAVobnA86P41qKXJE2G70R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX7ECUu8vSdnXm
 1aGEMmok16xQLlmCoPbV1C3eRt0581BBvAhaVAxjV7DWmA95YBygk5fKPzSkVuBol5xdPukbAv4
 8cNBN4LsZZrOffcC9TwV3WOLj8LzEq8=
X-Proofpoint-ORIG-GUID: EEK7pYnz2ztAVobnA86P41qKXJE2G70R
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b354ea5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cxY36Nzgm-JYmhkCoAcA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX7hnyKxUUKpN3
 pOVIsyoKhTfbd/cytUzBY9F4S4ksa2LvJnTrg9KabCy8SZ8zdqe8s0b5mkBZgFVHbfx1qanQ2SU
 jEYYiKZxcpInvs4i20z2XIFImMTjpxgXU4kA3fD+ohVKzF6owb7GNxqZmroZcevKJBhrv2USnta
 IC402piwK+eJWg/QKi75YKAtwNc9NWbolAGIDX6Wuz+ro5TzOfWM0FecgLpd+NwRgGrGEYxrzwn
 DYH5dSg3EAdFbWMSvh4NrFNVGQQpmZDTwvkr5Sv37MrOVmqPTPCeZ7XmTQCb7K18V5dzZ9AYUyF
 8AZsYgcb1UMJ2SzlDTONKW79Zw4KtnRGiwZ7rLbxDr7hvi1V/8f+JklyhsElR/AZot1iTW6R6kI
 GPWII1d8DXJMnbfgXu9KYN7gIAiYjKVtjQ86cc/EFEiORz7+8FyrIZPHHt9lmhIBUT3zHobodnh
 P6twE8nKzZ76jsTaVeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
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

DSC requires the DP controller to send a picture parameter set and pace
the compressed stream with the DSC data transfer offset.

Add helpers to pack and program the DSC PPS, configure the DSC DTO and
compression control registers from the checked display mode, and clear
the DTO/compression state when DSC is disabled. Route the DSC register
accesses through the selected stream register bank so the same helper can
be used for SST and MST streams.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c  |   2 +-
 drivers/gpu/drm/msm/dp/dp_panel.c | 136 +++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h |   2 +-
 drivers/gpu/drm/msm/dp/dp_reg.h   |  23 +++++++
 drivers/gpu/drm/msm/dp/dp_utils.c |  28 +++++---
 drivers/gpu/drm/msm/dp/dp_utils.h |   1 +
 6 files changed, 176 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index b673c7b84f15..8a5fc035dec6 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -2964,7 +2964,7 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	msm_dp_ctrl_config_msa(ctrl, panel,
 		ctrl->link->link_params.rate);
 
-	msm_dp_panel_clear_dsc_dto(panel);
+	msm_dp_panel_config_dsc(panel, false, ctrl->mst_mode);
 
 	if (!ctrl->mst_mode)
 		msm_dp_ctrl_setup_tr_unit(ctrl, panel);
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index bb6730ea2583..2e67eed3fc2b 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -8,15 +8,25 @@
 #include "dp_utils.h"
 
 #include <drm/drm_connector.h>
+#include <drm/display/drm_dsc_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_of.h>
 #include <drm/drm_print.h>
 
 #include <linux/io.h>
 #include <linux/types.h>
-#include <asm/byteorder.h>
+#include <linux/unaligned.h>
 
 #define DP_INTF_CONFIG_DATABUS_WIDEN     BIT(4)
+#define DP_COMPRESSION_EOL_BYTE_ALIGNMENT	3
+#define DP_PPS_REGISTER_BYTES			4
+#define DP_DSC_PPS_PAYLOAD_BYTES		88
+#define DP_DSC_PPS_PAYLOAD_REGS			(DP_DSC_PPS_PAYLOAD_BYTES / \
+						 DP_PPS_REGISTER_BYTES)
+#define DP_DSC_PPS_PARITY_BYTES			(((DP_DSC_PPS_PAYLOAD_REGS + \
+						   DP_PPS_REGISTER_BYTES - 1) / \
+						  DP_PPS_REGISTER_BYTES) * \
+						 DP_PPS_REGISTER_BYTES)
 
 struct msm_dp_panel_private {
 	struct device *dev;
@@ -37,8 +47,14 @@ u32 msm_dp_stream_reg(enum msm_dp_stream_id id, u32 reg)
 
 	if (id == DP_STREAM_0)
 		return reg;
+	if (is_s1 && reg >= REG_DP_COMPRESSION_MODE_CTRL &&
+	    reg < DP_PPS_PPS_0_3 + DP_DSC_PPS_PAYLOAD_BYTES)
+		return reg + REG_DP1_COMPRESSION_MODE_CTRL -
+			REG_DP_COMPRESSION_MODE_CTRL;
 
 	switch (reg) {
+	case MMSS_DP_FLUSH:
+		return is_s1 ? MMSS_DP1_FLUSH : reg;
 	case REG_DP_STATE_CTRL:
 		return is_s1 ? REG_DP_STATE_CTRL : REG_DP_MSTLINK_STATE_CTRL;
 	case REG_DP_CONFIGURATION_CTRL:
@@ -554,12 +570,126 @@ void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable)
 	msm_dp_panel_tpg_enable(msm_dp_panel, &panel->msm_dp_panel.msm_dp_mode.drm_mode);
 }
 
-void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel)
+static void msm_dp_panel_write_dsc_pps(struct msm_dp_panel_private *panel,
+				       const struct msm_dp_display_mode *mode)
+{
+	struct drm_dsc_picture_parameter_set pps;
+	struct dp_sdp_header header;
+	u8 header_parity[DP_PPS_REGISTER_BYTES];
+	u8 parity[DP_DSC_PPS_PARITY_BYTES] = {};
+	unsigned int i;
+
+	drm_dsc_pps_payload_pack(&pps, &mode->dsc);
+	/* RGB uses PPS bytes 0..87; native 4:2:0/4:2:2 is not supported here. */
+	drm_dsc_dp_pps_header_init(&header);
+	for (i = 0; i < ARRAY_SIZE(header_parity); i++)
+		header_parity[i] = msm_dp_utils_calculate_parity(((u8 *)&header)[i]);
+	msm_dp_write_link(panel, DP_PPS_HB_0_3, get_unaligned_le32(&header));
+	msm_dp_write_link(panel, DP_PPS_PB_0_3, get_unaligned_le32(header_parity));
+	for (i = 0; i < DP_DSC_PPS_PAYLOAD_REGS; i++) {
+		u32 word = get_unaligned_le32((u8 *)&pps + i * DP_PPS_REGISTER_BYTES);
+
+		parity[i] = msm_dp_utils_calculate_parity32(word);
+		msm_dp_write_link(panel, DP_PPS_PPS_0_3 + i * DP_PPS_REGISTER_BYTES,
+				  word);
+	}
+	for (i = 0; i < ARRAY_SIZE(parity) / DP_PPS_REGISTER_BYTES; i++)
+		msm_dp_write_link(panel,
+				  DP_PPS_PB_4_7 + i * DP_PPS_REGISTER_BYTES,
+				  get_unaligned_le32(parity +
+						     i * DP_PPS_REGISTER_BYTES));
+}
+
+static bool msm_dp_panel_build_dsc_config(const struct msm_dp_display_mode *mode, bool mst,
+					  u32 *dto, u32 *compression)
+{
+	static const u8 mst_be_in_lane[] = { 8, 1, 1, 1, 2, 2, 2, 4, 4, 4, 8, 8 };
+	u32 eol_bytes, slice_count;
+	u8 be_in_lane;
+
+	switch (mode->dsc.slice_count) {
+	case 1:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_1;
+		break;
+	case 2:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_2;
+		break;
+	case 4:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_4;
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		return false;
+	}
+
+	eol_bytes = roundup(mode->dsc_bytes_per_line,
+			    DP_COMPRESSION_EOL_BYTE_ALIGNMENT) -
+		    mode->dsc_bytes_per_line;
+	if (WARN_ON_ONCE(!FIELD_FIT(DP_DSC_DTO_NUMERATOR, mode->dsc_dto_n) ||
+			 !FIELD_FIT(DP_DSC_DTO_DENOMINATOR, mode->dsc_dto_d) ||
+			 !FIELD_FIT(DP_COMPRESSION_BYTE_COUNT,
+				    mode->dsc.slice_chunk_size) ||
+			 !FIELD_FIT(DP_COMPRESSION_EOL_BYTES, eol_bytes)))
+		return false;
+
+	/* MST byte-enable rotates over a 12-byte VC payload group. */
+	be_in_lane = mst ? mst_be_in_lane[mode->dsc_bytes_per_line % 12] :
+		DP_COMPRESSION_BE_IN_LANE_SST;
+
+	*dto = DP_DSC_DTO_EN | DP_DSC_DTO_EN_WO_READY_FOR_VIDEO |
+		FIELD_PREP(DP_DSC_DTO_NUMERATOR, mode->dsc_dto_n) |
+		FIELD_PREP(DP_DSC_DTO_DENOMINATOR, mode->dsc_dto_d);
+	*compression = DP_COMPRESSION_EN |
+		FIELD_PREP(DP_COMPRESSION_SLICES_PER_LINE, slice_count) |
+		FIELD_PREP(DP_COMPRESSION_BYTE_COUNT,
+			   mode->dsc.slice_chunk_size) |
+		FIELD_PREP(DP_COMPRESSION_EOL_BYTES, eol_bytes) |
+		FIELD_PREP(DP_COMPRESSION_BE_IN_LANE, be_in_lane);
+
+	return true;
+}
+
+static void msm_dp_panel_disable_dsc(struct msm_dp_panel_private *panel)
+{
+	u32 flush = msm_dp_read_link(panel, MMSS_DP_FLUSH);
+
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0);
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, 0);
+	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, 0);
+	msm_dp_write_link(panel, MMSS_DP_FLUSH, flush & ~DP_FLUSH_PPS);
+}
+
+void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool enable, bool mst)
 {
 	struct msm_dp_panel_private *panel =
 		container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
+	const struct msm_dp_display_mode *mode = &msm_dp_panel->msm_dp_mode;
+	u32 compression, dto, flush;
+
+	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
+		return;
+
+	if (!enable) {
+		msm_dp_panel_disable_dsc(panel);
+		return;
+	}
+
+	if (WARN_ON_ONCE(!mode->dsc_enabled || !mode->dsc_pclk_per_line ||
+			 !mode->dsc.slice_count || !mode->dsc_dto_n ||
+			 !mode->dsc_dto_d) ||
+	    !msm_dp_panel_build_dsc_config(mode, mst, &dto, &compression))
+		return;
+
+	flush = msm_dp_read_link(panel, MMSS_DP_FLUSH);
+	msm_dp_panel_write_dsc_pps(panel, mode);
+
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, mode->dsc_pclk_per_line - 1);
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, dto);
+	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, compression);
 
-	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0x0);
+	/* Repeat PPS each frame so a reconnected sink can recover. */
+	msm_dp_write_link(panel, MMSS_DP_FLUSH,
+			  (flush & ~DP_FLUSH_LAST_PPS) | DP_FLUSH_PPS);
 }
 
 static void msm_dp_panel_send_vsc_sdp(struct msm_dp_panel_private *panel, struct dp_sdp *vsc_sdp)
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index f26e989ced3a..b397fc26af80 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -84,7 +84,7 @@ void msm_dp_panel_handle_sink_request(struct msm_dp_panel *msm_dp_panel,
 				      const struct drm_edid *drm_edid);
 void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable);
 
-void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
+void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool enable, bool mst);
 
 void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, struct dp_sdp *vsc_sdp);
 void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index a82261c7a19b..2e3403bb0d5d 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -242,6 +242,20 @@
 #define MMSS_DP_PSR_CRC_B			(0x00000158)
 
 #define REG_DP_COMPRESSION_MODE_CTRL		(0x00000180)
+#define DP_COMPRESSION_EN			BIT(0)
+#define DP_COMPRESSION_EOL_BYTES			GENMASK(4, 3)
+#define DP_COMPRESSION_SLICES_PER_LINE		GENMASK(6, 5)
+#define DP_COMPRESSION_SLICES_PER_LINE_1		0
+#define DP_COMPRESSION_SLICES_PER_LINE_2		1
+#define DP_COMPRESSION_SLICES_PER_LINE_4		3
+#define DP_COMPRESSION_BE_IN_LANE			GENMASK(13, 10)
+#define DP_COMPRESSION_BE_IN_LANE_SST		10
+#define DP_COMPRESSION_BYTE_COUNT			GENMASK(31, 16)
+#define DP_PPS_HB_0_3				(0x00000184)
+#define DP_PPS_PB_0_3				(0x00000188)
+#define DP_PPS_PB_4_7				(0x0000018c)
+#define DP_PPS_PPS_0_3				(0x000001a8)
+#define REG_DP1_COMPRESSION_MODE_CTRL		(0x00000560)
 
 #define MMSS_DP_AUDIO_CFG			(0x00000200)
 #define MMSS_DP_AUDIO_STATUS			(0x00000204)
@@ -320,6 +334,10 @@
 #define MMSS_DP_VSCEXT_7			(0x000002EC)
 #define MMSS_DP_VSCEXT_8			(0x000002F0)
 #define MMSS_DP_VSCEXT_9			(0x000002F4)
+#define MMSS_DP_FLUSH				(0x000002f8)
+#define MMSS_DP1_FLUSH				(0x000002fc)
+#define DP_FLUSH_PPS				BIT(0)
+#define DP_FLUSH_LAST_PPS				BIT(2)
 
 /* Stream 1 (DP1) registers, relative to link_base. */
 #define REG_DP1_CONFIGURATION_CTRL		(0x00000400)
@@ -377,6 +395,11 @@
 
 #define MMSS_DP_TPG_MAIN_CONTROL		(0x00000060)
 #define MMSS_DP_DSC_DTO				(0x0000007C)
+#define DP_DSC_DTO_EN				BIT(0)
+#define DP_DSC_DTO_EN_WO_READY_FOR_VIDEO		BIT(3)
+#define DP_DSC_DTO_NUMERATOR			GENMASK(14, 8)
+#define DP_DSC_DTO_DENOMINATOR			GENMASK(22, 16)
+#define MMSS_DP_DSC_DTO_COUNT			(0x00000084)
 #define DP_TPG_CHECKERED_RECT_PATTERN		(0x00000100)
 
 #define MMSS_DP_TPG_VIDEO_CONFIG		(0x00000064)
diff --git a/drivers/gpu/drm/msm/dp/dp_utils.c b/drivers/gpu/drm/msm/dp/dp_utils.c
index 4a5ebb0c33b8..e1ceb02d4edf 100644
--- a/drivers/gpu/drm/msm/dp/dp_utils.c
+++ b/drivers/gpu/drm/msm/dp/dp_utils.c
@@ -51,27 +51,33 @@ u8 msm_dp_utils_get_g1_value(u8 data)
 	return ret_data;
 }
 
-u8 msm_dp_utils_calculate_parity(u32 data)
+static u8 msm_dp_utils_calculate_parity_nibbles(u32 data, u8 nibbles)
 {
 	u8 x0 = 0;
 	u8 x1 = 0;
 	u8 ci = 0;
-	u8 iData = 0;
-	u8 i = 0;
-	u8 parity_byte;
-	u8 num_byte = (data & 0xFF00) > 0 ? 8 : 2;
-
-	for (i = 0; i < num_byte; i++) {
-		iData = (data >> i * 4) & 0xF;
+	u8 data_nibble;
+	u8 i;
 
-		ci = iData ^ x1;
+	for (i = 0; i < nibbles; i++) {
+		data_nibble = (data >> i * 4) & 0xf;
+		ci = data_nibble ^ x1;
 		x1 = x0 ^ msm_dp_utils_get_g1_value(ci);
 		x0 = msm_dp_utils_get_g0_value(ci);
 	}
 
-	parity_byte = x1 | (x0 << 4);
+	return x1 | (x0 << 4);
+}
 
-	return parity_byte;
+u8 msm_dp_utils_calculate_parity(u32 data)
+{
+	return msm_dp_utils_calculate_parity_nibbles(data, (data & 0xff00) ? 8 : 2);
+}
+
+u8 msm_dp_utils_calculate_parity32(u32 data)
+{
+	/* PPS payload words always contain four bytes, including zero bytes. */
+	return msm_dp_utils_calculate_parity_nibbles(data, 8);
 }
 
 void msm_dp_utils_pack_sdp_header(struct dp_sdp_header *sdp_header, u32 header_buff[2])
diff --git a/drivers/gpu/drm/msm/dp/dp_utils.h b/drivers/gpu/drm/msm/dp/dp_utils.h
index 2e4f98a863c4..0ae71a5fd45a 100644
--- a/drivers/gpu/drm/msm/dp/dp_utils.h
+++ b/drivers/gpu/drm/msm/dp/dp_utils.h
@@ -31,6 +31,7 @@
 u8 msm_dp_utils_get_g0_value(u8 data);
 u8 msm_dp_utils_get_g1_value(u8 data);
 u8 msm_dp_utils_calculate_parity(u32 data);
+u8 msm_dp_utils_calculate_parity32(u32 data);
 void msm_dp_utils_pack_sdp_header(struct dp_sdp_header *sdp_header, u32 header_buff[2]);
 
 #endif /* _DP_UTILS_H_ */

-- 
2.34.1

