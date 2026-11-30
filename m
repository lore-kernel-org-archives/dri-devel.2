Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48093606A33D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lREadviQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UpTu1DRA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93B4610E854;
	Mon, 30 Nov 2026 06:57:56 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0059F10E854
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:35 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5HMYx3367656
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=; b=lREadviQNkJ3ty7Y
 UM9s7piBdp+1pGde3jmjgLTLJ92RkSnEHTKFB0KCp4JSofsT64dschABrq/wnoz9
 U2SP3oSDsphnUh0YQnvO9OWlF9Su4YkM3kgOsz8f/4vRIYBEpCmv4q7OtQAJ1w0X
 PLW3FRaX12GAAM/qr9DWt9K3tix6oSl8gp2ZIREtB6RwdG637VvSsDeA6hihRM5e
 vhp9xUQhR7f5oy6Jj5zTQnzZe1/elHJYmVYYqlbUr+WLyKjvbg4n7jc2W0zKnsI6
 h47ecR1tgUzaGrkyApHNbKwiRtpKDQJKP3ih+HX/+taO8Ul3SOPh0ddLxgBbeEbw
 NqVQ8g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhg5b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 06:57:34 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b3fc6a0083so8529700a91.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 22:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796021854; x=1796626654;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=;
 b=UpTu1DRAYFzSlfHirwQFxzQ1GkYn5T2sI8k+6xPgH3JwINJY/amMLC/w3LibpVJyvD
 yosBR1SFj7bADGhqO/2afOIzLlmXmFJs+o7kex1fSUopaHbA7/VywBmwHbqHiP0FIM+F
 ylKmBL2PiQwvftXHkq+UfMnMD1ja+i2OSRMd3bMWvYDALjI2YUbVw6M/heMvYJOGgGci
 yKTriVWRUzb1s/NeaONODlA9AdvFUBxL+g63MArvi8dZK/mU458Y3mh4CSqJ3aBg95he
 ZuNjEffaQ+cf5eg2Kph1+0CCoesgj0lPPIbKgYEFs2GE5IbigU9sAACzHUPtxGxwQCpa
 D5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796021854; x=1796626654;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XavabIvBudVNf+ek95DnfPaf/ljNSxyTkaImWdmDMGg=;
 b=F6Zt/6FLZ8bFBnQYdxWf1361Zc9imZYoDusEGkukRDznLAzkBdaQoWEyG7iLed1YES
 tELLfQVT7UDVPXr1ypHQiUoY+vkR5ndz1/MSQPYxthCPxjuDoAk2CS9G1BEqfQFx/PLF
 00Bjb/tre63x5R5SR7TlDNmvs0pDt7qq/ltToffbzyW3BpfJA5Jzw9wSOR4fqHaukx8j
 3YdCIZ2ThzI/pcH8+ZSl9uwyTuWeb2/xlGMyLMuUfh7Ra5/kFfQPsoZaaaiVlWhXrJD0
 N4ggu97+LJISs7Lfoc0DID0nUZeKfZIaxxPYUX96Tfh1O0RxRBlWan9zLbiNRwb0kTs9
 yyNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHK+RJbjwVDWAPpI+AGPzFFhrYCWmOSs1JeflGxixI8jc7kfmSnkqCoMUl1fgdQjhowVTuoUAgACZY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/H6/yaGt6ddh9CJVaEn9YO6Xzup+UzfE0iXTyTAr/K8Lmnypi5
 e1Hd4Yq0v0lV5RFAOWBNEewWm3p1g1DPCydGOclUYr6SH+K1imkTGucZIlM1I4KWeermXkOE1i1
 i1ZkbTKKBqYSc6KvR7QAOPf0z7zGGWhMhEiq95qhj6Be21xfs1bMrz7oncIRPv7NkyV2olms=
X-Gm-Gg: AZFdTZccdQvdzKgXffKgLXLXFuBhDUqbPLJC0A+E+vwq4DgBoLAgi5AlHiklh7kbYLJ
 AX1KNpF0NG3evoB8nglU6MSVRYg8JkKBDKetSs7u0OboNRgJFC+KLdt8NJQHAQlCGykvVxiUZoA
 bPTXnk4yftGLiYPJuC4nIWP9Ac7E8hWVcciHVrWPTA5HBPiiIhTpLP7Eouq148Zk7jNbDwr13Ki
 SGBr4GLx3Cm02wKkLVFU65byGA1Py0tQLcD9rVuBh2JdiJMCLKZHWryBCqyzQBNDnZci7SGrR/v
 1/Ojc1lyn8lNMIUYfwPf057SIfIt6GUPFg25OUDOoG2wTju2IYl+NYYmgyi1tVpSoHZIugd5Wqt
 BCcPmOlCUIy6WN4cpwCwpWjodSpH+Pu6C+LXUByPCxPfrm4Fag+RGxFrbIXBqstOvEJwB69Ljk6
 k5zenpyJVulfG35hGUpZtLXhMm
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id
 98e67ed59e1d1-3b41cb3e4b9mr25889944a91.58.1796021853782; 
 Sun, 29 Nov 2026 22:57:33 -0800 (PST)
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id
 98e67ed59e1d1-3b41cb3e4b9mr25889931a91.58.1796021853302; 
 Sun, 29 Nov 2026 22:57:33 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.57.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 22:57:33 -0800 (PST)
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
Subject: [PATCH 7/9] drm/msm/a6xx: map the GMU rscc and PDC regions against
 the GPU device
Date: Mon, 30 Nov 2026 14:55:10 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-7-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXzP7ojMzmOgBO
 kZPbb4H7qSa28WkMpfb6yJkH2G0k90xsaa1nPc48Lc20bIftvSwpAi/79FKiCYqiisNFSBnPEN/
 swW1RoxrhG0nTYn9bWChbQwMX/Gt4ZugVpE38H/BQc7NARlCjJLb9uLzg7TttENgVN26yaOgbKt
 +mZ/5ZGJLhasP8Ph7LiyISC8O7LeuABR32GVDpCO4HAfWXNk2fQAWSDmp4eWMDi1xxnflIjip/9
 hNceiCOEL9mblal2wiFq4vm89E/99okMG+D2QH79XXqV0rnBb98zm2Xrd+IzuZShcdFsBsdY8Z4
 SvJxn180pJFeMu3mqFK/wN+LurSiYKW/QhUZwXEBHA7GnAigSdCLjR8flzrhrJDhFN1Te6xZ4X0
 /YzhlhkAuFYH7aEMtMIafpjBxGHnvMTCBoG9pndCHhoaYNCEKVyJvd+BkKxGF4E2DiL+EGU7e5H
 e26/sDXbjGte8mstsug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXx2WNUxcCffMr
 PKzzKh3JrzJNQfuMvsgK1obhJRDPnSl3NpUlD1ApSpgFXjqyKL3Vwp/OMTp8+AEHEwR7NYLU4vE
 LRRaiGIG/qgpVZ64vRpCgbn5YXGfVWA=
X-Proofpoint-ORIG-GUID: QYwrHzjNFtcvDxTRrRHo8oMOAypv1_Oh
X-Proofpoint-GUID: QYwrHzjNFtcvDxTRrRHo8oMOAypv1_Oh
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d1e5e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CZBHCncP-92htA5PghcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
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

Commit 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets") maps
the rscc, gmu_pdc and gmu_pdc_seq regions with
devm_platform_ioremap_resource_byname() on the GMU device. That device
has no driver, so its devres are never released and the regions cannot
be requested again on the next bind:

  3d6a000.gmu: error -EBUSY: can't request region for resource
  [mem 0x03d50000-0x03d5ffff]
  msm_dpu ae01000.display-controller: failed to bind 3d00000.gpu (...): -19

For gmu_pdc the failure is silent and the RSC/PDC setup is skipped.

Keep the managed mappings, but attach them to the GPU device. They are
created from the GPU component bind, so component_unbind(), or a failed
bind, releases them through the devres group opened by
component_bind().

Fixes: 188db3d7fe66 ("drm/msm/a6xx: Rebase GMU register offsets")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index a1561ca41a5b..e1178053953a 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -684,11 +684,20 @@ static inline void pdc_write(void __iomem *ptr, u32 offset, u32 value)
 	writel(value, ptr + (offset << 2));
 }
 
+static void __iomem *a6xx_gmu_ioremap_byname(struct a6xx_gmu *gmu,
+					     const char *name)
+{
+	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
+	struct platform_device *pdev = to_platform_device(gmu->dev);
+
+	return devm_ioremap_resource(&a6xx_gpu->base.base.pdev->dev,
+		platform_get_resource_byname(pdev, IORESOURCE_MEM, name));
+}
+
 static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 {
 	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
-	struct platform_device *pdev = to_platform_device(gmu->dev);
 	u32 seqmem0_drv0_reg = REG_A6XX_RSCC_SEQ_MEM_0_DRV0;
 	void __iomem *seqptr = NULL;
 	uint32_t pdc_address_offset;
@@ -699,7 +708,7 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 	if (adreno_is_a8xx(adreno_gpu))
 		return;
 
-	pdcptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc");
+	pdcptr = a6xx_gmu_ioremap_byname(gmu, "gmu_pdc");
 	if (IS_ERR(pdcptr))
 		return;
 
@@ -714,7 +723,7 @@ static void a6xx_gmu_rpmh_init(struct a6xx_gmu *gmu)
 		pdc_address_offset = 0x30080;
 
 	if (!pdc_in_aop) {
-		seqptr = devm_platform_ioremap_resource_byname(pdev, "gmu_pdc_seq");
+		seqptr = a6xx_gmu_ioremap_byname(gmu, "gmu_pdc_seq");
 		if (IS_ERR(seqptr))
 			return;
 	}
@@ -2464,7 +2473,7 @@ int a6xx_gmu_init(struct a6xx_gpu *a6xx_gpu, struct device_node *node)
 
 	if (adreno_is_a650_family(adreno_gpu) ||
 	    adreno_is_a7xx(adreno_gpu)) {
-		gmu->rscc = devm_platform_ioremap_resource_byname(pdev, "rscc");
+		gmu->rscc = a6xx_gmu_ioremap_byname(gmu, "rscc");
 		if (IS_ERR(gmu->rscc)) {
 			ret = -ENODEV;
 			goto err_mmio;

-- 
2.43.0
