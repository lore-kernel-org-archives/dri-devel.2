Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB1E606A684
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X3h1DaeM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eWKm3BIo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8806C10E984;
	Wed, 30 Dec 2026 18:34:11 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E92610E925
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:33:55 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIQAgX3851994
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=; b=X3h1DaeMiB1Iy5k6
 kMqrdlbQ8HM1PfWUlxgXsJg73bYpYjjQTXHMDLiL5fxfMEs3IqNQLFq7npZp3iLy
 1aqBkQjZD+V0TDKNsrKDS0bfst9ZvqJwZQMnI7Xhjt3crDsIZY9aPTQAwSmY3bMq
 YVZjx4Ujdfn4XNCziS7lCIX5SdZZ4wVgSHSDVFtCVMTfcNP0BcE0xWkYSrm6kPfG
 4fdK4SSw3ENL175UtZfBNNAnx1zs9BYY7IpudxlfBWsZrb07sMGQXDZMdUUgpiDW
 dBT3p4VMrFgd6M97nEtmmlW38BnWgevxbs3W5hWLpdstAwLru+yjbmDFobY+6WpO
 4OK3Dg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m38n3f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:33:54 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e410e4b8adso5896282b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655633; x=1799260433;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
 b=eWKm3BIofBXIZ0PP9PJ1JrEz/t1aoXrwoJPI5ynBPQRJpDkuBczyhNuBsmb3/DG7NT
 RJC1LIrSX2FsloWHq9A0LMv4XklJCHbo9fTiCcWYzETZLEEIx4tlWJIf+L8lcuPPXeIv
 n3dHzZlhWLgN8lVnJZKjRckkV6/48hKZJrd4FTcaLojPNA/V1LCWh7EEtZOCXCJromFP
 NKpGDz2YKyVA0KEXxVZUmrvcqOmU390n2aan2DYTobilWMMIMaNnWc9GFDxnd7qb4y28
 GXxDDVskXv7/x51OOVAxsgOoMYTIg4m5qn/xP/gJ/d0692HWucyATkT97jnFIiby8iIu
 5Oow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655633; x=1799260433;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lrMVSOKl7v/qotbD4jCSb3bafWLY13NPDYsmukSfIwI=;
 b=yggZNntau/ACw+6jU+JYH3u8Ihljzd/RGBNxH14iQjcQhLmwUxaeZbn++IlggwMS5E
 cxMP+NzpfpoXtCOoq1RgDgcaGpgMYUWulxsP2toJv0s4V+o8PYLJjVUTmngwoA2chazF
 id1PalTbDJc0So0ls38Sgu0XdNm1cE2RfBmH/nhATqYKNsjTdbm6stRCep4aMJp+WKyz
 dAbZezFulwOv3VLRQe09DRd1t1ZNGjP6d/rnX5v27phc+h2BzMJvAx2Jfbymy3VBPIGs
 yO92+nJRD8lnIhdSvqHc0wKwkqo5QlH3WCCeNjADkqUky5PCrKoKZKybgTawEFfIiUsB
 nP9w==
X-Forwarded-Encrypted: i=1;
 AL+hErFY/5Kr9khgX5MoJtRfT1CEh75WGI1m/RAHlgtwV/EvX55RYJIQ20orxsGcf3g7vCO0DV1i48COTSo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGueZwM33RlUDWfa1R/56j3A5SS3wDDVdZbWEL2WhfJ+I/jiw/+
 OY60vW8FnruwWq6YxufyFo9HNu13/zFgPB2EeWrPlPdQA8/4Kko//P9wcbXQJan+IHzMCoxlT5q
 KMKIa25m0LtiryPYuPVVCxxJ7SY1Z3hLRR9EilufeZhKL/O43FNolGQ8H6vix0NmY+i86t0A=
X-Gm-Gg: AZFdTZc+kJHYtMYseEnnmJjLMELLyoqMaYRcidU2HKBNZJS7+EJT8yQhusCNE2mthk1
 bX1L9jxrS26eSPy1w7b5n3nslf3qjZSJIzqJ00BEiw6FZQgsxqteyqITjiV1PvUfgtKz7oSUDcy
 98c6rJJugu/F11rR2bBFWn+ytJuzOX+wdDMnVRFG/miFuGNWjKhipyEJEwH8b6beOEA13jmuTAE
 t90fO1CgcdlKoPXNTAYe7CMTpkHQ89tlYB/sKUaCv3KGID/64978fkNJ9dX1j55rLWAWVcOo5GV
 ApHUCK+efcVKLnIXGgPzza+X422RRg0BTCw15Rz69iISXev/dXbopuqhYDQyKw1tro6VzvC28G+
 4DyMirLIL2acZa/ZlcJzTcbdKONewyoAuYuExSBjkNdkJXgekrIaUarT55OWXgS0NdUs87SmJZ3
 HjYBsq7uo7Pyqk03djUULa
X-Received: by 2002:a17:903:98d:b0:2f4:9ac7:e723 with SMTP id
 d9443c01a7336-2f772370cafmr215325535ad.42.1798655633372; 
 Wed, 30 Dec 2026 10:33:53 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f4:9ac7:e723 with SMTP id
 d9443c01a7336-2f772370cafmr215325345ad.42.1798655632755; 
 Wed, 30 Dec 2026 10:33:52 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.33.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:33:52 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:37 +0530
Subject: [PATCH v3 01/15] drm/msm/dp: add configure mainlink_levels base on
 lane number
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-1-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=6234;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=S2kaII1HyXPOfdnU/9NdqjeCuBKkEDOVod9TjIC5Sfo=;
 b=ChYwksaIWXhn4Q7cskVLvRFUOaezv+/8KTnndK4UYOcsNteDbn8Yjb3NImtmnlA53MCsEdACp
 d75y5RGhmFRC0YQRzsTX2wR770OCkRNrQ6b6AQULMeU5jREFa2Pq6Uj
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b354e92 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=JBrycBiVwjGoFAbohf4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX74s+Ju8C//JX
 56jnMYjCUoncWrUzkHDvlLgvUgemvc9ZN28lB4LeGV8pujnHh9QL96jZdCXB7uqAhiyKByQor4D
 Ay/IQ3wda2d0sa17Vd8QH7e7xcNrY+4=
X-Proofpoint-ORIG-GUID: -1JM0WmpiAXYxRmtfcdDr1ysvSp9u2eF
X-Proofpoint-GUID: -1JM0WmpiAXYxRmtfcdDr1ysvSp9u2eF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX6iBgkdHFDzir
 Bxbb3huE4bf/xNavsuZeYg8G18K4XU5hSxzimGFWeUJm0A1/wPjRN0Gk0kbUGTpjcVW/qzBksqq
 RrpPu/64oBDVRpDJ61F26WhFF9vrN2YPeEjKYdI2V9UThYuZDLIT9nH+ITtoJJuyi45VdKwpYJT
 glTgFUpyScWCGw5db9tJTLS9rzctLVNuPsK2vyIjDkiiTMTk6lnqt/J6vbFanO7O0SMmvNHVjuf
 8NLVUxFo7ya4kHPIWqjDoePxtouytOHdoIL4TpI2zXYbsjpRSc6EW36e3dLTEZD1JBIlGK9ar4+
 pqIv8MpyyIRRFJa3ZGYjzr+fUDanlomZwEt2v8hQgj58HnA5xTsIEbZJn8/YhJw+aXFdO6DWhGr
 uEMikrSOAtsAN9iSXALqiyv8pAdAOy/Nq9rGi3MFn+6j4KF0/D9nZ+xbcwU+N7i2w7xSI7IHwzx
 uzezEMpXxE2/Aam8ptQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300071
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

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

Mainlink_levels determined when two actions to take place by hardware,
a new BS sequence due to start of video and a static HW MVID is sent
to panel. This patch add function to configure mainlink level properly
base on lane number.

msm_dp_ctrl_configure_mainlink_levels() duplicates the lane-count to
safe-to-exit-level mapping already written to the same
REG_DP_MAINLINK_LEVELS register by msm_dp_audio_safe_to_exit_level()
in dp_audio.c, using a different (hardcoded) mask. The two run from
unsynchronized paths - link training/maintenance under
dp->plugged_lock versus ALSA PCM prepare - so they can race and
clobber each other's write to the register. Drop the dp_audio.c
writer and its now-unused lane_count field; msm_dp_ctrl_setup_main_link()
is the only place that needs to program this field, and it already
runs under the link's own serialization.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   | 34 ----------------------------------
 drivers/gpu/drm/msm/dp/dp_audio.h   |  2 --
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 25 +++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.c |  4 +---
 drivers/gpu/drm/msm/dp/dp_reg.h     |  4 ++++
 5 files changed, 30 insertions(+), 39 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 4828b4399aaa..dee1510df802 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -201,39 +201,6 @@ static void msm_dp_audio_setup_acr(struct msm_dp_audio_private *audio)
 	msm_dp_write_link(audio, MMSS_DP_AUDIO_ACR_CTRL, acr_ctrl);
 }
 
-static void msm_dp_audio_safe_to_exit_level(struct msm_dp_audio_private *audio)
-{
-	u32 safe_to_exit_level, mainlink_levels;
-
-	switch (audio->msm_dp_audio.lane_count) {
-	case 1:
-		safe_to_exit_level = 14;
-		break;
-	case 2:
-		safe_to_exit_level = 8;
-		break;
-	case 4:
-		safe_to_exit_level = 5;
-		break;
-	default:
-		safe_to_exit_level = 14;
-		drm_dbg_dp(audio->drm_dev,
-				"setting the default safe_to_exit_level = %u\n",
-				safe_to_exit_level);
-		break;
-	}
-
-	mainlink_levels = msm_dp_read_link(audio, REG_DP_MAINLINK_LEVELS);
-	mainlink_levels &= 0xFE0;
-	mainlink_levels |= safe_to_exit_level;
-
-	drm_dbg_dp(audio->drm_dev,
-		   "mainlink_level = 0x%x, safe_to_exit_level = 0x%x\n",
-		   mainlink_levels, safe_to_exit_level);
-
-	msm_dp_write_link(audio, REG_DP_MAINLINK_LEVELS, mainlink_levels);
-}
-
 static void msm_dp_audio_enable(struct msm_dp_audio_private *audio, bool enable)
 {
 	u32 audio_ctrl;
@@ -297,7 +264,6 @@ int msm_dp_audio_prepare(struct drm_bridge *bridge,
 
 	msm_dp_audio_setup_sdp(audio);
 	msm_dp_audio_setup_acr(audio);
-	msm_dp_audio_safe_to_exit_level(audio);
 	msm_dp_audio_enable(audio, true);
 	msm_dp_display_signal_audio_start(msm_dp_display);
 	msm_dp_display->audio_enabled = true;
diff --git a/drivers/gpu/drm/msm/dp/dp_audio.h b/drivers/gpu/drm/msm/dp/dp_audio.h
index ce2342856adb..846c332857d8 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.h
+++ b/drivers/gpu/drm/msm/dp/dp_audio.h
@@ -14,11 +14,9 @@ struct drm_bridge;
 
 /**
  * struct msm_dp_audio
- * @lane_count: number of lanes configured in current session
  * @bw_code: link rate's bandwidth code for current session
  */
 struct msm_dp_audio {
-	u32 lane_count;
 	u32 bw_code;
 };
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index c19146163e39..b673c7b84f15 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -498,6 +498,30 @@ static void msm_dp_ctrl_mainlink_enable(struct msm_dp_ctrl_private *ctrl)
 	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
 }
 
+static void msm_dp_ctrl_configure_mainlink_levels(struct msm_dp_ctrl_private *ctrl)
+{
+	u32 value, safe_to_exit_level;
+
+	switch (ctrl->link->link_params.num_lanes) {
+	case 4:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES;
+		break;
+	case 2:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES;
+		break;
+	case 1:
+		safe_to_exit_level = DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE;
+		break;
+	default:
+		return;
+	}
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_LEVELS);
+	value &= ~DP_MAINLINK_SAFE_TO_EXIT_LEVEL;
+	value |= FIELD_PREP(DP_MAINLINK_SAFE_TO_EXIT_LEVEL, safe_to_exit_level);
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_LEVELS, value);
+}
+
 static void msm_dp_ctrl_mainlink_disable(struct msm_dp_ctrl_private *ctrl)
 {
 	u32 mainlink_ctrl;
@@ -1927,6 +1951,7 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 {
 	int ret = 0;
 
+	msm_dp_ctrl_configure_mainlink_levels(ctrl);
 	msm_dp_ctrl_mainlink_enable(ctrl);
 
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 012b819d909b..95b00d416733 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -819,10 +819,8 @@ static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
 
 	rate = dp->link->link_params.rate;
 
-	if (dp->audio_supported) {
+	if (dp->audio_supported)
 		dp->audio->bw_code = drm_dp_link_rate_to_bw_code(rate);
-		dp->audio->lane_count = dp->link->link_params.num_lanes;
-	}
 
 	/* signal the connect event late to synchronize video and display */
 	msm_dp_display_handle_plugged_change(msm_dp_display, true);
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 36cfd94ac162..a82261c7a19b 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -203,6 +203,10 @@
 #define DP_MAINLINK_READY_LINK_TRAINING_SHIFT	(0x00000003)
 
 #define REG_DP_MAINLINK_LEVELS			(0x00000044)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL		GENMASK(4, 0)
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_1_LANE	14
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2_LANES	8
+#define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_4_LANES	5
 #define DP_MAINLINK_SAFE_TO_EXIT_LEVEL_2	(0x00000002)
 
 

-- 
2.34.1

