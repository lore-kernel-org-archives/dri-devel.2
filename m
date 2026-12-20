Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F5C606A683
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7reppZD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CDK7seuT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C352B10E884;
	Sun, 20 Dec 2026 13:39:09 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 304D610E864
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:53 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BK9wQQP999862
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 +JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=; b=c7reppZDKRcrxxnJ
 Zk2PcU71pctXieOBYcT76+IrHhQKJGRfxLTER8zLWaEDpULaN9E9WYVqSRS3/DR7
 hGKGIaWiXGp4GShuqlGqQ3CMN0wv/KUP7rE3PcR0Az29D2Za7qM5qUINrDlfp3dR
 ROVLU6hDaYKKoE0r8OGk4pRSLKJDHaFdGE039qDyU5cIsQ5hqw+OojFjODITnUMQ
 hSc43gL5gfP+NNgFVJd/hsbCI1cVrvSpGD1M0GsAA/lA3rXJBparyCxT+yJ9Rjhv
 MsdB15UkRhI74ssnJQBIR/z4wYjq7JUt5ww+KQAaCnDq65WQEYaRcm6Gy4Qr4aEz
 HtClqA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uk57p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:38:52 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b9bbb6dd03so986683a91.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 05:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797773931; x=1798378731;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
 b=CDK7seuTaAKIf4ThE7p/aB8n6Izi/KwLnU5FDFa0O5ASWVf6MG5LqZQoKD9z6u3hgA
 mrRpQgH/T+vUXZsh12GEKQloIeVvXzhp8q//EHt+EiRc+I/jDgKI6/E/7jI7qKTKutmL
 fhF+uWvLreOXGj8kuOMAM946pJLuiXrNzackZcDa4pPXV4kpocoy3/TGTbw8dk3WF2f3
 vCWTmYhXrKOJ1JX8QAYmf9E+Cs2dgzmECAcs47UR+L5viuPW/mzofi+BVLkT75PQxidX
 wHvJr97Lg3dcYUIjbWY/xOOVF+lnWkbuVCB4zQeE+o9A3f7WHA8kP+ME/syJQHzZthOZ
 7Pew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797773931; x=1798378731;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
 b=VszvPOSsIAZuuN9zbei41b5kXg3SPXLxQ4R7/P5gLUKwbp2NhAOJaAOs2mUOrSZVSs
 zVgECNotLbdxAbsVoWN4Sx5xb/ldxf7HBjOMo9maBAH6we2vJ5kJ7K8DOzs7XgGe8aBU
 VVWYN1k1zpx62TQ6o4yVHIuMd/ZGOjHug6BEgEjT7ewAFXGW4gA+Hs13muCwYIdVpVBA
 2aW4dV4Qrbh6edEXvEbDgUKndohJQ0xUPRjX71fu6W7b31xw/2o+5cnTvE9pyiQiOTUr
 dsmMC+IEkFF8tEUQzyL7y0eF5sJtLeKQaYJp92UlvYyaifa3xphVAAvEsu86oc09xQWX
 WTSA==
X-Forwarded-Encrypted: i=1;
 AL+hErFMay+gbbJv1a+fvun539f95AjIHBe0eIg/w5yCcr6hjMPaqI6PbstYvCSti3S5r1h4xQfu4krpiNI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFzvLkMnGLQL95Qmod0lbBjFX5Guvryde48wxidE3tDYqD7D2za
 ko+g/2PN/JI8ua/gb3wLDoj+B90hhupYOhAU5liJ892SWuH//n72IlGQq6ahmsv2JcTpousQ2nq
 b3oeVfXglv1LMIMy1GNCq4TIeH7RDmAsCubQBUYt9kbSbq37wAKm2ny7HXnEdl29siYJRznJG1j
 q4VMA=
X-Gm-Gg: AZFdTZezoriYT+ChFthM4dO9K2Bh6cSckJtOnpLUTw/B7L2HS7YiGIr8d25vXklgkwQ
 plXsoY8cdvZgLXOIF/0J7t+05Yy/W5dPjjewVRgCF/EHYDLXZ7FH+FEuYjAFNa29Zaw7XJGevTd
 7MwQoEDQFAmGRUuEiMC16kKnVOLSh09Hc+j8a6X8pElVStg21AAIh2Q4AVu5IM5hOJVGeG0MOZT
 CjVezBREGyNYqy3mvMDzpbc/ffcEXbJ/VnpZLSefTDbLR47lyMe5sJj8MM/SnL8pzaMUJo4Iv2m
 DVcdgiUNYaqYxSipDdAXBxUEqzloOwi1/He+Cxi5HFghrLRBivfbuTSi1MFXBzc5JmvtlBNUr9h
 VXgCFERIRnGpI3JE/lu7QiYotafeRE8Vp74P/Y3wiLNq5oVF3bNaELBvf5AvQaqX5rlMiaAONOV
 wkUqSfzesWehHyIAgHa0DY
X-Received: by 2002:a17:90b:5805:b0:3b4:1cd1:c1c5 with SMTP id
 98e67ed59e1d1-3b9b4058d63mr2758431a91.29.1797773930861; 
 Sun, 20 Dec 2026 05:38:50 -0800 (PST)
X-Received: by 2002:a17:90b:5805:b0:3b4:1cd1:c1c5 with SMTP id
 98e67ed59e1d1-3b9b4058d63mr2758413a91.29.1797773930304; 
 Sun, 20 Dec 2026 05:38:50 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 05:38:49 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:16 +0530
Subject: [PATCH v2 05/15] drm/msm/dp: program the DSC PPS and data transfer
 offset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-5-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=11916;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=6ifKUssOk4488rKnKuS/mU8Z6Pu/RCVzRtMQmWoi0wA=;
 b=dfr2GRLI0uEfbcvmznLvlRYVhj7FWRfmFz8YY0J/HoZW9ttrqFVIYhRcrnRyYAAoIG4MAdD23
 WEdqnbesiw7B5zQzio+xkwCNWs7iWCIeMjntgedymVpvps0lpGIKY8u
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX2st7WImI3m4D
 LFdIE5QPqxZFKSZejf8O+keMO4sAEVi9LzM66ttEddefclSbeASaKpEalRTp3YabKHRHTP+Gxzv
 DfFO4oZB9EIV4iUMAgy4LAB5woqPe2n5jV4IkFJO3TWeuJ779qpO/pr93nz/e4v0wp3wcv0V7pf
 S3LYP/iPAABhp5F1lYoF/wLudNmNij4YigQdmBvkq2mWDX485q2uI7RWBQYf9vIhbBu78yLmPqQ
 /s2MN+YoSQYzzLE2J4rkdRLjwmWsPkfUXdFa4+tXHTDqH/3g1QrHAuXxOaAZcMM9tmmemXpI7si
 nivozzLuXB4EV3zZG7JMqi9KWrtBTEMyvJvWS5b4+VVX2Es1fjYk4LweooQjVRqRjxbbhye5uA6
 44ryiDR1fD9J4r4ms7A/ebrHGGe1SZaM5z+/O5Xa1opzTVH20pwy+9CTHlZSiIu4J3TPCppBVmc
 A6sUveqq24BIctoLtXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+7PWOSqa32j3
 AN8/ZVMU7FPtJhOedFmIuuo+me6OxbHtWq9IisbqzCNOoVymkl4ELEU/1ZXSzdCoup+B7qw8ToO
 CyRsApwVOt3Ji7F2kcXnzvhqK7r/dmA=
X-Proofpoint-ORIG-GUID: TA0rccrKEy3yxPIJEbBjw-koeNDy4iAv
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27da6c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hFOM_8lWpOLbg10dqvwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: TA0rccrKEy3yxPIJEbBjw-koeNDy4iAv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040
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

DSC requires the DP controller to send a picture parameter set and pace
the compressed stream with the DSC data transfer offset.

Add helpers to pack and program the DSC PPS, configure the DSC DTO and
compression control registers from the checked display mode, and clear
the DTO/compression state when DSC is disabled. Route the DSC register
accesses through the selected stream register bank so the same helper can
be used for SST and MST streams.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 135 +++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h |   2 +-
 drivers/gpu/drm/msm/dp/dp_reg.h   |  23 +++++++
 drivers/gpu/drm/msm/dp/dp_utils.c |  28 ++++----
 drivers/gpu/drm/msm/dp/dp_utils.h |   1 +
 5 files changed, 174 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 883521229e76..56ceb09077f9 100644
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
@@ -552,12 +568,125 @@ void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable)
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
+	if (!enable) {
+		msm_dp_panel_disable_dsc(panel);
+		return;
+	}
+	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
+		return;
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

