Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B64606A68E
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FlWsPsv8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cqMTTHTy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4B6210F379;
	Mon, 21 Dec 2026 09:15:07 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C399610F45A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:51 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pBhb1846826
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=; b=FlWsPsv8u4jXmutK
 GaDLSeMzuKANxonK51B7Rhgxb+IBZj2AQxasHpVJ5MMXaBoqAWphODpZDNq/KSqi
 B6nRscnm5k7CPDM6xAvhSRr8bb1wXlDeERL68vMAkqhGlczVXaz2MRTco7fRH6xU
 n5NFVZOjW8Z2jGRD2Zg/aH4f9XK6dYCC7ylH9JhteTZ9azNmoNWKQSqOk+QTOzqH
 hl83SdOc156lSlcdWciZ9GWYWn34PGc7LI6C5kKJsPfQyz44WiirVHvXdR2ceDlf
 l9v9Ij2uUVBs4THZVJK18iOKhiva3WZRM1z7IH6GNRo3LwWUT9rxc1wFeIiKOPT9
 uVsIow==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8hk9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:51 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8f23cefc9deso1481801b3a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844491; x=1798449291;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
 b=cqMTTHTylUqHu62aan9LxWexf8ecapaY/ZPQFOBAPn5AE8uEND7mzEQb+if809jEm5
 Z3vt7++sUKqznIAZOFVdPLipnITQe3efYKImtRSZ9q2z2Bgywdxne/q30ZCOMLhc8a8A
 55uKevwuyylz6yHzBb1Bkp8ucgnh6U5J7MrVgQ5H+AnPeZawRIFcfLQdlmjX9GUAudNQ
 99ej7eBmc/QA+vatPDfingnDr5cGRWEty2w8Fp22Z91O3BAAaKZ6p0V3NOTQMqtILHJ+
 PJoZFMfx9FB7g0ve5SlHV4K3BkXWMoiVMS9+EEZ3O/Jk9q3o+yuzrOimySYUbHfydYwP
 y+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844491; x=1798449291;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nf/H5YmlqTa0cIsj88yZbrbP+R73Ff5ESbsRPLa6pXo=;
 b=PdASEJvGaUbESew+yGEYyXC/RQvtSlce8f2IE9G+Dk0IaN6jytWN2ndyt4Bzkt8D9K
 9szSEKmCzmowPl8FgDUVxAyaDm/BDPEV1d1UirVHrCId/O1LhfZmeowORjoyl6lp1dWz
 rjG0ipmV47TnH+lTVOEcAqd+RycVVVVGT45Z/jtLa9kPybAZf3H8zI2D3pt9mtu3GEPu
 qaWNL6MjPhY9RuTplT6ZhOM9mcAzXOJZcypCwSYIMVRv2cNd61cYeYsp/5mj1d3a4PqC
 b+30x+tLV75iDaSG7P6zw4L20DoyP8ZnoRossrZmM1OhO6z3PQFLdCmTSnlAfaB6b8q5
 WPQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/4pXLAmNaR8s3KrFzXY+kbM5A7yhZoaN2IEVkvPlkCJRbL0t1766YYmt12cPQTSZsxGD0uSz+r9A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCPfIlUXsQC/eqBCSURutX9vR8kE8v6N7F7zK4ff2UpGzZhiY/
 IrgCzJ7umkdftcWl3+ZuovB1wD8N9xUL8rkfVSHVkuZv1+uylS58CpoVAKjww693/Xwd1d9cOzF
 UzJw50KPKkWgVoYh+kuTb4QLBWpnUB7tuWgBSoWEhQRaOEzNtO5qob4pl9spGklYh/PtHwG8=
X-Gm-Gg: AZFdTZdWWsAQn19N+nYG6Gqv18HYd9kUc8y3ZkXv+xSwQ4Fo+8W5ffbv9CaIdMFRqJb
 dwBJZBUB3JpHsx0KMEoy3qgeQOBDN6d1FZexejam0KAKlXrF9g3W6phDJNWSXkNVXzIzvJBs4d/
 zZIVYkbY+GUiuVcfqdopzxQNE8Wwb7Y1MkkzuxqVbLXn2Lz4/gwgr82/qb8fgvCp9pnSvIkfAMT
 P3QIqP4vQjN4nBbdg9oi3xj1XtrtJHD7tsOSgpggxk/21vqkfcy8ATZB7bOfaep4qdCLvyLMDTf
 w/YSK8UYST9ZMCSiVex1f5ydePj38fbgKrJVHef7fyl6ysKCACHRpZyeYxh0zBoBOxonJ8RC4lY
 Wx6BOPaqzNRfbnt0ACQBl3LAgo8pFuXFk3loDKyc3wVyc9QlZ4g4O+PQok2nopPXgf5wNU4KRLg
 nZKRwGY4G9iA9cAf48pufuI1UzJgM/rrRWcXXA
X-Received: by 2002:aa7:8893:0:b0:8df:fc99:5018 with SMTP id
 d2e1a72fcca58-8f245ed11c0mr3398399b3a.1.1797844490560; 
 Mon, 21 Dec 2026 01:14:50 -0800 (PST)
X-Received: by 2002:aa7:8893:0:b0:8df:fc99:5018 with SMTP id
 d2e1a72fcca58-8f245ed11c0mr3398385b3a.1.1797844490094; 
 Mon, 21 Dec 2026 01:14:50 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:49 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH v3 7/9] drm/msm/a6xx: free the preemption buffers on destroy
Date: Mon, 21 Dec 2026 17:11:35 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-7-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX9SF2HqKPlXqh
 DJaPMf/TW5UuzPLALIAsSFTE6OBL87UeUo6fL2bM5lqpjLAqyTVf84vEQSGCRto8ZH/bbgH+6ld
 OjQ2IfWhVp0fSm2tEheB97ac2aW22Ws=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX87DncBXIfr8s
 8FvK1+hLCmuyuNxoxc5BWayoUitR6dGhLsHCW39dUcmGiWiQTcgorQS0KPfrwT/lKGCaz0/YcuD
 cU2Y0Zm748M0vzWbMa0WLZe8iSp6AP9t2fg8UvELkE4uyoctBfDMxoM3YmbAjn8hVrX/UJXkFPt
 A1+bfL8ryxI9l8UYgSwunDuMAvSPiN6K53H0t3T/9q5st8YktbQrMCVUi2UIhrabuHOhIaC1jui
 zQIKnwfJLrLNKepX1W8TV/cN+1mLC8fXnTylGeefCo8N4VMP57fIx1Wj/o4iqp197j2z2AV0sew
 UbROxE1IBUiZznK+vHPnKgA/GCHE5vdW4RJs2BEaGDfJH8R8WVrg8YDueEg9ppyj6GW/V9xJ3sl
 pm74cv2rEI+UqP+l/w6NyX6k868ycZw0TZSxSVqoAPUCV/jvvj1t52g+vHU6HuXos0TCrGWoXWS
 aG6DcxUzpqx1L5raVKQ==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ee0b cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PaBSGzieb3p4zXbFfIEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: bdezjsZCa30eL3Qb-3WH0uEVQKFvdQ74
X-Proofpoint-GUID: bdezjsZCa30eL3Qb-3WH0uEVQKFvdQ74
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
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

a6xx_destroy() never calls a6xx_preempt_fini(), which only frees
preempt_bo[] anyway. The leaked BOs keep gpu->vm alive, so its SMMU
context bank is never released and the next bind of the GPU fails:

  failed to bind 3d00000.gpu (ops a3xx_ops [msm]): -28

Free preempt_smmu_bo[] and preempt_postamble_bo in a6xx_preempt_fini()
as well, and call it from a6xx_destroy() next to the other BOs. Clear
the pointers so that the call from the a6xx_preempt_init() failure path
followed by the one from destroy does not put the BOs twice.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 2 ++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 9 ++++++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index 6dc8a36d7048..386913a6cbab 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2396,6 +2396,8 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	a6xx_ucode_unload(gpu);
 
+	a6xx_preempt_fini(gpu);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	adreno_gpu_cleanup(adreno_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index 1ce224a347cc..180a1bef4258 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -368,8 +368,15 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	int i;
 
-	for (i = 0; i < gpu->nr_rings; i++)
+	for (i = 0; i < gpu->nr_rings; i++) {
 		msm_gem_kernel_put(a6xx_gpu->preempt_bo[i], gpu->vm);
+		a6xx_gpu->preempt_bo[i] = NULL;
+		msm_gem_kernel_put(a6xx_gpu->preempt_smmu_bo[i], gpu->vm);
+		a6xx_gpu->preempt_smmu_bo[i] = NULL;
+	}
+
+	msm_gem_kernel_put(a6xx_gpu->preempt_postamble_bo, gpu->vm);
+	a6xx_gpu->preempt_postamble_bo = NULL;
 }
 
 void a6xx_preempt_init(struct msm_gpu *gpu)

-- 
2.43.0
