Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98ADD606A68D
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AgBtcQRi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMlT4idi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 051C310ECFE;
	Wed, 30 Dec 2026 18:34:48 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 19A9210ECFE
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:37 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIPw32802472
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=; b=AgBtcQRiQ2LIPw6M
 ytr9FF9Pjxdt7sThrzq/UxrejZCvq44SvvBy66N/iiNWjvmLznXnNFceGfzK7a5/
 BlbDPfL9hbr8XASpw8f19DH4YzgU4GOIquqFXdLvnMG5kSPZ9h8nmiSIrzfHiNU3
 eTVNV6gtCblu7TxWEhlaI1IIH5wfjmOZ7BUdF/cI48w5u6qar6j1qI2YeO5MGYoX
 Wg4PMo9AsZNd0yo8fabBa/o2+Q52KR/Ow+0qC+jB5iXqlScwsuGl+6rjbbdxuDJ7
 EZjNPkeZzw4rekl/yVeXORxkXalFWr0uWrWpMma7EJSN3tom30WwlTqwfzykL3mE
 LevQyA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6rn89-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:36 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8e2f375c5ecso5893688b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655676; x=1799260476;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
 b=JMlT4idinmIOfrd1MyrSo9rSBmV5FfIOfPO+cSNS3AMakOsmygDqj/cq7w1QkZQRaV
 VauiVPuR7ssUlvf/6iay+pCDhBmPPW0QHgP1v9Op4txwbPV965ewuJv+WyEFgROeGpF3
 UEpekqc9AyckTw5trnjBIqWvjfKGurtaQEBmGoJTvUYJovURv1392pAYIpjOPObWcmBx
 M1zJPQulSyOGgVToH4rp+UhCNv7eT2AvkMk+9OSxLZJ7V4YjO8KVm1AV2ZniqQ39F1fX
 QlgP4tLzLwmKwqL7mnLv78xKkYnNkA66eJ3cSFMQcOiM0diQ6SU2GeN3Bft4imIAJwFD
 q3eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655676; x=1799260476;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/sI36Ch4honCWXFnRhfVSHQiPIgrkOsRHaCZE29jSQ8=;
 b=PtAp/gZtvp1XeG6nAygcM1SK6Hzo2e0hms3s5wg/4oscFPT1VB0PhgKzQ9HAkPWG1y
 cwHmG3DGWX3rZlg/eR0IASGiUbSxyqok5I1mxXJrnvFuZfxoMiYEqt8h+7KcmHdskpHn
 Keo04HtvCJY+FcG0K+Ksl5FETrYkT26i+z1B65DlGO5DZvHELDLno8HfGb1C0igaLXvS
 ZR5/0FDrG91AJvKdaHQ/n3PjOcIX23U85bvJhzS0rrPUvAodY6vNAmX5XxYbwAliHXHz
 uusJS3FLLmnzc3xknPpVTuB53U0EmZ8OfBjQA7noeF+x0cUHXMBAo3w/SLcdJPFO0EKg
 MHDA==
X-Forwarded-Encrypted: i=1;
 AL+hErEOXtXEgcL8odvd+TiRWzLt71LwP26Gdwbosi3krZ5mQZey7mLt1XF+dtvKZgtcyDE5+wSnPkUdl0w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbgzH0irBMAx9UtH1UABa0VnhDQ2jUtno3ZbGtqZNeIzrbwZzf
 s/KfG3bN2h2A9tAsu0yVSDeLOTgUgeGXjclPC23drgUkQaZaCsVjBno7/tC+8hXArtg5eO2sIDK
 3sUOlynX6gFN6MMxzn1xnkleEjF4RnCr5gg6MQHuE58/+ccXh/N7iuAmKcjwptJVD3ZW3dN4=
X-Gm-Gg: AZFdTZdQR/F/0IPA5h4tQEW63T+iGo+JBGblYKXQH42Cmpd8tPT3SlrUnF54YtF9jkU
 fgrfD+qq6+JLhh/wc+sPam8tDkAX318NNrEfYtDW3/djaJ31z9u0+aRpG9hGWB10dtDOVeY1ZyP
 lAkJo29SmVDZmnxZQ0y9hwafGalJxwQLqa5EcC+tlLTn9L36gUd2uUc6XCuIx2zi9XYeoGdvA/n
 sd9lnE8x/vfDJgVDa2sKNTKrY+PYEOJGbRy2Clj6cpSn1M8hDE0bbXsyo6HJ6OO7rvVBQEUK27h
 HKsWQuShe95sEG5dsJvVM1Vh7AZIlZ+ePk7d/V1BaUyv2Kz/IL/AKruKr791T9F0hfeVDEeGHG6
 Jdw94AEocjzU/yImx0P4Qa0gpcuRV46QAhQlNtTq3wKdbOpsC5yZbtTfILSrISF8UdSRA8tCYKX
 HiuYP3TviLEmG0ytGcx21M
X-Received: by 2002:a17:903:2285:b0:2f1:6bb:55e3 with SMTP id
 d9443c01a7336-2f7722ebb6cmr222564605ad.46.1798655675759; 
 Wed, 30 Dec 2026 10:34:35 -0800 (PST)
X-Received: by 2002:a17:903:2285:b0:2f1:6bb:55e3 with SMTP id
 d9443c01a7336-2f7722ebb6cmr222564275ad.46.1798655675239; 
 Wed, 30 Dec 2026 10:34:35 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:34 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:46 +0530
Subject: [PATCH v3 10/15] drm/msm/dpu: program DP DSC compressed interface
 timing
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-10-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=5776;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=FymtDEogMz4TMd1VTy4VutgF9Q9Fu5SGCXAGDZ+2cw4=;
 b=8K8eEiEr3nsETVIbN41eq4V5b9ZvKKSYvmQl4PA34nGc+OWVLJLPavL+S2wPQGibnuXRoFdew
 jljpW09DcifAvEBJooA1BCPjUzjedL1w9Akiz8pkalHZbcvpD5t8wm1
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: jTwb-P3d2F_bLmXQjBaJxDNKnsJ-t7Bi
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b354ebc cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=V02tk8DqIKndp1TTvKsA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXy2OYYkec74S5
 bcJPMhh11+Ls4VLl1G0VzUtZOn6QoDzJ1xuXAaVeL4SsLD9RyQmd9yusnxmTu/PdiEDGJlm08lU
 hPAQ6JZY/zZZVVPROrsSbS/1lFVV0CY=
X-Proofpoint-GUID: jTwb-P3d2F_bLmXQjBaJxDNKnsJ-t7Bi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX1uG5yIDzZfLI
 ptt7MAI6PmiRm3Do7eneyP5RzELzr2srgCzzT61vBOxgd1OIsTwlKhn709JqsDoILxFqckfYSHy
 YAxtaeYYyFotV0f5XYIcUnpFj3PDXc4/LDPnMj2LtXwRnaxff8T82gE/ewZ0AUz1B240IBug/E8
 BxeMBTFA+W358EEx0LizUOCC//O94bqyE5V25pz2xokxlylq8TDya4z4+G9jKfvqzXJKJed5Io0
 3nY50K+JG3Surs+HR9DEX6LN4eUDQNRdZ4jtVoLk4xZVVcnLiwJPL0Y2Gk5qtp80nkRr5UlL9Ms
 ZHN6IaotOmuwK/6/qfnK8xL2AEM+i3dUlFW83UPJV31b5x5/X1FPR2A3YPVOj8KMhCaFC5zn8p0
 3FsWGIPt/nqRxF/c4Uv/JE7580saFj4tCqRFW6lfseaH9M1eQEGWkVsamDVGkkYJkfZPx3MWz2k
 Lz2iTyh69bh3GmIwt8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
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

Pass the selected compressed bytes per line and DTO tail clocks from the
encoder-owned DP configuration to the DPU interface timing block.

The values use different units. The data-valid window is derived from the
slice chunk size and count, then converted to interface clocks by the
wide-bus rule. The DTO tail is already in source wide-bus pixel clocks, so
add it to the width and back porch without byte conversion. Use the
adjusted width when calculating the horizontal total.

Enable DCE compression data-window programming for DP on supported DPU 7+
hardware. DP DSC has no border, so program the active-data window from the
same byte-derived value as the display-data window. This keeps both windows
consistent with the DP DTO count.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c          |  5 +++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h     |  1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c | 18 +++++++++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c          | 12 +++++++-----
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 6b78f9e9763e..0862fe6f277c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -659,6 +659,11 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 	return NULL;
 }
 
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc)
+{
+	return to_dpu_encoder_virt(drm_enc)->dp_dsc_extra_pclk;
+}
+
 void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 				 struct msm_display_topology *topology,
 				 struct drm_atomic_commit *state,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
index 61b22d949454..845e456fed8f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
@@ -314,6 +314,7 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
 unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
 
 struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc);
 
 u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index 2ac517db50fc..32bc83488704 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -122,6 +122,22 @@ static void drm_mode_to_intf_timing_params(
 		timing->hsync_pulse_width = timing->hsync_pulse_width >> 1;
 	}
 
+	if (phys_enc->hw_intf->cap->type == INTF_DP && timing->compression_en) {
+		struct drm_dsc_config *dsc = dpu_encoder_get_dsc_config(phys_enc->parent);
+		u32 extra_pclk = dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
+
+		/*
+		 * The tail is in source wide-bus clocks, not compressed bytes.
+		 * Grow xres along with width so the active window covers the
+		 * tail, and borrow the same clocks from h_back_porch rather
+		 * than adding them so hsync_period stays at drm_mode->htotal / 2.
+		 */
+		timing->width += extra_pclk;
+		timing->xres += extra_pclk;
+		timing->h_back_porch -= min(timing->h_back_porch, extra_pclk);
+		timing->dce_bytes_per_line = msm_dsc_get_bytes_per_line(dsc);
+	}
+
 	/*
 	 * for DSI, if compression is enabled, then divide the horizonal active
 	 * timing parameters by compression ratio. bits of 3 components(R/G/B)
@@ -143,7 +159,7 @@ static void drm_mode_to_intf_timing_params(
 
 static u32 get_horizontal_total(const struct dpu_hw_intf_timing_params *timing)
 {
-	u32 active = timing->xres;
+	u32 active = timing->width;
 	u32 inactive =
 	    timing->h_back_porch + timing->h_front_porch +
 	    timing->hsync_pulse_width;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
index ac82b69aedf6..d9b4f37c27dc 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
@@ -185,10 +185,10 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 	 * For compressed stream, data validity window needs to be adjusted for
 	 * compression ratio and then further halved.
 	 *
-	 * For the compression mode in DP case, the p->width is already
-	 * adjusted in drm_mode_to_intf_timing_params().
+	 * DP horizontal timings are already in wide-bus clocks. Compressed
+	 * data still occupies only the byte-count window within that period.
 	 */
-	if (p->compression_en && !dp_intf) {
+	if (p->compression_en) {
 		if (p->wide_bus_en)
 			data_width = DIV_ROUND_UP(p->dce_bytes_per_line, 6);
 		else
@@ -197,8 +197,7 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 		data_width = p->width >> 1;
 	}
 
-	/* TODO: handle DSC+DP case, we only handle DSC+DSI case so far */
-	if (p->compression_en && !dp_intf &&
+	if (p->compression_en &&
 	    intf->mdss_ver->core_major_ver >= 7)
 		intf_cfg2 |= INTF_CFG2_DCE_DATA_COMPRESS;
 
@@ -219,6 +218,9 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 
 		active_hctl = (active_h_end << 16) | active_h_start;
 		display_hctl = active_hctl;
+		/* DP DSC has no border; both data windows carry the DTO count. */
+		if (p->compression_en)
+			active_data_hctl = display_data_hctl;
 
 		intf_cfg |= INTF_CFG_ACTIVE_H_EN | INTF_CFG_ACTIVE_V_EN;
 	}

-- 
2.34.1

