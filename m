Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54C4606A330
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DIHsZeZC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yfn+cvdl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE2FF10E5A4;
	Tue,  8 Dec 2026 11:06:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4357D10E5A4
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:06:10 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B88R00A2100394
 for <dri-devel@lists.freedesktop.org>; Tue, 8 Dec 2026 11:06:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=; b=DIHsZeZCaq6k/ueg
 gz0GRzEWbcq3kQ1zTUKuPKxqPlS7hemk7q70rXZv7+ciy0ObaT8Tn9I2U2pxRdn0
 vafVKFwPCnnQ36PAKH5s0QYH6UwIjXfH0XktDG32bhQNGcc1nQCroIySPTp+rb+F
 /T2XvK2bkPra2lHJGhZPWTgdHsFcwYnbGkw10ksAQwjC5qW68pGL6vejsVDt28nD
 YBBwucBUc7F+yVthDrMUzA6pyPPxYYdiYObtLyOOwzmCV24j/R9DxZnDV2LLyj1i
 Kt1+3lHyLaYxJqCpqSllYMva0xrOHcMWkSE1AdxXkOXxcfPYYYE1msU6yXkcQJr9
 SR2iHw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4ghw1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 11:06:09 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so853288785a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 03:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796727969; x=1797332769;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
 b=Yfn+cvdlOwMW+1N3LB6a03jBj4ugmsL1DmQrzXCGAPETVWTfxvzRfopU3dBjUym5i0
 n/oFBXvQCtdqJf7E5RJH/fvfg8+XO6Mv4Tur+UnJMX0CB02CtmL3ivphykeO9CCfmMne
 lSBqd90jaAEtaRQqxgu+XIqRlJp62ZxJ8MMMGw1P1OX1ChWMcC6I/8cUdHdiZMKFaRYK
 qk16n6V2ptdgfcInQ5kylojLaB94y2mpSalx6ou6aqOyDnZHj+jljec0CBrf4e/1+fDp
 YOy+qpJqf50jhG1mHaebSosHWZnA3c93S+vdHjxQIaW4seyrwI11L8pH788xas8Za2Xz
 E1jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796727969; x=1797332769;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
 b=kHGqm5G4ihTugYMPUj2r8RW+tKOEJJwPpNgMgOqKQp/bff0VrsP2gwJgxfKgVPvH49
 S9xH8e5wheHiV/kws07MbzpnJEwYFwS4uaaMNp+Y7Lc7JA8BDVNGJpt1mdt55fa9X3kk
 CsNsfeLvfVDY4svS5mwMKwLcvlgUmXneiaQ8MoRuHJ6269PjC/pYgLtd/bBI3PFKWksX
 JpFxZTFjSD7FhbHk0FfJJ+VkET8zYK41ZE7orevX+xs8t0KyySqFK/pgWIP5PL7WJWFj
 19EmAnOUxe3oQ16RN/4mXafy7QgdBcfkLRTjPE74O8Zt5dLU3IPAe7601MT+uymPmE5y
 pTwA==
X-Forwarded-Encrypted: i=1;
 AL+hErH6OpEixzyYbcZhVUk2S4bdkEefrHQ1NRMHVAG72dkvPZ/9G/P5ytjwUkfd5gTg4VUm3sFvtyCL89Q=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9XOERiNHFV5l8uuLTUUM/hjXwWKYiZR93AAyP+IuBacVZ4hg8m
 uUnUPEX6i/uEL3RzFJKac32t86aaHfxdtluFWQJLcG+/CgvrXfikTSIc52fjsq3DSorE2ATBXYW
 h+Dh+W/PyT03Er+JioDVmSj0sJlGb6ER4/m7cdFABv8le9IecHezGrRZNZi08ZuhZM4x0wtE=
X-Gm-Gg: AZFdTZdR1YKcp6ZOS2qjWmXe03i45zOoTnjZwvYZE7Nr+9E8TsmGCAxdnyAvobjA3bL
 RRt05e0rsyDKC1/aL3h4XfXsNUyR88s9OVB6fh/+ioA3C+ZqXTWRZ7hErBIKGM+qt4gXGD/DZrv
 5hcCZ1KCepA5F389ZNw5+s3deTm0pZpzB6q5CcXy/MFBVziGSc1VsNB2zdK3T/X7Yl1fkAagJyS
 nBCtws5vfAWRiVuaMTh0yfyMoj/l11qT0/3OcrEpwtXFXOGTtnF8YxsSEYDT9vDIphVY6nURNzY
 C4vIJNboGG73je+KE6DMHFL2vO442c4joWExv2V5lS2IlQJ0o+kh+F91HsU7yz4Af71IzcNaYBr
 Zu8dNdOBB8fvmZH45eDrON8zmxSbctcX8XKVMiWxKm8aQmu52LPZQ5P1kpWcf3joZ49z8D/lEpw
 xfxoe7vMNCFUMuALjCzK7tgxKsKb3bDk3hQVCK
X-Received: by 2002:a05:620a:6a04:b0:93c:c2d5:1ae5 with SMTP id
 af79cd13be357-94a8268f80bmr2068101885a.7.1796727968727; 
 Tue, 08 Dec 2026 03:06:08 -0800 (PST)
X-Received: by 2002:a05:620a:6a04:b0:93c:c2d5:1ae5 with SMTP id
 af79cd13be357-94a8268f80bmr2068098385a.7.1796727968270; 
 Tue, 08 Dec 2026 03:06:08 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 03:06:08 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:29 +0800
Subject: [PATCH v10 05/31] drm/msm/dp: always program
 MST_FIFO_CONSTANT_FILL for MST use cases
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-msm-dp-mst-v10-5-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Abhinav Kumar <quic_abhinavk@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2537;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=krH77Vgb86MrAA5y8yfq4+EvtBvRsTDFF0FX6uIdE4w=;
 b=wP+7AmLOTqI4ml4jcGXbN6iTKDqvK4A8qXj5R0z5hIRRFbU2sW2an6rpoROFiY1Gt5KVRniSI
 1HsrsYtse8JBu6iUqLOr+SXT0xQDExw9ornRI2Tzsw7B7r6/Ry8ffz7
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX8Y0+h6BNaGKR
 mzFIHWgIkHz72Q8/IGqeOqPDLdjVhBCGo53GGPYoyCsQEdJcVyUl0XTLVLBdDVylLhrKz1yYCxn
 vzWWF1RYsOTCkC1HftpiM5SBDt+a7Wo=
X-Proofpoint-ORIG-GUID: SN3o1uRTLDZ14o1NQRDc6202UAuJwHfq
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e4a1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=_o_Q1azn2oY438DeJ5EA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: SN3o1uRTLDZ14o1NQRDc6202UAuJwHfq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6r7qWQdqTo+7
 agV6lwOz+gxr+U3fE7hGuMLqbB6E9rP0hIRL8/OIkpYHFfNGJmsB3yLQbKjX/89Q0l0GUVv/+5x
 zUNEjXBXC/lLbrpikf/NaAJkwHJDyfW8g9z1byuo0WRKcDo/DXQSLd058qXtuBLHKv9FynfQUSU
 ISig52jwEmqmZaGYqptKR+Mr1QHJX/lQXMkHRc7j1Nyd/3cjT06uUQRvc/EOLxH8teM3m9bLWwb
 JFXk/hFuaSkOwcvKWZKkqBmLa2f9+dmqwr8OwBLJmks2m5O/fz1Q1eOYUKNd5mLbdLe8gjPIuY1
 7HYFzOTs9K9zA4hw+9dYWnCFHSO9/oxW2SHHC8YEocwf+5aqwFWvjVpGpyPMJq9KTPkqAqZ3jZ7
 bm+SmL6B+fswCWSw4v5KeF2I1YBvEKaqpVBlhiWMAviSpUi9opf3gcvx9mEnee/xKXYXIzvJhxe
 cT9cTJbQBKA+IgLJ6vA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037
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

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

As per the hardware programming guide, MST_FIFO_CONSTANT_FILL must
always be programmed when operating in MST mode. Ensure the register
is configured accordingly.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c  |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c | 12 ++++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 9946d48b0ddf..33645eceb5bc 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -584,6 +584,8 @@ static void msm_dp_ctrl_configure_source_params(struct msm_dp_ctrl_private *ctrl
 	msm_dp_ctrl_config_misc1_misc0(ctrl, panel);
 
 	msm_dp_panel_timing_cfg(panel, ctrl->msm_dp_ctrl.wide_bus_en);
+
+	msm_dp_panel_mst_async_fifo(panel, ctrl->mst_mode);
 }
 
 /*
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 7f89532a331a..8592166573e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -741,6 +741,18 @@ int msm_dp_panel_timing_cfg(struct msm_dp_panel *msm_dp_panel, bool wide_bus_en)
 	return 0;
 }
 
+void msm_dp_panel_mst_async_fifo(struct msm_dp_panel *msm_dp_panel, bool mst_en)
+{
+	struct msm_dp_panel_private *panel;
+
+	panel = container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
+
+	if (mst_en)
+		msm_dp_write_pn(panel, MMSS_DP_ASYNC_FIFO_CONFIG, 0x01);
+	else
+		msm_dp_write_pn(panel, MMSS_DP_ASYNC_FIFO_CONFIG, 0x00);
+}
+
 int msm_dp_panel_init_panel_info(struct msm_dp_panel *msm_dp_panel,
 				 const struct drm_display_mode *adjusted_mode,
 				 u32 bpp)
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index dc046fec24fc..04938b9d2091 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -72,6 +72,8 @@ void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
 void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, struct dp_sdp *vsc_sdp);
 void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);
 
+void msm_dp_panel_mst_async_fifo(struct msm_dp_panel *msm_dp_panel, bool mst_en);
+
 /**
  * is_link_rate_valid() - validates the link rate
  * @bw_code: link rate requested by the sink

-- 
2.43.0

