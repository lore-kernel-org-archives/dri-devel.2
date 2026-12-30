Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E201606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FEf1W/9M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCoqFzcK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5CB7010EDB8;
	Wed, 30 Dec 2026 18:35:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 98AB710EC8F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:32 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIPw9e2759822
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 IzynNJgOz6UYktazTcwiq2aqKDy+sGFrcmN4L9bSoHE=; b=FEf1W/9M1/KOXj7k
 KTegMvgVC+vv9prCBKY4EQm72xyViD0/aHQjmgY3AimL1F7eZ3GHTZqkhwX68R/y
 LT9sxoW6pHTWIV01mhgV6fVlyt075Ohvi7CJ1kbqXJwXo5ervA5TWrMfPW7/RJbQ
 EV6VH8H5Kzx1J5ZWE7ZVtyZe1aujt4NU/9R3TD5KMu9Wt6pIutM5RwQPne5frO3q
 bEQ+YSPJxILEghRPgpUkKi2DBjTxStDnAdl4d+CrkfQ3oFled+Ualk8zi6NDJLsB
 +QWnkdflde6WnYj0bl8HQIYLifE9fMux35H7FirIY0rekhDQ9UU28mUK1bqSxTNp
 lR03tw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjn8bq3s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:34:31 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f747a69ac6so55855395ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798655671; x=1799260471;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IzynNJgOz6UYktazTcwiq2aqKDy+sGFrcmN4L9bSoHE=;
 b=KCoqFzcKD1Y8PNbfNq9m2OgLvKjyO2UIbgq53DXvg/3eeMGkCvjGhKA5rwOMfPCyLw
 64tE2vSe+Owv2yW9pdMzJlZmGuUZ51JkxxVav4Uff4iPSal8x5LcRS1t0HrwebRDSsxD
 3cQ7kM9JxZKJLZHYLy1f+CxytPAAX4zRdCv2vqI5CTJ8qv2vNhejpwDFrWoGGcRxG+z6
 Dsp6JYsBH/Zn4YdREe9J33M0s44REeQM3KZL8bXz7gjV1X9x1tAJnKIo6PMl6dAWzbo4
 2k0j9g+51MsFUW9Ucz3shaw+NZ/0SG8mTJpzDL1S4aDpueHRp6gtUu+ifEcsQgkEkZlS
 M5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798655671; x=1799260471;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IzynNJgOz6UYktazTcwiq2aqKDy+sGFrcmN4L9bSoHE=;
 b=UdM9mnvtQAyO/pSlvF8zT9yjBJ653ed+2fe2qOyedh5n0uQ17vht17LBlh+qpRErte
 3/1fwiCNYkEE77EUtDP6kSNTWOwsuQo0THlEkahS7sf9BmKef4ZOvFJclCiz7/jSOOc4
 NpPlnvkwj8csgBFfWl20URJkdwFHXpB54+y5UBfgrXj3TXyNnGUyYfbg3Z6OXismr23l
 0EsY2jRj00c3YunHHnrg2jnKPDhEmVpVCmjho9Lp5ZpXJ1BoAp1EeoriTCWk8Dnbu9PF
 5AHxIaTUkrgEOT1+qNgE3WCHj5KRfbM77A37RlRB+vYJZbl4cuRsQCXitFo4aJxmggJy
 pbcA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6A8p3YyBXnOt7xAJGiJ+ntXrrWGiF1UlFEahd9q6Qop4ZjGRWtw4oqe2tZ+FlSl0ZjEfXKuYZwLA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGCWl1W1xEZoKolrwE+TOiZ1UY4eGoRJeIkzQg5udJAZQMcHtKZ
 HLJ1nA0FjB3Ofmc0zM2yDV2TH1KHL+GkvC84gBfNrD3NEvjvii3AohllK2gobmDZvBKqFk3+h2K
 orPcbB6/PgYXgVLZLylTdshZGd8/+B1ybHAP0XbJnqpQap9SyvrnTd6mU5SSD/pskHn21DDA=
X-Gm-Gg: AZFdTZfbeoUPT/t8s0RgjAY/gHAJ/uHolPAb6ho8gEbYSPXqtykQbXdtCKNTDwAjVpC
 jWn2dRAn0i/eIFltpbMghJN2QSI8Csm1t2J0nopGPWP5k++1C9TgR/ftmMGgVsNC7swYHAzP7Ch
 jDiztIgOZ4Kq84xTlalSTwqavxkh+vvEgoX7DTN0BI/tlqvoMmdLPSSXSxNW94ZV45y0yY0SWpg
 4eGOcwMVbqlOfxfhWSuWVHWWGoFFh/JbQwqBewGDuExwqsaCS/gV9R9RmSPdEOMS56HRKI1GUz4
 cr5uK/sz2udZNikw8CV0TgLiuO7aHlVS9Lt0R8FhiAORC0KzoQecgj3+5LL2FAHy6aQgFnmBv8l
 dVyHDAHaOtXVCXuQ0hkVCTwmnGeh0GG+nXYaWik72UgKK+4dcuMrXT86lNNgJ6T9wJvYJUilmpi
 QDz4JP0Oxtc7xadUs62LZ/
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id
 d9443c01a7336-2f7e33c77efmr124410435ad.32.1798655671152; 
 Wed, 30 Dec 2026 10:34:31 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id
 d9443c01a7336-2f7e33c77efmr124410255ad.32.1798655670633; 
 Wed, 30 Dec 2026 10:34:30 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:34:29 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:45 +0530
Subject: [PATCH v3 09/15] drm/msm/dpu: derive DP DSC state from the atomic
 commit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-9-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=15208;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=UJ/Fa1dsVyAZXmylAdYqAVxGExTwn5OilZbSmyzcLPQ=;
 b=69P5rFkTcSCd1/H8LRCoQBsDTOJn6U1pkYbb+p5n1o5/uSh4CxtdxSMkV/mznJmolbPN38L5P
 qeNQfqrER8JCdDYIdrJBvSK0GeI2XMvuGPUOFy2f3WXIIt7nDMtvtXm
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX0cuGzBcIDeyD
 B+knHrJlH9WZyt1JUExFbzqDNj5v2xVjQZSrFjD6b9vP9NKCnySA0GU9Qt8cnFZINFqgKUiyPLB
 SGvuyfVyyKfUUl1ScIPqM3fbBooWzwriM6AGkqOdC4ySjogT05XjNqdoJf7OrnmWGcggz+K4+Xf
 9ILYsL31XZHNrmcMsHuAcS6fSeegAsPHx//mKqtLwF6fdiFUSzKvzrDnw6BOWO/naE9StRS5utW
 6Yv/F3TtTSb8SzykGPMUx/mgp4KkeRUyJ7H4uJU4dsRhZSZJi01N2YsPeW6Q5NnzshndBRp2u0g
 cn+SwBegxoxzCd0Oh6hEAMKZvOoPYq8lEl/6CHnc1UJB7Uzn+Y27dK8N27+7mYZUOHsh2SkqmdM
 BHrOZe6e92YQtWsabv7UQEqPr/S5PrnsjmD99Ag+i3o0qSMMITg9RQIAB3IginuLFdNQNyBGiJI
 H7DVd2usjrg0/2MVJxQ==
X-Proofpoint-ORIG-GUID: iapeRDDiYDpf1r9ATiSjAfaLZwsdej_T
X-Authority-Analysis: v=2.4 cv=Vru2kO2n c=1 sm=1 tr=0 ts=6b354eb8 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=i3xthbJW6dC6ebtApCUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: iapeRDDiYDpf1r9ATiSjAfaLZwsdej_T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX5M9zgn4Xxp4z
 z32OJ690lL8MuZgp8Kvv+PpmXg7zMv2lt/I0DCUbr8XgkS5sFjdnejhkuuZCzHuXyav+9UQ4f1X
 3ap1Au7rux6ArAhhy9kjjRU9vDitPzs=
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

DPU topology reservation and encoder enable must use the same DP DSC
selection. Derive a caller-owned DP mode from the connector and CRTC state
in the atomic commit.

For the SST path, cache that derived mode in bridge state so that
atomic_pre_enable()/atomic_enable() reuse the exact decision made during
atomic_check(), rather than re-deriving it against dp->link->link_params.
Link training run from msm_dp_display_prepare_link() between check and
enable can change those link params, so re-deriving risks an enable-time
DSC/bpp decision that differs from the one topology reservation already
committed to. Bridge state is the standard DRM mechanism for this: the SST
connector is created by the generic drm_bridge_connector helper, so this
driver cannot subclass its connector state the way the MST path already
does (struct msm_dp_mst_connector_state caches its derived mode the same
way).

Use the derived mode when reserving DSC blocks and when publishing the mode
to the active DP panel. At atomic enable, copy the DSC configuration into
encoder-owned storage because the transaction and the enabled encoder have
different lifetimes.

Keep the existing panel-owned DSC pointer for DSI.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c |  39 +++++++++--
 drivers/gpu/drm/msm/dp/dp_display.c         |  66 ++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.h         |   4 ++
 drivers/gpu/drm/msm/dp/dp_drm.c             | 100 +++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_drm.h             |   4 ++
 drivers/gpu/drm/msm/msm_drv.h               |  14 ++++
 6 files changed, 221 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 37a9859c98f7..6b78f9e9763e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -170,6 +170,8 @@ enum dpu_enc_rc_states {
  * @idle_timeout:		idle timeout duration in milliseconds
  * @wide_bus_en:		wide bus is enabled on this interface
  * @dsc:			drm_dsc_config pointer, for DSC-enabled encoders
+ * @dp_dsc:			Committed DP configuration owned by this encoder
+ * @dp_dsc_extra_pclk:		DP DTO tail in source wide-bus pixel clocks
  */
 struct dpu_encoder_virt {
 	struct drm_encoder base;
@@ -215,6 +217,8 @@ struct dpu_encoder_virt {
 
 	/* DSC configuration */
 	struct drm_dsc_config *dsc;
+	struct drm_dsc_config dp_dsc;
+	u32 dp_dsc_extra_pclk;
 };
 
 #define to_dpu_encoder_virt(x) container_of(x, struct dpu_encoder_virt, base)
@@ -649,6 +653,8 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 
 	if (dpu_enc->disp_info.intf_type == INTF_DSI)
 		return msm_dsi_get_dsc_config(priv->kms->dsi[index]);
+	if (dpu_enc->disp_info.intf_type == INTF_DP)
+		return dpu_enc->dsc;
 
 	return NULL;
 }
@@ -673,7 +679,15 @@ void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 		if (dpu_enc->phys_encs[i])
 			topology->num_intf++;
 
-	dsc = dpu_encoder_get_dsc_config(drm_enc);
+	if (disp_info->intf_type == INTF_DP) {
+		unsigned int index = disp_info->h_tile_instance[0];
+
+		msm_dp_get_dsc_config(priv->kms->dp[index], drm_enc, state, NULL,
+				      &topology->num_dsc, NULL);
+		dsc = NULL;
+	} else {
+		dsc = dpu_encoder_get_dsc_config(drm_enc);
+	}
 
 	/* We only support 2 DSC mode (with 2 LM and 1 INTF) */
 	if (dsc) {
@@ -1223,9 +1237,10 @@ static void dpu_encoder_virt_atomic_mode_set(struct drm_encoder *drm_enc,
 	num_dsc = dpu_rm_get_assigned_resources(&dpu_kms->rm, global_state,
 						drm_enc->crtc, DPU_HW_BLK_DSC,
 						hw_dsc, ARRAY_SIZE(hw_dsc));
-	for (i = 0; i < num_dsc; i++) {
-		dpu_enc->hw_dsc[i] = to_dpu_hw_dsc(hw_dsc[i]);
-		dsc_mask |= BIT(dpu_enc->hw_dsc[i]->idx - DSC_0);
+	for (i = 0; i < MAX_CHANNELS_PER_ENC; i++) {
+		dpu_enc->hw_dsc[i] = i < num_dsc ? to_dpu_hw_dsc(hw_dsc[i]) : NULL;
+		if (dpu_enc->hw_dsc[i])
+			dsc_mask |= BIT(dpu_enc->hw_dsc[i]->idx - DSC_0);
 	}
 
 	dpu_enc->dsc_mask = dsc_mask;
@@ -1342,12 +1357,26 @@ static void dpu_encoder_virt_atomic_enable(struct drm_encoder *drm_enc,
 	struct drm_display_mode *cur_mode = NULL;
 
 	dpu_enc = to_dpu_encoder_virt(drm_enc);
-	dpu_enc->dsc = dpu_encoder_get_dsc_config(drm_enc);
 
 	atomic_set(&dpu_enc->frame_done_timeout_cnt, 0);
 
 	mutex_lock(&dpu_enc->enc_lock);
 
+	if (dpu_enc->disp_info.intf_type == INTF_DP) {
+		struct msm_drm_private *priv = drm_enc->dev->dev_private;
+		unsigned int index = dpu_enc->disp_info.h_tile_instance[0];
+
+		if (msm_dp_get_dsc_config(priv->kms->dp[index],
+					  drm_enc, state, &dpu_enc->dp_dsc,
+					  NULL, &dpu_enc->dp_dsc_extra_pclk)) {
+			dpu_enc->dsc = &dpu_enc->dp_dsc;
+		} else {
+			dpu_enc->dsc = NULL;
+		}
+	} else {
+		dpu_enc->dsc = dpu_encoder_get_dsc_config(drm_enc);
+	}
+
 	dpu_enc->commit_done_timedout = false;
 
 	dpu_enc->connector = drm_atomic_get_new_connector_for_encoder(state, drm_enc);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ed2a4ac16146..d5b35d7c99e9 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1918,6 +1918,57 @@ int msm_dp_modeset_init(struct msm_dp *msm_dp_display, struct drm_device *dev,
 	return 0;
 }
 
+int msm_dp_display_get_atomic_mode(struct msm_dp *dp,
+				   struct drm_atomic_commit *state,
+				   struct drm_encoder *encoder,
+				   struct msm_dp_display_mode *dp_mode)
+{
+	struct msm_dp_display_private *display;
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+
+	if (!dp || !state || !encoder || !dp_mode)
+		return -EINVAL;
+
+	display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+
+	/*
+	 * atomic_check (msm_dp_bridge_atomic_check()) already computed and
+	 * cached this commit's mode. Reuse it so pre_enable/enable agree with
+	 * what check decided instead of each re-deriving it against
+	 * dp->link->link_params, which msm_dp_display_prepare_link() may have
+	 * changed via link training in between those two callbacks.
+	 */
+	if (dp->bridge && dp->bridge->encoder == encoder &&
+	    msm_dp_bridge_get_cached_mode(dp->bridge, state, dp_mode))
+		return 0;
+
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	crtc = connector ? drm_atomic_get_new_crtc_for_encoder(state, encoder) : NULL;
+	if (!connector || !crtc) {
+		/*
+		 * This encoder isn't part of the current atomic state (e.g. a
+		 * color-mgmt-only commit that never touched the connector), so
+		 * its mode isn't changing. Report the already-applied mode
+		 * instead of forcing callers to treat DSC as disabled, which
+		 * would otherwise drop an active DSC reservation.
+		 */
+		*dp_mode = display->panel->msm_dp_mode;
+		return 0;
+	}
+
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+	if (!conn_state || !crtc_state)
+		return -EINVAL;
+
+	return msm_dp_display_build_mode(dp, &connector->display_info,
+					 &crtc_state->adjusted_mode,
+					 conn_state->max_bpc, dp_mode);
+}
+
 int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   struct drm_atomic_commit *state,
 				   struct drm_encoder *drm_encoder,
@@ -1926,7 +1977,9 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 {
 	struct drm_crtc *crtc;
 	struct drm_crtc_state *crtc_state;
+	struct msm_dp_display_mode mode;
 	struct msm_dp_display_private *dp;
+	int ret;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
@@ -1940,6 +1993,19 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 	if (msm_dp_display->is_edp)
 		msm_dp_hpd_plug_handle(dp);
 
+	if (!msm_dp_display->is_edp &&
+	    drm_encoder == msm_dp_display->bridge->encoder) {
+		ret = msm_dp_display_get_atomic_mode(msm_dp_display,
+						     state, drm_encoder, &mode);
+		if (ret)
+			return ret;
+
+		msm_dp_panel->msm_dp_mode = mode;
+		dp->ctrl->wide_bus_en = dp->wide_bus_supported &&
+			!mode.out_fmt_is_yuv_420;
+		return 0;
+	}
+
 	crtc = drm_atomic_get_new_crtc_for_encoder(state, drm_encoder);
 	if (!crtc)
 		return 0;
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 89a52b3f0897..d086a0010e06 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -38,6 +38,10 @@ int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *i
 int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
 			      const struct drm_display_mode *mode, unsigned int max_bpc,
 			      struct msm_dp_display_mode *dp_mode);
+int msm_dp_display_get_atomic_mode(struct msm_dp *dp,
+				   struct drm_atomic_commit *state,
+				   struct drm_encoder *encoder,
+				   struct msm_dp_display_mode *dp_mode);
 
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
 bool msm_dp_display_check_video_test(struct msm_dp *msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 65bc1b5cd5bc..2c7453a87431 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -95,6 +95,75 @@ static enum drm_mode_status msm_dp_bridge_mode_valid(struct drm_bridge *drm_brid
 	return msm_dp_display_mode_valid(dp, info, mode);
 }
 
+/*
+ * Subclassing drm_bridge_state lets atomic_check() compute this commit's
+ * mode (DSC decision included) exactly once and have atomic_pre_enable()
+ * and atomic_enable() reuse that same result, instead of each independently
+ * re-deriving it against dp->link->link_params -- which link training run
+ * from msm_dp_display_prepare_link() in between those two callbacks can
+ * change. It also means a mode that doesn't fit the link is rejected here,
+ * during check, rather than discovered later in atomic_pre_enable().
+ */
+struct msm_dp_bridge_state {
+	struct drm_bridge_state base;
+	struct msm_dp_display_mode dp_mode;
+};
+
+#define to_msm_dp_bridge_state(x) container_of((x), struct msm_dp_bridge_state, base)
+
+static struct drm_bridge_state *
+msm_dp_bridge_atomic_duplicate_state(struct drm_bridge *bridge)
+{
+	struct msm_dp_bridge_state *state;
+
+	state = kzalloc(sizeof(*state), GFP_KERNEL);
+	if (!state)
+		return NULL;
+
+	__drm_atomic_helper_bridge_duplicate_state(bridge, &state->base);
+
+	return &state->base;
+}
+
+static int msm_dp_bridge_atomic_check(struct drm_bridge *drm_bridge,
+				      struct drm_bridge_state *bridge_state,
+				      struct drm_crtc_state *crtc_state,
+				      struct drm_connector_state *conn_state)
+{
+	struct msm_dp_bridge *dp_bridge = to_dp_bridge(drm_bridge);
+	struct msm_dp *dp = dp_bridge->msm_dp_display;
+	struct msm_dp_bridge_state *dp_bridge_state = to_msm_dp_bridge_state(bridge_state);
+
+	if (WARN_ON(!conn_state))
+		return -ENODEV;
+
+	if (!conn_state->crtc || !crtc_state)
+		return 0;
+
+	return msm_dp_display_build_mode(dp, &conn_state->connector->display_info,
+					 &crtc_state->adjusted_mode,
+					 conn_state->max_bpc,
+					 &dp_bridge_state->dp_mode);
+}
+
+bool msm_dp_bridge_get_cached_mode(struct drm_bridge *bridge,
+				   struct drm_atomic_commit *state,
+				   struct msm_dp_display_mode *dp_mode)
+{
+	struct drm_bridge_state *bridge_state;
+
+	if (!bridge || !state)
+		return false;
+
+	bridge_state = drm_atomic_get_new_bridge_state(state, bridge);
+	if (!bridge_state)
+		return false;
+
+	*dp_mode = to_msm_dp_bridge_state(bridge_state)->dp_mode;
+
+	return true;
+}
+
 void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width,
 			 u8 max_dsc_minor)
 {
@@ -103,10 +172,39 @@ void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width
 	dp->dsc_caps.max_dsc_minor = max_dsc_minor;
 }
 
+bool
+msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
+		      struct drm_atomic_commit *state,
+		      struct drm_dsc_config *dsc, u32 *num_encoders,
+		      u32 *extra_pclk)
+{
+	struct msm_dp_display_mode mode;
+
+	if (num_encoders)
+		*num_encoders = 0;
+	if (extra_pclk)
+		*extra_pclk = 0;
+	if (!dp || dp->is_edp || !dp->bridge || dp->bridge->encoder != encoder)
+		return false;
+	if (msm_dp_display_get_atomic_mode(dp, state, encoder, &mode) ||
+	    !mode.dsc_enabled)
+		return false;
+
+	if (dsc)
+		*dsc = mode.dsc;
+	if (num_encoders)
+		*num_encoders = mode.dsc_num_encoders;
+	if (extra_pclk)
+		*extra_pclk = mode.dsc_extra_pclk;
+
+	return true;
+}
+
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
-	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
+	.atomic_duplicate_state = msm_dp_bridge_atomic_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
 	.atomic_create_state    = drm_atomic_helper_bridge_create_state,
+	.atomic_check           = msm_dp_bridge_atomic_check,
 	.atomic_pre_enable      = msm_dp_bridge_atomic_pre_enable,
 	.atomic_enable          = msm_dp_bridge_atomic_enable,
 	.atomic_disable         = msm_dp_bridge_atomic_disable,
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.h b/drivers/gpu/drm/msm/dp/dp_drm.h
index 8f2f4201da60..ce802c2ed3e3 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_drm.h
@@ -34,4 +34,8 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 			      enum drm_connector_status status,
 			      enum drm_connector_dp_event event);
 
+bool msm_dp_bridge_get_cached_mode(struct drm_bridge *bridge,
+				   struct drm_atomic_commit *state,
+				   struct msm_dp_display_mode *dp_mode);
+
 #endif /* _DP_DRM_H_ */
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 0676822691a0..d0e09fad36ef 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -355,6 +355,11 @@ struct msm_dp;
 #ifdef CONFIG_DRM_MSM_DP
 void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width,
 			 u8 max_dsc_minor);
+bool
+msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
+		      struct drm_atomic_commit *state,
+		      struct drm_dsc_config *dsc, u32 *num_encoders,
+		      u32 *extra_pclk);
 int __init msm_dp_register(void);
 void __exit msm_dp_unregister(void);
 int msm_dp_modeset_init(struct msm_dp *dp_display, struct drm_device *dev,
@@ -384,6 +389,15 @@ static inline void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders,
 {
 }
 
+static inline bool
+msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
+		      struct drm_atomic_commit *state,
+		      struct drm_dsc_config *dsc, u32 *num_encoders,
+		      u32 *extra_pclk)
+{
+	return false;
+}
+
 static inline int __init msm_dp_register(void)
 {
 	return -EINVAL;

-- 
2.34.1

