Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE331606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LS0vvR3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SiO8Quws
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26B0F10FEF5;
	Tue, 15 Dec 2026 13:33:40 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCDE710FEF5
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:28 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1ZO41263484
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=; b=LS0vvR3uC/PBGm5Q
 tGLSylJnWuCzeIXXFGNWz1EycDNoUyzOEPLqvoV8IUHb/DkAzQPUV3fwxxS5j4Pq
 P5CX8avLnoysdwigUzXrpfINiqyxwvWlqJ7d33cUUkBB7JODcYIvxQYolnXaRq3p
 vKtjfDs1wtXWtJfu9mOvDMhnU5QVMpPIAlbWJzjXtI1mVmxgVBIlXzkjLz/X4L6v
 hQ5PSXuqDix9I4ec8yHpNpZ5ruGWxKwl0dKotBrlMBL5cyqCvdVfyG6rYQ2U1gz9
 Gan4oKP2abocSwlz2fYME37Lym6K7bIZ0LgQPzGRozA4E7fyFf5+/LyBRh3kxdzY
 94C1FA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31hc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:33:28 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e273be9b1aso1005934b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341608; x=1797946408;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
 b=SiO8Quwscz8w4uy4fS1dpwlQDJRMp3CQ9RBj3xFE5E6w/xd3ULKnVlEcmtahe/senJ
 D73D26gYcU/UuMEeUtlGeNR6OAyE/PqlJNDamfLGiWZOSUdgEcvgMDcNqwZeJmjdcjPn
 7ORrWUa5T0UEdPt67wEN7GPvLXmyDVoB1dUkp1bFY8aCyx656oDFLRQBhFvqOInY9QZ0
 92UO1UxxGZTvnn16mMSjoMQ9oS60MRV8hsGEoXsQM1EAD/huUIV7HlSSINkgPPOfoO3m
 V0xpqgGgwwCMFFUQEl6+m5VC69sFBLWJE3IKMhP4vMIVgDETpbzlXxW3+kvemik8/hZt
 2cUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341608; x=1797946408;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=21alzW23+ecoHLo6bzkUh/chivjQlrXp4tiAH37mJZY=;
 b=XjHgWt0nXmL4H5wTv7YbhWh1bYGS+rJyDygQVjQ9uxmphXjVjD1E5rUryMP/xLUc+E
 PogsqT3BhKjoo6fSJqd/JMRERPSYhOLgQ6LlIlOMB+imGqEtHC6UUd+edrRNnQ+IR72c
 kvzVRx49X7m4SSzvNK0yjj+HLh89dA3S8j4um53zA31NZhgCo6nT9yIJs8T2ak/JuA93
 fDc7ujWmb+l62HhyZiSI35hbUdNHft+PbKUtzBgMlP3PFzMe5B2/oF1HpT57bK18YWkE
 Ml5Rzp11WIcvtw6HEkIq29vxPenaCynN9GkX23pWUow2d0Ap53BzFTL0HppvrBgaYync
 Pc3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF/bspJFZzmWW/BqnQ0jma+T4IofL3m0RHJjvN31zp95BCspIJ17Z4Za6RKKcCJKptpFXku0SJdQ3Y=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHk9Nf+LdllxB6k07+1M/XSO/fBfDYZ6+fX4tTS5t1bWiu1ha1T
 YOZIlHeV6dJBKV3iuJ7ALnLvDfVjme6JYC/auB77laUjMbcDMH3MDH4Ul4iHmJ6uYDhkQUYT+98
 PmzzORB7jXJQzu/FdSeAv+18zRvCz63LBsoy5eLazqFJ8EIssuIvFMDtWWTpHh+UUrJi0qXs=
X-Gm-Gg: AZFdTZcOFiqkGU0WwFwCOhdf/XOJgb1Myf7/LZ2u0zF1sshV1NpH0IL0x8/Oog+M25h
 WTbb20GWr+hZ4MpBiaIUg2PdbEa1CV9Rx8IpyEamanW2QqIOt1oKkRajSJVNQaiNOJ+/fE1Pdtm
 nOv02XZoUbq0Uwict2geQFCx4oRJyQmf3zDPhy/CM/FO77FSq+NYDTg4zJzpldU3f6AdfCAPfhs
 6KWH5f5qa/gn5cWP/tuMuG3Jj59xkUE2NQreEgVZv4x5yy3NN/xisx3dpAiCP43HY64gyrCLCR9
 IX29ssHVVYWRB8ybh5LhU/Rp2r/5OjtAPhgOWlKJYIOw0YAaqZw8sQRrkmVT6DpZAurxC04weGk
 qaZFOgbihHabXl6D8oB+0nvkwN0hRs5UUV2gjO5RU35076SaxzpBdeq/lBeZhfBYKVovJSsTfsQ
 ==
X-Received: by 2002:a17:90b:164c:b0:3b1:2d77:daf with SMTP id
 98e67ed59e1d1-3b9319ae953mr1719899a91.30.1797341607435; 
 Tue, 15 Dec 2026 05:33:27 -0800 (PST)
X-Received: by 2002:a17:90b:164c:b0:3b1:2d77:daf with SMTP id
 98e67ed59e1d1-3b9319ae953mr1719865a91.30.1797341606711; 
 Tue, 15 Dec 2026 05:33:26 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:33:26 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:31 +0530
Subject: [PATCH v2 06/17] drm/msm/a6xx: Rename "gmu_mx" power domain to "mxg"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-6-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3418;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=owM0hUb+/1OcLLIV306IFnbCF0Wv1kn75Co6spLl4Bc=;
 b=W3d+jATvFdeWaZDRGyv17J6dzTgcY6H11s5yskUYw9kk5goqRky4pkb8CLOv/RvE2Is+JB8+9
 qbovMHqNIY/D4znMrKVVfW8x7iHiAtDP5eyvjbrurDYUD10DfxQTYNY
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2141a8 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=76fbDDBo68xkG8AuBfwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: Zrg_FW-DspdxFtMwRGZ-y1sQE0jj26t_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXzY8Vq4nOXEdu
 RIerVeO+Euet/Vp3zt5NTN61zc4iVh4nWjyh5Cu6uHYsQcQWczUNz1mM4VR4dFjONNBq+O7JhVI
 RUmDJ3F2XV28vRQqU0mCYHb7GAtKnu9sJ/SaKRHdWkqgDc9Pqer7uooEsirV+GBtwdS9dwzl3Bu
 UUhlrt+94DFH2jZpcGaCPQv4aRNDbZbDpKhsssj2NNxRM2ORbxZ6PWfEnxnk7R+8NtvD9xhiMoa
 RiVBcCgbDLuAQ2KcyDkSTxicFLodKmVmYLG2vgl+nq82xHaR0S+fztIVUYdIGAQQAAPoKB5ephc
 zRy0J8jLcVpZdtKAUDSGXdNGtUEmuZxMigXpc+Gr1L+omqogPOasqtKazvUc6DMlk4Dyr+vPXYa
 4TSIa7xPSspBucMOE6UZ9Ka2HbiJ4csMWEeCm2RGDj5UfaJOCk3TShR1bUmHR/Lv4mawSAz6dMS
 NpOgH7kKtkRgslp/IpQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9D/oNDJLr7Dy
 7Sn0/SLaEcSHolJaPpMYY7Z8u+KNT0K8GMeosPIe82L6W5a6N/ovFvjyrPeiX8BSpEkn1TpgkOY
 99i7ZinFGEGnsnczoZMz1+EpnQ68cCw=
X-Proofpoint-ORIG-GUID: Zrg_FW-DspdxFtMwRGZ-y1sQE0jj26t_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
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

DT bindings for Hawi/Maili is now updated to rename "gmu_mx" power domain
to "mxg". Follow the same on the driver side and also update related
variables to match it.

While we are at it, add DL_FLAG_STATELESS to mxg_link like cx_link.
Otherwise, device_link_add() creates a managed link and the
device_link_del() in the clean up path of a6xx_gmu_pdev_bind() triggers
an "Unable to drop a managed device link reference" warning.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 31 ++++++++++++++++---------------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h |  2 +-
 2 files changed, 17 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index f620b7d06578..dd73d0d0f42c 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -2198,8 +2198,8 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
 		dev_pm_domain_detach(gmu->gxpd, false);
 	}
 
-	if (!IS_ERR_OR_NULL(gmu->gmu_mxpd))
-		dev_pm_domain_detach(gmu->gmu_mxpd, false);
+	if (!IS_ERR_OR_NULL(gmu->mxg_pd))
+		dev_pm_domain_detach(gmu->mxg_pd, false);
 
 	if (!IS_ERR_OR_NULL(gmu->qmp))
 		qmp_put(gmu->qmp);
@@ -2334,7 +2334,7 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	struct adreno_gpu *adreno_gpu = &a6xx_gpu->base;
 	struct msm_gpu *gpu = &adreno_gpu->base;
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
-	struct device_link *gmu_mx_link = NULL;
+	struct device_link *mxg_link = NULL;
 	struct device_link *cx_link;
 	resource_size_t start;
 	struct resource *res;
@@ -2483,17 +2483,18 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	}
 
 	/* Optionally attach the GMU MX power domain */
-	gmu->gmu_mxpd = dev_pm_domain_attach_by_name(gmu->dev, "gmu_mx");
-	if (IS_ERR(gmu->gmu_mxpd)) {
-		ret = PTR_ERR(gmu->gmu_mxpd);
+	gmu->mxg_pd = dev_pm_domain_attach_by_name(gmu->dev, "mxg");
+	if (IS_ERR(gmu->mxg_pd)) {
+		ret = PTR_ERR(gmu->mxg_pd);
 		goto detach_cxpd_link;
 	}
 
-	if (gmu->gmu_mxpd) {
-		gmu_mx_link = device_link_add(gmu->dev, gmu->gmu_mxpd, DL_FLAG_PM_RUNTIME);
-		if (!gmu_mx_link) {
+	if (gmu->mxg_pd) {
+		mxg_link = device_link_add(gmu->dev, gmu->mxg_pd,
+					   DL_FLAG_PM_RUNTIME | DL_FLAG_STATELESS);
+		if (!mxg_link) {
 			ret = -ENODEV;
-			goto detach_gmu_mxpd;
+			goto detach_mxg_pd;
 		}
 	}
 
@@ -2539,12 +2540,12 @@ static int a6xx_gmu_pdev_bind(struct a6xx_gpu *a6xx_gpu, struct device *dev)
 	if (!IS_ERR_OR_NULL(gmu->qmp))
 		qmp_put(gmu->qmp);
 
-	if (!IS_ERR_OR_NULL(gmu_mx_link))
-		device_link_del(gmu_mx_link);
+	if (!IS_ERR_OR_NULL(mxg_link))
+		device_link_del(mxg_link);
 
-detach_gmu_mxpd:
-	if (gmu->gmu_mxpd)
-		dev_pm_domain_detach(gmu->gmu_mxpd, false);
+detach_mxg_pd:
+	if (gmu->mxg_pd)
+		dev_pm_domain_detach(gmu->mxg_pd, false);
 
 detach_cxpd_link:
 	device_link_del(cx_link);
diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
index b9e966e602e2..fc66d8fe37bd 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -77,7 +77,7 @@ struct a6xx_gmu {
 
 	struct device *gxpd;
 	struct device *cxpd;
-	struct device *gmu_mxpd;
+	struct device *mxg_pd;
 
 	int idle_level;
 

-- 
2.55.0

