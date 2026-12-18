Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D4C606A334
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PvVEDudc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp9KX7F7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A18E10F269;
	Fri, 18 Dec 2026 23:06:13 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C34710E581
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:49 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJa6271558016
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=; b=PvVEDudcfBP41Bpt
 Zb2P+/odaWhR/F1pJf73O5WYefBmqG8DFtyZyL7uxvkIGL6CcpVfwSz65bSEc5IW
 SW8LnkeQf5AMD1RHVmyeREtauchnOBWszMa1qA1nYCLv8+jn/FwxdKNjrO0q3DSi
 qYYBdqmTdLzilSNRbtVQjJZ0QZL7z2ZuOiBO0E0AvfHB6yzEzRdEXFAMsCJwFBvk
 AK4ULT2tsazaQp+Xs301uifTwD7jeupKkTTeuA+5Oz7uvifFJm1G+5CDfOaiSkPR
 J0mrElgjzO0MeGM5hD6dUIc5bbGqbaVMVbO/ofe6aqQna2QHBFJc5stWwc4zcv1r
 pHxpxA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kfy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-99082f450bfso1552431241.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635147; x=1798239947;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
 b=Fp9KX7F7qecTM7csv4aLByzPuw7LGvtT9RchJCTB2CE0LPa4xHIPfebBpivqL2Is4D
 wx6xxHZq1qTEbprBjcvAKIUNK/lQyZUTWdsecYVba74hf7gi3CBc7KBx5SUz4wv9TpNv
 fSOZqT9HGiQ5sz/XSxJDzRVsta83h8IIiV4MnejPoTycEoN7eUQIktSbWwOztAYjB2qW
 94cRUs/3WYqbHJnq4JIUNPkkSwus4UPnLJE1XJDeYgJAsX0Xp+I+ORST6Y2lt8ICt0FK
 i/vOdqV3DwrA9nN4jnCkqtiYGeZCoBvTmMwIJ+61V86TITX8gnulwF6DpvKu8crPDxjW
 p8fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635147; x=1798239947;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xBixhvENk5EuAexTvemII1re+962/5sdEgJvEiqKMDo=;
 b=BerogjyXldvXs0CCNn2DBxESrh84Uq8Y0IYZ2Urn3l1aJYoyi9cGn1YXKxsz3Bf+SF
 BZrMgae854eQIyCruevQ57R8V3WIfPJqB0OPbVbGrDF1MeyiP6PDdUgbMAr9lpqCxarY
 rl9fy+h53e8+iKN/14pWqR8RLGAJkyf/dd2/jUu80kmhKNTb4UMvB53q7SGYW7s/D8dC
 oQp+3yz1+iqKAp9ZcEt/EpRZ5mIRWcE2unJa7DJnr0y8OtIumrY0zmpz+6tlPYfqoDrZ
 YlsDBkBvwsW2THjYbN5T+Ut3bE5rn94KdXQHHoaq6w8xf2vT4nxojV5xe4Yn0gwRuZ4j
 MuNg==
X-Forwarded-Encrypted: i=1;
 AL+hErEXvhNp237C6l2kkPlf1o+2p+8ZfLx/8Az/fjzV1Htr47PWXwqTLsI8jDJWXeY+DIoHWrdXUl26+gM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGJNg2hDZ7QDww6CMaicPr3X6f6DP7IiUckbiuBTDUQb1TkTCmg
 2p1n2haNaEBudu+f8BFdqbBGxZ4HW/HIKwILWXv9KcTNJghGw18FPJQjdFhDYaX29h/Qo5dE6Rn
 Dz5QJmAQZJKcRcWmf0VblOSJVDpa4k/9SIsY3zcfUAw9QDLlhamNS9SG7qY7a3yRyoFXZz+E=
X-Gm-Gg: AZFdTZcHKM9vIAXi3bTl+d9zM1RFxxV+crBLrw2dJbF2maU055Igvih2W0LxQFK55Vq
 Nf0X4qVvR5XWaWjL5nQoT69ChCtmg0umG/+JFmgoV0MssEB7HAJiLUnFWJLbuhBaUWdBDnOtYzS
 0i5cXkmYGJzYmRDKbLmYK3Z8lsp10VpRhOW9PKJZ7qKc83mMLq8RDYzNoi/5UQtxW+UpUiS+eXL
 yW4ThpmPerOuU7K4N3rJcXdEUruS8X1+T/AWTvgge5650+d0MYRzujYIU+Eux+2GO29tUC2M3+G
 wgqbyu7zc4UjfoLVSIWXSr0wHnH6Mx8gqvPwaxQ4u9ugTZhNBFQK0K9CxLg6AWOxAK8uTMjKISs
 ShctkLXK7aeB7YFKTUWAnddnH3yxRVGrb5F5XdBZr0+Sbye7aSdOLyjh4Z73eI7BXsohHe9WK1e
 NwpryzKKrTxaTDDgF7tAbr6HhOFE0Kuu8U94B8h3uuO/hUwAyXspxNpwhE8XpaJ7LvlVH4YifH
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id
 ada2fe7eead31-7dd908b2cdcmr69874137.20.1797635147525; 
 Fri, 18 Dec 2026 15:05:47 -0800 (PST)
X-Received: by 2002:a05:6102:b10:b0:7c3:fcb:180c with SMTP id
 ada2fe7eead31-7dd908b2cdcmr69824137.20.1797635147040; 
 Fri, 18 Dec 2026 15:05:47 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:05:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:45 +0200
Subject: [PATCH v16 01/70] drm/msm/a5xx: power the GPU down again when its
 resume fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-1-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1431;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oFtuHONseb+vHmrkAFdIPbuEjp3kM+17AGiNZ4TieN8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwdv7lmip+1HMHlyQTum4qAqEYPQMZDSWGYt
 +gs8CtuFjGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8HQAKCRCLPIo+Aiko
 1Z8iCACWB91PYFTDKlyeWXMOn6eIIhqR3AWScaepMWJK+88hyqD/mc00Ibod/XB5HemOKwfP/C3
 w47R7zM/O/NQv/IJXhIX5Z5JphFEiDkb0mlrD6sOr0gADM2Wf6wskFXTDDoRKb01muYMwDZiCaL
 gZuB9VLyrDtI8gk6e+2jUslryNyve/I/JmystRH7vaIySL1VpJpkBunK817q1T5CnEqyPI6TrsM
 VlUFufLJ4xC4RXACJpxRYXiQ5EAZWp0DizquLwNY1PQnyiOmqVBligSEXlrRPSZ2saWgz8EzR3o
 Lmq0UrueK5ZcEOXWq2huE8Itr0uZpxuLjH/ecR8bKBgSlMsC
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX2tpk30vItlQy
 ffwiakC7/ZgwCEEX6LQFh9iZ7z0ZCp6USm+n8Ca+AB9bxLxbA2qMcYuMXpPj9wjJx/fw8UwmLxt
 JcG09jC45zphAenIumT/M86C/XZW6TM=
X-Proofpoint-GUID: qgD9PcUHilPBiAKhm91kXnfSnWqhm_-X
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc4c cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=lTDu8XOu4M1d4wXkRaEA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX1xCNGTk6lf3f
 KFRwD8ViIEshmZFyyE/9x2Jwk9apDj3DkKevxjyUIWKApThsTe58KHkiYRoK1Zk8wncz+RH+6uE
 02TLe79CD6Z7K+sOEsvuSWK6yTKV0xmHh9C5Jn3/wXrY6ioXjPAfEF9xUT+lh8htftPYcwj9Wv6
 kt53RETsgnD0U+Eo+MsDp0QQ05K70JaNkew70fOEgM8vZEVLrTIhuO1hdBUqAodgzyMbLUMgWrk
 69MEvfX2ce66JYT17+sZdrrrg2ewMLpeyY/iqL7wf3wgZIcgnX3xOhtQZbairHohczqCIqdg5xL
 gsn/WE83eUsGRCL61PFsbdfC094relCqBduK8ot1XtXSyyao3T0Tex1hwQ5vctVizBj4Q3uD6eO
 NsrnlriseRODI1t+YZQ5tCf3s9Eoq9QAGl5c7RVsFKwfYlKnuMnHLfk1nYbLwqGx4vbY5Q96eZB
 qsOEJcoxkOuWxdr9ZEw==
X-Proofpoint-ORIG-GUID: qgD9PcUHilPBiAKhm91kXnfSnWqhm_-X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

When the RBCCU or SP power domain does not come up, a5xx_pm_resume()
returns an error with the core clocks and regulators still on. The
runtime PM core then considers the GPU suspended and never calls the
suspend callback, so they stay on for good.

Undo msm_gpu_pm_resume() on these errors.

Fixes: 2401a0084614 ("drm/msm: gpu: Add support for the GPMU")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 05a5f787d2aa..647628cc772e 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1412,16 +1412,23 @@ static int a5xx_pm_resume(struct msm_gpu *gpu)
 		DRM_ERROR("%s: timeout waiting for RBCCU GDSC enable: %X\n",
 			gpu->name,
 			gpu_read(gpu, REG_A5XX_GPMU_RBCCU_PWR_CLK_STATUS));
-		return ret;
+		goto err_suspend;
 	}
 
 	/* Turn on the SP domain */
 	gpu_write(gpu, REG_A5XX_GPMU_SP_POWER_CNTL, 0x778000);
 	ret = spin_usecs(gpu, 20, REG_A5XX_GPMU_SP_PWR_CLK_STATUS,
 		(1 << 20), (1 << 20));
-	if (ret)
+	if (ret) {
 		DRM_ERROR("%s: timeout waiting for SP GDSC enable\n",
 			gpu->name);
+		goto err_suspend;
+	}
+
+	return 0;
+
+err_suspend:
+	msm_gpu_pm_suspend(gpu);
 
 	return ret;
 }

-- 
2.47.3

