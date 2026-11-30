Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6839F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JhJCi2GQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDDNng9j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBA7710E86E;
	Mon, 30 Nov 2026 06:58:12 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C283710E85B
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:48 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GLZ22039619
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=; b=JhJCi2GQ/Jx3giDP
 BXMbM2/WDigdzR3r9zBSDdQcMm2FzJVzw4JeDUQI1ZKQ5UzhRf2lJLt3Dyt+/X6p
 UukkO+d9FW4fJhjlJbJIzIXSwairGqy1+kjCUnN8dSJk/6iYvY33t9wW8VDrqzw7
 nmoxWYDZAwKd965LnIeR5TLVkkBHlTCNSmjy6YYGK4T3dcQyjM/Ydap8kpROmOXW
 nMC93N3Fc0bjdWeDVayOUmdQxfkNhDqG5HyC/4vmHfXG2Esjz34mHt3riyn2whn+
 xtxdCnCffntU9+oJEPxyosvD503jUGELLeF1Snm/KoWw+uU194TF3njOGkOkVZZp
 iaiiPA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurbhk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:48 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f053f95aadso88582985ad.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021868; x=1796626668;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=;
 b=XDDNng9jBh25HboMcrvOHoYFILORBqrO/3g+yDyFQoCyyz7iK7YhV+J3yJylL9eTrj
 Yh0HqlUsHK78++itSlcc8ioHc3z8B1pjQBSSwdy9OYPM/GQAOnOc27hmobQZ8v4Ufujp
 UHly4OBzKvjgoVzurZRfJ0g4El9fbEfRq84l3ADTFJzRUeQD5j+oNpvSTdaRXE1aI+wT
 Q9Nxgg1A1ONHCSW5iNtqSENsIhyLM7PoPK9+qnlAl/3tQXP1RlsAPtTM949QVtBEvuLq
 dr1fRXrJUNDGdeXovfy9J0K5ospKM72CC36cZl8cZcWrPUhPyxi2wdHN47tiJ4c4iezS
 zYRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021868; x=1796626668;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K89sP3ueSsfLiHvFgCFA04yV2GAjKf0RXvbMMZRhZe0=;
 b=LRIRdrVX2xy9/U4QADQOh35VQgYlxBqDrvdwPm2E2h2AL6LtOa0Jg6g3vu7BuH3xDa
 QV9QZjlorRrHr4XayndwY3hWdFoZL2ho4oUr8VPsc3CMjRRVw0ZgA31aVgGV3kaYjefr
 KuZyyBuw3/zt9tm4JyRMvTpFiqiZM6XEo1lbKnVgEyUfBH36iXpl31opUyZKWT+BdHWG
 bD7zjVO9QglXDgKAJ+hsr44nxp2rWiI5CHxu/tNgA2aN6qK+MWgA0BB4l+cx+rofT0xi
 qJXIi427/qZ9dO6J7RtfJi6fM8JaFTO5Jt8h08H1AL10es7eYyYgpBK6fuzt28SfgKOV
 b8JQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFCZX5+wv5QHRNrtbscJVeRhQiM2yMyQsILu/j3IaIazsbqXNcfJolr3zKM7E0WL6wxJz+WsIUu4Og=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9SlbtxBDi47ZvqRLQCaiRbCyn1nRTaKBEHtupwyNsQEH2e0cn8
 N5U54lb1topSJ2K27RtHIDhE5AfK/IET7jiTSQYLGPcvDvEqk0wBOQoTYiLFY2EvKw6CF3QwlnH
 vo4/d0xvTniPsr3VGpZ+D3CW/gfA++S6asg0ccchUdtcec+LENA3raliKhhPyYNejL3uAqrs=
X-Gm-Gg: AZFdTZfAIih0LhJsjFvUwRF0Fhgqtly9wNtlCCHSpl0VolC4Qrj+8CnPwjEeWkZZUI3
 zMKjCuJ9hFel43SFKtygAhI3/qFjAJ1415waUW3oTztNbonAGjZPoJtUgO5mBv5liR3caKNMfB2
 ZrkIYthbU+81yWuAfgAs9twITVmMQauJn5IfdV90cxlb6/W8RYYChii+q+NgPYwOPFb3koqZsM2
 eApO6m3qHtiFUCIsPloaWWkMHYaFvhdftjotwJsdXrwCrjr0NwG0V1g5p2CUVXtBZK09Kl1jI+b
 4pzBvt+DxgKuY7AyLuAMd1le2nxq4B77OZN5rY7dASdRjUVfZhF8iy/Nsh5S+1Y4Og/mmYYHToa
 cYCJ0+gc3dS0MpkrC2wXy5M5OkzJMNSF1S2SMQ0owaFYFq5lc04+boLwiiEdFe/JOXTiIDsFinu
 72ocPeV/MBQ9pkotxlFLy5iMWg
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id
 98e67ed59e1d1-3b532db04c4mr10967062a91.22.1796021867641; 
 Sun, 29 Nov 2026 22:57:47 -0800 (PST)
X-Received: by 2002:a17:90b:534b:b0:3b5:32db:12b with SMTP id
 98e67ed59e1d1-3b532db04c4mr10967047a91.22.1796021867165; 
 Sun, 29 Nov 2026 22:57:47 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:46 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
 quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
 jordan@cosmicpenguin.net, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, antomani103@gmail.com, smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 9/9] drm/msm/a6xx: wake up a PDC left asleep by a previous GPU
 instance
Date: Mon, 30 Nov 2026 14:55:12 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-9-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: YFiaFOMdnJLZX0rjEISzQGyuuDaImrtJ
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d1e6c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7ajh9Y5gSY5_ENwTJqsA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX4a7EgiTnbPE4
 rrMSFwX4qJmyBGMmX7e1Cbwrf3BIT0Zw56lXI2gYsHGtJk5glvMlH2GukMq9TYY77KDV8eA/VGo
 lywoFSpxlahVWzKXYYTivdJqELmYv4gyJnVknoBSnReGcwPQATygMtmVe/8J+jpFqet6qwCgrPk
 tRaPrPjnl9rXScA2UVmF6myalFYVYO1+gNlGYrgWqPz7ZFjjTnOJ3sw1eAeJjy7PuTMIHlOu5TM
 ixiRHI4F/zTzI6aGRhGBxxq0k0SBEYNiDO5nxIk1PG0ajviUpgO0D4Lu6vl23wEHSa8l1cCSpRE
 ZAhUVMdyRsK3nssaAmcyMtR27XzGBW2CXeWuSEJg7MJvQ4PArMObKneTqTwRJor3fkDHeTnqbAu
 7YoEE+fhc7U1tjWR7/hrVWVuorLGIiBpXKGBESMm1Q36nazhIkw9OtSsQPBJOtYZm0OfMPg3d2O
 0D9AH8eZZJh4ymxUA/A==
X-Proofpoint-ORIG-GUID: YFiaFOMdnJLZX0rjEISzQGyuuDaImrtJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXx48co9yqsZ68
 c9DEg9kn1S61BPEFMUrQVQ5ku+cxbsXo5C9aMfRJcBUPF5fpSdZtOuabkg0a1+e5LJUUHi73qAp
 4ZDVQtYfaQJAcU91MEiggj1TQ1nSO1M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027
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

Since commit f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence") the
PDC is only woken up when GMU_STATUS_PDC_SLEEP is set, i.e. after this
instance put it to sleep. The PDC lives outside the GPU and stays
asleep across a GPU unbind/bind, while gmu->status of the new instance
starts out clear. The wake sequence is then skipped, the GMU cannot
reach RPMh and the first GPU open after a rebind fails:

  *ERROR* Message HFI_H2F_MSG_GX_BW_PERF_VOTE id 8 timed out waiting for
  response
  *ERROR* Timeout waiting for GMU OOB set GPU_SET: 0x0
  *ERROR* gpu hw init failed: -110

On the first GMU boot of an instance, set GMU_STATUS_PDC_SLEEP if the
RSC status reports the PDC asleep, using the same bit a6xx_rpmh_stop()
waits for, so that the wake sequence still only follows a sleep. Move
the bit selection into a helper shared with a6xx_rpmh_stop().

Fixes: f248d5d5159a ("drm/msm/a6xx: Fix PDC sleep sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index e6b8985c473b..8618887fb8be 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -623,6 +623,14 @@ static int a6xx_gmu_notify_slumber(struct a6xx_gmu *gmu)
 	return ret;
 }
 
+static u32 a6xx_rsc_sleep_mask(struct adreno_gpu *adreno_gpu)
+{
+	if (adreno_is_a840(adreno_gpu) || adreno_is_a850_family(adreno_gpu))
+		return BIT(30);
+
+	return BIT(16);
+}
+
 static int a6xx_rpmh_start(struct a6xx_gmu *gmu)
 {
 	int ret;
@@ -657,16 +665,13 @@ static void a6xx_rpmh_stop(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	u32 bitmask = BIT(16);
+	u32 bitmask = a6xx_rsc_sleep_mask(adreno_gpu);
 	int ret;
 	u32 val;
 
 	if (!test_and_clear_bit(GMU_STATUS_FW_START, &gmu->status))
 		return;
 
-	if (adreno_is_a840(adreno_gpu) || adreno_is_a850_family(adreno_gpu))
-		bitmask = BIT(30);
-
 	gmu_write(gmu, REG_A6XX_GMU_RSCC_CONTROL_REQ, 1);
 
 	ret = gmu_poll_timeout_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0,
@@ -980,6 +985,13 @@ static int a6xx_gmu_fw_start(struct a6xx_gmu *gmu, unsigned int state)
 	else if (!adreno_is_a8xx(adreno_gpu))
 		gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);
 
+	if (!gmu->fw_loaded &&
+	    (gmu_read_rscc(gmu, REG_A6XX_GPU_RSCC_RSC_STATUS0_DRV0) &
+	     a6xx_rsc_sleep_mask(adreno_gpu))) {
+		DRM_DEV_DEBUG_DRIVER(gmu->dev, "GPU RSC left asleep, waking it up\n");
+		set_bit(GMU_STATUS_PDC_SLEEP, &gmu->status);
+	}
+
 	ret = a6xx_rpmh_start(gmu);
 	if (ret)
 		return ret;

-- 
2.43.0
