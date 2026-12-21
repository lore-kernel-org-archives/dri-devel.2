Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8ECE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jyoWbhFw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgdvYHMR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 246A110F34C;
	Mon, 21 Dec 2026 09:15:18 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C90E610F25A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:57 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pVb04038511
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=; b=jyoWbhFwfITzvlm0
 CNVNnhJ1wo2orqU2fmwlpPG4yCA8CE1VtIWCDfX/LfcVp1VM35zDvG8K951I6EvE
 fgX4gZuTFNjqhf5CqVqGNXbsWWoKY5KNYiCkWV+9KI48CyIlzJWSTKaymlP48/pa
 hZRrIFb+B8Xtg4vzapPHQoH0obAghCZ+ckqUAOKnQnMvqETHK1sSHQpSeOlyvYWa
 2GNuPAZ/CAdspNPfXxafCyS3mfJ8sRB+mgwbYGchpzBmka0yjPf5dEWru86azJOc
 s4tUQoieqJGg8gLlFU6Jrd9FEu91F5M1VmiN453Gt23tUvjGCavEEYLzrKb1nwRW
 4uXaew==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k5d00-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:57 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f72c98ec39so6265505ad.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844497; x=1798449297;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=;
 b=QgdvYHMRC06+qpxUumII3niKxwiO7xKcvT+zzprz//+9dndPYUopAG0sk1pcKgWJiP
 e19j9HaKnxJtHYhMYfMOMXZ7jE6SO4s2VIhhRJyC4Kf//FuHRMkNNWKcRbQeVThTqWST
 VntWK/YosX/+3940LYXLUFd7/Zoo5U0vdUHUyyomJvapgNISGg9sYlIoB8gYDHZouR+W
 5YRWW1VawWi8hkowtGyQtWcgKHre14dTjBHdRsHMCLCl/4Fv733LFuL9QTkZ1J0Vk4fV
 tcdhTLRsq6d+ygzZ2CDPhhOAhdIadoCxzf+qb35hGs6nM2u1EA3OPDN0OsXlirJti+Wx
 boYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844497; x=1798449297;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9tD/y+H+EMkxT6M8OsjaIEiAKH8DpEvyjhiH4MCBMQs=;
 b=w/6sX8zXIx84KdxlMSoY6Vnm/tSmkR+mNNe+kGF6ZC/iP5Hvqv4qWQuwlYIbesAtuq
 SDs9ytMZEGMeOA2voivyKZ6Fla7l697wEIky7qdyRGM1TKPeyZ/5chp/7u4UsDJ00qWG
 tMsoTUKR7pmGBVmEAGLc6oJGr50bn8mpJdXdDkSXGYNqJqgOjAZmNdxqV0VM10ZJxBNC
 V9QEElZ33PGJn1pOP/WPuAc/RRmosmMRK5iAxLBRCM1Ar3rQaOnWJMwV4WsOfmE5B6aB
 0O21q6D773MuTNx/xRJa9INqvaPKqx7g+gdsnevWeQaxDRuvPQg2GAlaENHYglV4hkzX
 5ypA==
X-Forwarded-Encrypted: i=1;
 AL+hErHAuJm131YoKczYu/9JxLsPCnopy1sG5IBzj1QqYDcsu8D4hbFszZmnRv6x6sGaV6HAaN3DYzlJb3c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHOPZu+qrx+dcuvg3o5Nci+Dz9BcVTwt79GhIUfr0Ys+jFnfOF7
 QFuAFFHEOtm0EZ2xzIHZIYga271bFde6DVgKAWnokuFveUEVtrfEnDgf+Kz+sBT16U13w8SipdE
 /fiIRbICuOBa8xoikOerO8nTVjDgXWFfvs21uLH1+nDtCINgReIjT2SkWzFcMN1WrwfGIF+k=
X-Gm-Gg: AZFdTZef9WrdbNe17PJoDwKTwSbO6SWnBe4qn1feMCP7GcWCdorCmp5SjMY3RuTKfGh
 BEhJiubIe+fyJyDxI6nOxolmb3a0CYPC4AFe6FFD0pNHeumrEfaVK+kS4zxmttHHyizbtOnjBlv
 Vv3k1RDHDmW799raa0y1V2qiCSe/lq7a9Go5Rj4eBW16yr8QdpBIDyQ7mdoISF52ogN2TPj/fwv
 U2eWWB/PTyhs+tn7B2d3LORzgOlM5ExEttAvQsIkq7hbTDXnxZIh/eUziDGOOws1prll3VwPEym
 BtUsL29yEJ9g9Q7eQSQZgNxGrKoliVO+DcLofYENWVmkDTdPe7qjCTOEwEAdaTOqYjQwJozFaHU
 N1kLY4TxxoIoseSZNUjTllGOC3rRTOcD1yGfdiv/xCkpFIRW/zY2DWjI3OR9uL8rzO1BrjILGZX
 /pO2rS75e/wh8PF36QCNpdofu8a0r1IjK3oUIn
X-Received: by 2002:a17:902:ea01:b0:2f1:9311:2da5 with SMTP id
 d9443c01a7336-2f590f21d80mr52808375ad.45.1797844496441; 
 Mon, 21 Dec 2026 01:14:56 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2f1:9311:2da5 with SMTP id
 d9443c01a7336-2f590f21d80mr52808105ad.45.1797844495941; 
 Mon, 21 Dec 2026 01:14:55 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:55 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on destroy
Date: Mon, 21 Dec 2026 17:11:36 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX2wcMX0WVsu16
 dslTCk65tWPZ7t4Wf4d10PeL0DS+nyVuBZ+MX2x9s6qwL86jjKAA6Jug0aiCZauO2zvM9uuGDlZ
 rX4jdE7aVAzd9mREpcdAbqSV1UXFmEo=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28ee11 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=2aEz2wFtjhfY9F7XtvgA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: qKODr0-HRQDaCZ_x7JaXZPCBqjjYfjNX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX0AyJ3MXtoLqw
 YQrX0LphVtlh3BIsULUkzrHV44EcwnhizjLaGd3ChVVfFS2P0j3nRtmSl9WvVi/lpmBXkRrNxCU
 0wE9qahUHjdYqJ9rnktzK9uCWevmX5tFCh2mZ1HQMr5VguGhkymnIRIrgmPV8c9So48sTlhjjq4
 xHLpLtllCKg5g2c2FzyoyZ0lWQJfa0WDIKDxJYXamIv6NB0xbFfiV2fWiI2ehImykuaJ79RGQAj
 DvDjXxA4Ii1ptTTXVeZVE5HeKMVkxlBlrSP0wyipz+iLaf+Csg97ITyW9eit5tauzRH0vYHlAJ6
 E1Qhq+vjhwqW2+pxYg6zh413MOmAQ/GCjKmUsrn0Z2wRDhosWrl4CiPFjiXMQyYu1/SdYSwrUcA
 6QbIk5HKTBzzcGtkoZMctV2SNT5/WGB12BX/2ezAH30fO45JBNp5CqAIEAS1TKi3mcTI/840ONm
 oiWalij3A+1oXSDhcRQ==
X-Proofpoint-GUID: qKODr0-HRQDaCZ_x7JaXZPCBqjjYfjNX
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

a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
(CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
buffers of the new instance are empty, so the first GPU open after a
rebind fails:

  *ERROR* GMU firmware initialization timed out
  *ERROR* Couldn't power up the GPU: -110

Clear the flag when the GMU is destroyed, so that the next instance
starts with a cold boot like after power-on. Skip the GMU wrapper and
RGMU, which have no GMU firmware and never use the flag.

Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 48f61b62b58a..ceadf6ada462 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2167,6 +2167,31 @@ void a6xx_gmu_ifpc_update(struct msm_gpu *gpu)
 	}
 }
 
+static void a6xx_gmu_clear_tcm_retention(struct a6xx_gpu *a6xx_gpu)
+{
+	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
+	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(gmu->dev);
+	if (ret)
+		goto out;
+
+	ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
+	if (!ret) {
+		if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
+			a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
+		else
+			gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 0);
+		clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
+	}
+
+	pm_runtime_put_sync(gmu->dev);
+out:
+	if (ret)
+		dev_warn(gmu->dev, "failed to clear the TCM retention: %d\n", ret);
+}
+
 static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 {
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
@@ -2182,6 +2207,10 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 
 	mutex_unlock(&gmu->lock);
 
+	if (!adreno_has_gmu_wrapper(adreno_gpu) &&
+	    !adreno_has_rgmu(adreno_gpu))
+		a6xx_gmu_clear_tcm_retention(a6xx_gpu);
+
 	pm_runtime_force_suspend(gmu->dev);
 
 	/*

-- 
2.43.0
