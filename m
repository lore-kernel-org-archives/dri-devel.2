Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744DB606A685
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=koVKvY8j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N9yEcXDg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5F2010F272;
	Mon, 21 Dec 2026 09:14:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83BAD10F154
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:15 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pTYh4038497
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=; b=koVKvY8jR0dt8rYT
 pmZoVHU05mUnbCIkKrY77yPN2WBEfypJTaxphFZayMg0MxzLmdI5CZSUhWPOqmMh
 Rd2NPkPArxCPsWJSGozN6eP/dq2R1dz/tLtcW9A27bdUYEqtQUw3lqrXRD2liAZZ
 yIHniZmYRf5VJWnQdF2fviganGBJ4ttemRq+Baa6yjrpQ/efVTCDXcnJhwTT1HCu
 CaVhdm0LT5HovSjR7aTWV0IjRaWbumQ7h8HhALQ8/Dw75RCCjxGsnf5x2Fz5kM/0
 mAhe9eCTjvMJdCUvqcyTaT/1NZ2RY0RT7zmStD6n/5X49dpsvtwkd83egEXfqaDL
 xAS4EA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5cus-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:14 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8bfe396acb4so2525710b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844454; x=1798449254;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
 b=N9yEcXDgfycBDGMorWIXa6IKLWVk8hBQuhBFIlYbeV8bRgLdznLmYspyDRnyiAbc5X
 VE+JWmoJzHbT5z9xPAtawkrE39MI9xgUtDbBS8suNxASdLN2AayKd/VyUk2pXzIdoIrY
 N/iV+T8lgHJXizG/615G3Ol0DOhks8PRkekvTt4IAR9GRvlldLJ7hQl25brEw9I0aSGz
 KjWt1/7YvbxGnhjVNJkgNN7lS8+91EpEQFxX6a3/f68inW9N9SMXQxvImWNwBznAWnaa
 G4lqL7qOJpjBAsIJca5w4094mylX7p++O9Y7LlguGVcCBhdoGZkDtxkKbkFwJ7KP9zvY
 KRsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844454; x=1798449254;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RBWBOzi1Y/nWR2ngS6/xOGc6XoL5xpzJlNgl/10zTmQ=;
 b=2CJ94IYqMSNUYTOogBAg0Hsjj5pT4pTnl1Fs641KDMr39HsIkwNUE1OmlQp7j+DYNn
 SuNHf+uJDSDCLuuBfH8lxQti/shMsja7EyxHlZt+rG0B4gxEZ50nLQWdq81Vz1mf02pZ
 0iHf1bRLmdbs8Vyh220lSctMkT9ot2e5F/WcljsN5wo0KJWpvReka4aXeoonx1V/i83D
 WF2giwKVrQHKAr6QruRoS5G3/sKL1U1kgSQiex045T4+z4hFkvhmvrfbwSR8nvZGOjAa
 wfpa9TMQemCKjyCcullnwTOcJMgCQ3d0qo6avkJyZb/IXE73LXE/7L9hm5VLYP20uqtG
 JL7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEY/RRWySiSAqACZKOn16/zl/IRMB+lcTlqgpO+CfUI9PT2egeag1x5Tq4XsqFOdHgK4CQffVDZZcs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0YONmCgdqNtD9eWE68jxJ3L9klD8gUWTWfJRPb1cVjPRXBnhB
 LHci+qYZ82V8kLY+b5CXFPGfnZbH9YAoI3UMgW1JiNKHm2HNdBFFCN5RLVnW10CdWZlfPB9izWI
 XkWKCdQP2ymgV1mvH6mOzYilc9GT/uwZrzYf1/sCcvF/7CBxC17trIRRsYineH901e5D/JUU=
X-Gm-Gg: AZFdTZea+CiLLGihf88oA7FYeYUX5K4u+lhpylNfJjw7Xo2pULAXtNocgB+5RgI1+FH
 Op3mibaDiGh7ZvXZgYJcf4fbXqJhyqBMnFXb0JJJk8JeffeVwOuB1lBTGBP1WwoiMhqCEK7RK43
 zTEn/3gQoswVue3RABZM9hBqmgYunkNsq3mHSi8yGzw8hMCFsgU3BuAlZQyUCTvykoqu4fu/y+b
 /3am4lRgr34POllss6pehY9EhUPU8SFoh4fW/dcsIA3h6+yK+ks0sO2PGEtXXCOuVRa3pN92oL6
 v3bWrb2+gMAUQEFhz+VTZHHQ8WzF5bNk6zWVXiSTgf0XAIUngjwwUNpttFihH6axx0KVG4g89sX
 vmImAvC9uWb8mntJV3YUyPk4oBzIML915OkQgTc2e/tx0M/B+v9sJh2KH+H5vtQ8qK/2UNS42yK
 Dm5RMaJwTL7ne57OsbIdkEy1uj1ejC6BCECFhr
X-Received: by 2002:a17:90b:510c:b0:3b5:4f49:b828 with SMTP id
 98e67ed59e1d1-3b9b6a8cc80mr5089147a91.67.1797844454283; 
 Mon, 21 Dec 2026 01:14:14 -0800 (PST)
X-Received: by 2002:a17:90b:510c:b0:3b5:4f49:b828 with SMTP id
 98e67ed59e1d1-3b9b6a8cc80mr5089116a91.67.1797844453747; 
 Mon, 21 Dec 2026 01:14:13 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:13 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 1/9] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Date: Mon, 21 Dec 2026 17:11:29 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-1-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3/nlbuVbyAYs
 Wh7XC370M/SHohaJFLZMl+dawOHnVEVa4YAyDwyadXRBspEaujdJpiSXGoxHYqfyBMCdyGyjOq9
 Q7l5g9GUSWpu9mKTNdzKY6GdH9YqNV4=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28ede7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Qd0XN51EstydY5QVziAA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: YjN6Wyz6jAAVWdKbxQL2ffc9K-TtvpCl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0d/MNGJvPXhc
 y5w+Q71cVBaX4C+HoCd0S/+4olnOkc287paFDRHQcQPQdo2v5OJqZaiDAF9o1j3IRU9W0+f9l5m
 3TnTGDuNJiGnH4XA0kvyvDwSZLOerPQP7Q1sFoUpe7QWDgtzd4qIliYbsGHu3MNoeKUDmgLNfx8
 kamYPJsb0UmlWK3mbjUeP6rBGFLkaXIckFAN2ul5JB/ufBAohowXYW2zT7rfQT10qMn2Ot1ZSv/
 RkzIhelh9Tp4MkVHXWgDsT02o1RSe15YWbRrRoBEfv9uXE4kITUP2UIgNgiqZqRbq3sGFDePzjq
 xCphwOY/VfomG4mGPjpf4vZZJuaLshQWHszz/5BDM/B5vqnLMi1l6RjkIhNrkrQfyW+S25n2qAE
 HHDc9Ml649sesN45AydHXpYjul5N7J0K/cHoVWQaF/IoSdO0xU3Kqkmn29UYwOe3Ckki5Iu4ntJ
 fWmuE2eTECM8u3Oq9QA==
X-Proofpoint-GUID: YjN6Wyz6jAAVWdKbxQL2ffc9K-TtvpCl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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

Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
eDP probe()") the eDP AUX bus is populated at probe time with
devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
depopulates it. The panel is freed while dp->next_bridge still points at
it, and the first connector probe after a rebind crashes:

  Unable to handle kernel paging request at virtual address
  0000000800000000
  Workqueue: events output_poll_execute
   panel_edp_get_modes+0x1b8/0x480 [panel_edp]

Drop the depopulate and leave it to the devm action. That action runs
after .remove, while the panel removal may still do AUX transfers and
runtime resumes the DP device. So keep what those paths use until
devres runs: drop msm_dp_aux_put() and let devres free the AUX structure
and its mutex, and stop clearing drvdata in .remove, which the runtime
PM callbacks need. The driver core clears drvdata after devres anyway.

Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_aux.c     | 20 +++++---------------
 drivers/gpu/drm/msm/dp/dp_aux.h     |  1 -
 drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++---------------
 3 files changed, 11 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_aux.c
index f46d96b0e4b3..155e844110e4 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.c
+++ b/drivers/gpu/drm/msm/dp/dp_aux.c
@@ -5,6 +5,7 @@
 
 #include <linux/delay.h>
 #include <linux/iopoll.h>
+#include <linux/mutex.h>
 #include <linux/phy/phy.h>
 #include <drm/drm_print.h>
 
@@ -692,6 +693,7 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      void __iomem *aux_base)
 {
 	struct msm_dp_aux_private *aux;
+	int ret;
 
 	aux = devm_kzalloc_obj(dev, *aux);
 	if (!aux)
@@ -700,7 +702,9 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 	init_completion(&aux->comp);
 	aux->cmd_busy = false;
 	aux->is_edp = is_edp;
-	mutex_init(&aux->mutex);
+	ret = devm_mutex_init(dev, &aux->mutex);
+	if (ret)
+		return ERR_PTR(ret);
 
 	aux->dev = dev;
 	aux->phy = phy;
@@ -720,17 +724,3 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 
 	return &aux->msm_dp_aux;
 }
-
-void msm_dp_aux_put(struct drm_dp_aux *msm_dp_aux)
-{
-	struct msm_dp_aux_private *aux;
-
-	if (!msm_dp_aux)
-		return;
-
-	aux = container_of(msm_dp_aux, struct msm_dp_aux_private, msm_dp_aux);
-
-	mutex_destroy(&aux->mutex);
-
-	devm_kfree(aux->dev, aux);
-}
diff --git a/drivers/gpu/drm/msm/dp/dp_aux.h b/drivers/gpu/drm/msm/dp/dp_aux.h
index 4be02e8b4d0b..d6b29934d731 100644
--- a/drivers/gpu/drm/msm/dp/dp_aux.h
+++ b/drivers/gpu/drm/msm/dp/dp_aux.h
@@ -28,6 +28,5 @@ struct drm_dp_aux *msm_dp_aux_get(struct device *dev,
 			      struct phy *phy,
 			      bool is_edp,
 			      void __iomem *aux_base);
-void msm_dp_aux_put(struct drm_dp_aux *aux);
 
 #endif /*__DP_AUX_H_*/
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 3493cffb989a..aaabb953fdad 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
 	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
 	struct msm_drm_private *priv = msm_drm_get_priv(master);
 
-	of_dp_aux_depopulate_bus(dp->aux);
-
 	msm_dp_aux_unregister(dp->aux);
 	dp->drm_dev = NULL;
 	dp->aux->drm_dev = NULL;
@@ -552,7 +550,6 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 static void msm_dp_display_deinit_sub_modules(struct msm_dp_display_private *dp)
 {
 	msm_dp_audio_put(dp->audio);
-	msm_dp_aux_put(dp->aux);
 }
 
 static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
@@ -569,7 +566,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 			      dp->msm_dp_display.is_edp ? PHY_SUBMODE_EDP : PHY_SUBMODE_DP);
 	if (rc) {
 		DRM_ERROR("failed to set phy submode, rc = %d\n", rc);
-		goto error;
+		return rc;
 	}
 
 	dp->aux = msm_dp_aux_get(dev, phy, dp->msm_dp_display.is_edp, dp->aux_base);
@@ -577,7 +574,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->aux);
 		DRM_ERROR("failed to initialize aux, rc = %d\n", rc);
 		dp->aux = NULL;
-		goto error;
+		return rc;
 	}
 
 	dp->link = msm_dp_link_get(dev, dp->aux);
@@ -585,7 +582,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->link);
 		DRM_ERROR("failed to initialize link, rc = %d\n", rc);
 		dp->link = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->panel = msm_dp_panel_get(dev, dp->aux, dp->link, dp->link_base,
@@ -594,7 +591,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->panel);
 		DRM_ERROR("failed to initialize panel, rc = %d\n", rc);
 		dp->panel = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->ctrl = msm_dp_ctrl_get(dev, dp->link, dp->aux,
@@ -604,7 +601,7 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->ctrl);
 		DRM_ERROR("failed to initialize ctrl, rc = %d\n", rc);
 		dp->ctrl = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	dp->audio = msm_dp_audio_get(dp->msm_dp_display.pdev, dp->link_base);
@@ -612,15 +609,10 @@ static int msm_dp_init_sub_modules(struct msm_dp_display_private *dp)
 		rc = PTR_ERR(dp->audio);
 		pr_err("failed to initialize audio, rc = %d\n", rc);
 		dp->audio = NULL;
-		goto error_link;
+		return rc;
 	}
 
 	return rc;
-
-error_link:
-	msm_dp_aux_put(dp->aux);
-error:
-	return rc;
 }
 
 static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
@@ -1384,7 +1376,6 @@ static void msm_dp_display_remove(struct platform_device *pdev)
 
 	component_del(&pdev->dev, &msm_dp_display_comp_ops);
 	msm_dp_display_deinit_sub_modules(dp);
-	platform_set_drvdata(pdev, NULL);
 }
 
 static int msm_dp_pm_runtime_suspend(struct device *dev)

-- 
2.43.0
