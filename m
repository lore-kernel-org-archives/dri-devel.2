Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02499606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i4Khu8kC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJC+lvUZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61E4A10E7F5;
	Mon, 30 Nov 2026 06:57:43 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24B5410E64E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:28 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GZe81713997
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=; b=i4Khu8kCtJnhuKm2
 tNEBvME+oJVI3oL9ckf3jzwHJVibAfL7MJ0dQfL9KXQJ70xQdRAJSF8wcqZhCpg0
 ZIBvGzYjKvqELfT78rwoCyumDikVUzchJJeAgxz4GWkON2pEtV6RkLLUmUbO8cVj
 5/7Tj6lL/ra0t92zh3Q1hCooa40Q+e5a8f2rPvaL/kZNucE83hx4enj3wy78CGBH
 rmshbfeXmqbbW4Uds5nwFw0Y3Vo7apZcPAcB4Ujd9w1JhY+YV6gabkg25/H3itFc
 q6LIsnaE4bNHIB/AtQhJJTzF+Tj+lOSKnGOXPB5oLLgEtz9VIhv+Wz7UCT7+AZ3H
 M/EqKg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q63525f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b4092b645aso8660961a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021847; x=1796626647;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=;
 b=ZJC+lvUZx9+7qaHWvYQ68WV6uX1wcOS6N5zGLKwNt+GtrjyAxm4gD7A7ivUTDS3dhC
 24/d3xXPjrGrvpFUK1FV2SSkp+NxNFpTsdvSbZcOcIAL0lDZeQU60CRW8WCPAD5xiqT5
 UpZ1P7M9mnyLhX9PFQBxvGFNQiF7GS7OEM9qR0nQnn8YBOFi/boDCkOeZikPw2wRSHjd
 puY7qofkRL1ZVreq9AWGbBAFrybY4UbA5i8QARFwGRb1g+hapNX9xxZ3EdZgjIN7Bzln
 TWvSthiZhRF3OBz0AIOxVxPqz9w/9Bc/UOMeY6lUQooRLxM1BcgioXZ3wCFer15+OLoj
 12lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021847; x=1796626647;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Thc1b5aiuvcCQ8iFugcDGgU41gHgY5HswZ3x/GX5xqw=;
 b=Thfjk0yO9CS3JO65ZRWrvZQ+DnPGP5WZ/5K4+FE3bxl0F3MBGAbew9wPGtuNcUasCY
 24/nK1oBtc277r1C5U/SmZmsayoOZt2oiVZxkQXAQleCh5LeGO6h6TgfwMlXpJGvpDNu
 e9dlIAfiky0YhFlHO8Gic7YnzkfIQjqbFn4k4oj0RmKhFm9q/XzkEl7RO5DDXTs9b5OQ
 640ZGCVg1Pe/p1s/itTQElrOlemHlG/T+k44NGircET1lTEjldGYoovUpA2e0CMRqk/A
 R4OBCB8bzeZKoYN0kDdXENsBaDBPHL+p+CrgKml0LtUiztMxXE5+mVg9ZJHtg6wsnkB5
 RrjA==
X-Forwarded-Encrypted: i=1;
 AL+hErGKrTgEJaJ/3Hf4bb2AnwOn9mEbr/D+nvDy+r0LI+4kBXFZAD1yqu6FTXCMBWmAVO5/fsOq8KcdMr4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8jvwVhC67YpsEXsOMHRFhaRUR/dkYds+VorayT9x9eK5WLO2F3
 w2uEVDCD72MKRi6YilYuz0qblCuYWCpEDi3ggLTqBCIPQOAlevqz0DtYXvxwyHahMVXFudZVioI
 mC242aIMorFdxzVfL+9cJA0davYLGErsVkUlEGdY0nVPIS6HxrZ68XAMCmlT930h2SMeJXYE=
X-Gm-Gg: AZFdTZeQdt5MjD+8+aYoOrpGev1+HMnq/icYQKnUm/WAa4UhFL84pQxJhf9/9XmfkxO
 t5cITlQYOiM7WiabREYwBSzw3IcYMNHiXRBPCgpwMjEH7Cc0olrKCWU4Io8eikgry+4QLTBplq6
 mUy1FRIDcdi51Bvc9B5sNXAvaJVCOtCaM3j7AtjmxzKUdduTrMkhl5GTtcHeG6iDqkzeKYjbObL
 D17w48RfAlgoOCQOQ33WhpvBrj4YHoRD3r8CXxnKdDxMx5qbbJS6x+/JfyjJfxZ+hc8wM+bmrwB
 hkoDIlmT3aoyQFXN18Roo/ibGXekeQZiYfc4ZtQuhk/fMNq2qST1VKGR0rPK7Al+KrniPqQtnOt
 0xGOG+Er+ZAJqTk3+CsFUa60TvWwORz/URNc/Hpm7KPaHfTOc1Eg93Z+SZz6LYMyFfp6Eqw0PU9
 exQheM7QouErpc15SA69wmUHa+
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id
 98e67ed59e1d1-3b41c8dd1a2mr31944008a91.15.1796021846811; 
 Sun, 29 Nov 2026 22:57:26 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id
 98e67ed59e1d1-3b41c8dd1a2mr31943976a91.15.1796021846323; 
 Sun, 29 Nov 2026 22:57:26 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:26 -0800 (PST)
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
Subject: [PATCH 6/9] drm/msm/a6xx: free the preemption and pwrup_reglist
 buffers on destroy
Date: Mon, 30 Nov 2026 14:55:09 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-6-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX2+aGqmBZBEp5
 e/NzsvAMQyob1jC9N8g353BbA0FF9TQhfEGigWoKeytz46wRntyA5zSwrjU9xo09tM7cpa97F/x
 jK1PS//4bOpVCs76FIckhdTH+WoqRfY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX1qHTuwWcq0vp
 RcZzgC2r6+WXa74qJK1X00VhTEnB7LNPxEOeU5aVCmof+Xip6voSDLGz9iraqErGUZED2/mM4kX
 gsnCyEmAf86ayvYhZNYLCNwwob5YAMXRrudkWnjya7+rt/dwZPj5kWN7sDpRbCVM83LxRjbJ3fl
 NxliZuYXisAs6y+E2NdA10yZNzVbZiawv5hxGi2DNnBUwT9T0XXcaD07fw/x1VKyj2V54l/bAQQ
 q1RpJp/wWmvOoNfKmd14gUJz+k7uZqiFOA4agfOUnn6zdO3UVXimokez7d/CI0LWNFUyOIyq4QK
 urEfv2+5rDiUzVBQ+q5T6lXqprh9mrEne2eYzflNG7W3bcjb+fe37RnarA3+sUfN3LXHWO7ZJiK
 8IF5z9zDTEsZOSy1rC3nH3kNixz1GNvmugXS4y0crrrxDUkPxMsHHv05lPmrs20MrjBQUcgn26p
 io/OE/7CRwC5Cyxgcgw==
X-Proofpoint-ORIG-GUID: GJ9h53itfsF1-dgiMAO_I50BbXNgvvRj
X-Authority-Analysis: v=2.4 cv=WtO+otfv c=1 sm=1 tr=0 ts=6b0d1e57 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=A4DmiWHL-z87m8xw7acA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: GJ9h53itfsF1-dgiMAO_I50BbXNgvvRj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300027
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

a6xx_destroy() never calls a6xx_preempt_fini(), which itself only frees
preempt_bo[], and it never frees pwrup_reglist_bo either. Each leaked BO
stays mapped in gpu->vm and holds references to it, so the GPU VM, its
IOMMU domain and the SMMU context bank 0 reserved for the GPU are never
released, and the next bind of the GPU fails:

  msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -28

On x1e80100 the final drm_gpuvm_put() in msm_gpu_cleanup() still sees
21 references: the VM's own one plus two for each of the 10 leaked BOs.

Free all the preemption buffers in a6xx_preempt_fini(), clearing the
pointers since the a6xx_preempt_init() error path calls it as well, and
call it from a6xx_destroy() together with freeing pwrup_reglist_bo.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Fixes: 50117cad0c50 ("drm/msm/a6xx: Use posamble to reset counters on preemption")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     | 4 ++++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c | 9 ++++++++-
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index da1202474dee..c07fc8822ff1 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2327,6 +2327,10 @@ static void a6xx_destroy(struct msm_gpu *gpu)
 
 	msm_gem_kernel_put(a6xx_gpu->shadow_bo, gpu->vm);
 
+	msm_gem_kernel_put(a6xx_gpu->pwrup_reglist_bo, gpu->vm);
+
+	a6xx_preempt_fini(gpu);
+
 	a6xx_llc_slices_destroy(a6xx_gpu);
 
 	a6xx_gmu_remove(a6xx_gpu);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
index df8d4f3e8d4c..821c04bfed00 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -354,8 +354,15 @@ void a6xx_preempt_fini(struct msm_gpu *gpu)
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
