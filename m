Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1869606A32C
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsjlDI34;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RCWfLz91
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CD9210E63B;
	Wed,  2 Dec 2026 18:34:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DC8310E63B
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 18:34:26 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2I6dKk1166009
 for <dri-devel@lists.freedesktop.org>; Wed, 2 Dec 2026 18:34:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn
 2bHZMuC0=; b=WsjlDI34Z8rcEYBZiq5x2VGmmqfhQLThk95lgciexi9ZJqe7zVL
 lc1PMt+6+61LJK2IZU78E5qbfCDXFbS4mG6kyMcnvxCr4h9l6F8G/zBYgAfJx1kX
 utIMMDhQbXQpivJyOvsLo2UtAf28CxKH9kuSmh1yzdb52kC+rNwUZFdlNAegIsiG
 RExZnDbGDOHZSLf84xzSRNnFXIGcJE3uEUBVNK9tWPakTUcYBzqwt7z43YaFOBJ2
 0ZYBdn2d5XzdU+lHvPCeeScKqPXTVnUZSdm1NIo0q9b0Xba50Pnl/WB6DDYFIs2z
 oyG65hCy3qGSaSywfN5Ve+ZtudRc9Kk9x/g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y1j9q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 18:34:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f052777c7cso140010835ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 10:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796236464; x=1796841264;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn2bHZMuC0=;
 b=RCWfLz91nlDEY2b8le0eYpBRKX9AjPd3U9cpcoDUDqjvLIBsscuWRSR8r1iBs8HyLw
 EwBIMROE7EkYp3gOw5RFnp8QpB6bjZjZPGkY0K6l0dWbyCrhqaTGtDxpv+X5x9dginp9
 NXCgWcANV30PwpQeUlj1xajECm/oGQDGTAW/ePgEBYB/Ek8Cl4gR26X/gCXGaaQ+fZTl
 3KPKRlPJdAtU+mn4Mw69Hg7WdDJHQ7NYzzD35bUiBxqWB2iY+jZjZPZLY9x0LVbLtuct
 fi2SxqImhNg2hMjZDkIOsW2fiwFKqDYgmkYKG/SFdqe1sCFFrlzF2Q7KrYXRxudXpJ55
 q8uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796236464; x=1796841264;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pRS/4xMiOFfI9mPd5NRw99o5Qg2W9qImzVn2bHZMuC0=;
 b=xnkOnCJpAD7rvDYPqN2sXrbpO56pxDSWOxWilbVMqoG1aGfCSFUw+1i4duBeNpWAYI
 MQixYNb13O95Spz06bb7+k96pQ3fPmtHGRJrHF0pDLvRoIhzFqJ7n3XyDRnJM1qPAmP+
 nNEHs3Y6LPovoXVlhJWlw02UZiBzAHAItquuU+C5dtQmfvdQ/u37Z6GKwaKRcrU1CIgu
 xv6ThYQQ6gV+9j+joSGrJZvTi37q/iSU3C7i2yRmfgbirDF8Kc5zspApA0gSsroMVX3z
 sY/hc5nKzecr/aX4e+Deu7DfA6p1Qdym9bOvD9b5FpGZ7o/urzCQ/+Hal+WUOaLPb6XV
 o1jg==
X-Gm-Message-State: APuU4Z9MqXV8sDZLuOk6D97yRUM6P/TbBYoqOHh7dT3CebeS10PMnXcc
 CNpiTbcCCz5MGOZapgIXGHGnzub55nnKCd3QWrFuzf2hJmrgtDIMFyI0dYXVc2/4CWYQeiYrTTb
 vugdRGDt+/4h4pJBiKaASGNH/UdnAAwoGuPUmmUomKvIdJqw/E43INL0h6qBAMfEi5OoSyBfDzt
 oeLL4=
X-Gm-Gg: AZFdTZfdDoOkD1WQgg2uzkyNI+R2ymkjKAgPVUUv2BvvNi2DS6YrSUcRsUwqRBS5KVf
 Nozo+Nnfi6QUM49CVewxiuJlSuaNQwpQVBlIiiq8eKbZNIYbW8YNIMp0cvPPuzWCoKapCSmrlY2
 n18qJWI+4dUicdLKo5e1Dcxh6m2pbqm7lAC9nmzoYUnv6FSjHHfsohkN2+0tXBgFwCI6vuBW2RF
 dBlqEK4ZfocIFNMqFI4/xpdT6VTmykg2x3FdTnrfMUySDAliT3bvFkD5vpHS8XeQPUV5Vm5tQJ/
 LXntCebf+xpR8gfmfKI82MyealadIRL8c+e4dUBCTDa5MChLk4ZuTWT8DwKCAXF3ptRs/c4sHXA
 0AwkfGnEjaH/fpRT5wT3IYXYOEU6e3+e7fK2rp+tG0s443u0WK/VQtL2JPWgK9XlrwN6SFfRmKN
 Ny5xjC2OnyfBotvX5adBjEgqGt1hLcHp0UN81ETqdLlrP/RX8zMRnOUrXEtFxOOQ==
X-Received: by 2002:a17:903:acb:b0:2e9:b7ca:cd5e with SMTP id
 d9443c01a7336-2f03f270681mr463535995ad.62.1796236464331; 
 Wed, 02 Dec 2026 10:34:24 -0800 (PST)
X-Received: by 2002:a17:903:acb:b0:2e9:b7ca:cd5e with SMTP id
 d9443c01a7336-2f03f270681mr463535715ad.62.1796236463761; 
 Wed, 02 Dec 2026 10:34:23 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net.
 [67.168.198.145]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f099a4d875sm165209515ad.37.2026.12.02.10.34.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 10:34:23 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 linux-kernel@vger.kernel.org (open list)
Subject: [RFT PATCH] drm/msm: Fix separate_gpu_kms for multi-gpu
Date: Wed,  2 Dec 2026 10:34:12 -0800
Message-ID: <20261202183415.22149-1-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: MjCS8k4nsCuGjn6g75LLMXyQHSeV_zjY
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b1064b1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=iCPuYxxTThw-t6DSdD8A:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX2XA8ZZSpOus5
 +4sKLi9PveGE5kXp+B24xAwUgTHZZYmtKPMpCpbswpuihr8/MqbYr2uehMKAlT/FVXT6oV4D5R0
 N5arCGyopAjfDK0+pJYwAyv2hH/Tf0ImtN3z7wXq8XACfKA9whTY4M1mI2FL5PrUJRMGO/9VWZ/
 uUWTfiNtoSN9HnM3GnGcQR5NTxHqUp38xugxzfiLOCGPAQqRzO/H2eDnBOsb/RLPZpoSDvF/jck
 flzMUmSISvJjI0e1EL+lTQKjnK9MtqHzQFogHXoxiJTeZVqM/OEzMQ7e5RFgktV8b9hF/1cPdqa
 TXAtMMYY7Hok8hkMqiXfz4eU96bi2EhTIzDUuwRIL0za84EDmeckiAnDDXy3vdXhnzYRQ6SHm4H
 2uIEuWS2vkZi8ZGEphUCA9ubbt+TtS3SpVBlUuCb74xlXT5HwGU0tfIaO665V5mja3u+xBQkPxH
 e7zIye4eiSY0pPg6R+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3MyBTYWx0ZWRfX+tQIXc5cVlVd
 P1XMkV5Adt8p+suxoxW0L6r6lDXsE3vUHk+Vfmu9b7VckAhPlurauOkwmU8EPBjRgSMbAQmn8Zt
 zRcRcI9m2ddeYDc044SznvWJ3j0AAqI=
X-Proofpoint-GUID: MjCS8k4nsCuGjn6g75LLMXyQHSeV_zjY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020073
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The default of auto-pick was not handling the case of multiple GPU
devices.  Handle this by matching GPU and DPU devices, so if a SoC
has an equal # of display and GPU devices, they get paired up one-
by-one.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
---
I don't have such a device at hand.  But this at least works when
there is a single GPU+DPU.  I'd appreciate if someone could test
this on such a device.

 drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c |  7 ++++--
 drivers/gpu/drm/msm/msm_drv.c            | 28 ++++++++++++++++++------
 drivers/gpu/drm/msm/msm_drv.h            |  8 +++----
 drivers/gpu/drm/msm/msm_mdss.c           |  7 ++++--
 4 files changed, 35 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
index ad08a040982f..e3d27e0020a0 100644
--- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
+++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_kms.c
@@ -16,14 +16,17 @@
 #include "mdp4_kms.h"
 
 static const struct of_device_id mdp4_dt_match[];
-int msm_count_mdp4(void)
+int msm_count_mdp4(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, mdp4_dt_match) {
-		if (of_device_is_available(np))
+		if (of_device_is_available(np)) {
 			count++;
+			if (target_np == np)
+				return count;
+		}
 	}
 
 	return count;
diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index cd59daa02bf9..49bac1ec64db 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -98,14 +98,17 @@ static inline bool msm_gpu_node_present(struct device_node *np)
 	return np && of_device_is_available(np) && adreno_has_gpu(np);
 }
 
-static int msm_count_gpus(void)
+static int msm_count_gpus(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, msm_gpu_match) {
-		if (msm_gpu_node_present(np))
+		if (msm_gpu_node_present(np)) {
 			count++;
+			if (target_np == np)
+				return count;
+		}
 	}
 
 	return count;
@@ -113,11 +116,10 @@ static int msm_count_gpus(void)
 
 static bool msm_separate_gpu_kms_auto(void)
 {
-	int gpus = msm_count_gpus();
-	int display_subsystems = msm_count_mdss() + msm_count_mdp4();
+	int gpus = msm_count_gpus(NULL);
+	int display_subsystems = msm_count_mdss(NULL) + msm_count_mdp4(NULL);
 
-	/* Single card if there is exactly one GPU and one display subsystem */
-	if (gpus == 1 && display_subsystems == 1)
+	if (gpus != display_subsystems)
 		return false;
 
 	return true;
@@ -125,7 +127,7 @@ static bool msm_separate_gpu_kms_auto(void)
 
 bool msm_separate_gpu_kms_components(void)
 {
-	if (msm_count_gpus() == 0)
+	if (msm_count_gpus(NULL) == 0)
 		return true;
 
 	switch (separate_gpu_kms) {
@@ -1105,6 +1107,18 @@ static int add_gpu_components(struct device *dev,
 	if (!np || !msm_gpu_node_present(np))
 		return 0;
 
+	unsigned disp_idx = msm_count_mdss(dev->of_node) + msm_count_mdp4(dev->of_node);
+	unsigned gpu_idx = msm_count_gpus(gpu_np);
+
+	pr_err("disp_idx=%u, gpu_idx=%u\n", disp_idx, gpu_idx);
+
+	/*
+	 * If we have multiple GPUs, we should match the N'th GPU with the
+	 * N'th DPU.
+	 */
+	if (disp_idx && (disp_idx != gpu_idx))
+		return 0;
+
 	drm_of_component_match_add(dev, matchptr, component_compare_of, np);
 
 	struct device_node *gmu_np __free(device_node) = of_parse_phandle(np, "qcom,gmu", 0);
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index b65702ac0140..63d9ded69bb7 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -394,11 +394,11 @@ static inline bool msm_dp_wide_bus_available(const struct msm_dp *dp_display)
 #ifdef CONFIG_DRM_MSM_MDP4
 void msm_mdp4_register(void);
 void msm_mdp4_unregister(void);
-int msm_count_mdp4(void);
+int msm_count_mdp4(struct device_node *target_np);
 #else
 static inline void msm_mdp4_register(void) {}
 static inline void msm_mdp4_unregister(void) {}
-static inline int msm_count_mdp4(void) { return 0; }
+static inline int msm_count_mdp4(struct device_node *target_np) { return 0; }
 #endif
 
 #ifdef CONFIG_DRM_MSM_MDP5
@@ -420,11 +420,11 @@ static inline void msm_dpu_unregister(void) {}
 #ifdef CONFIG_DRM_MSM_MDSS
 void msm_mdss_register(void);
 void msm_mdss_unregister(void);
-int msm_count_mdss(void);
+int msm_count_mdss(struct device_node *target_np);
 #else
 static inline void msm_mdss_register(void) {}
 static inline void msm_mdss_unregister(void) {}
-static inline int msm_count_mdss(void) { return 0; }
+static inline int msm_count_mdss(struct device_node *target_np) { return 0; }
 #endif
 
 #ifdef CONFIG_DEBUG_FS
diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index fb0261ae9c78..a320345a5736 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -77,14 +77,17 @@ static int msm_mdss_parse_data_bus_icc_path(struct device *dev,
 
 static const struct of_device_id mdss_dt_match[];
 
-int msm_count_mdss(void)
+int msm_count_mdss(struct device_node *target_np)
 {
 	struct device_node *np;
 	int count = 0;
 
 	for_each_matching_node(np, mdss_dt_match) {
-		if (of_device_is_available(np))
+		if (of_device_is_available(np)) {
 			count++;
+			if (target_np == np)
+				return count;
+		}
 	}
 
 	return count;
-- 
2.56.1

