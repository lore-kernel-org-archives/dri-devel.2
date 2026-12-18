Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B0860A381B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XeXtxLID;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UdtRLUAS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9940910F2AF;
	Fri, 18 Dec 2026 23:07:29 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FABA10E72C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:58 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJQZOB331619
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=; b=XeXtxLIDwX5TpohL
 E+KfdbzoExwgekyjMO4tFudfw1DBSaPMhe3FB0sRGv+o4If9Im4lnnBBC/9GZKXL
 jKdzCPU2o6Nxwfcf+zf4HOAK7XHerVoDkgzy5wO9OX1eUIWD8WNwEro+HTDhUPid
 PXQK6WKt2GQDOOwHdhxoAgd2tcIq4kSFNACV4Yz4G9BPZCI9KIMJaTshC9rMU8lC
 SLkcWBFiUjRQtgSQN17M4w/VRW3kV2K7nHSEtGc3NNYcUZHfMjZ0JcaJsGOL0qsl
 1qDRwmj1yvaJYmNAwSMWS7lHycbYc6TNBgdHsSoLTFsQx3dm899prK0Qr7QftU+w
 4BojjQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbbrqs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:06:57 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95041ca2e02so310172585a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635217; x=1798240017;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
 b=UdtRLUASaDkJBl+7QvGtMV0NRDcjcnTITlwSA5utc3KYn+g7+ZJ6yqWXaPzBZEcN4b
 OI27roZ+EOn3ERzsmGI7EmSQt7FlVAGw1gsMEUqy7HNBk2k8gUg9VFBXsAM/5bRkQ/q6
 khQr43F7BbiJn0s/quOijo0Nz4JWTpGJo8LCSQpQSBU77+UhWBK7a+bjQXR4qKdU8UCy
 /UksmB5BRFDcP7nccDVSoiNVFfct8V5L58oeSi0lxhom/YPIr0pu+PAi7i1387JHGkxx
 yPoMDPsdg/2gSsei+bXj/KEeTMnSHai+dHh3a2qXlZVY72jGQZAcfSNQ72nlGxQBsm6b
 04Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635217; x=1798240017;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=R4EwV6+cXwCHLX4FW8ilCVdHqcPffHLnaEzR7tSB24g=;
 b=MXLA6A5KM3NE7KAyBr+oAwpcvPSJAg1ggmi8IB2ljUGW0Mdp5G8vC8tOU+sanhq6ul
 S/Na5zbEp6W1Hs+fNaEQ1s93uqFvKOjZX7LD43iipdbZFHjMkX982kkBxd6niTi3/j+n
 sUWHIIPo71dfl7aFTwC0iTWh8udKnw0UOu+ScyffbkVSzGevcynuggPdimkqvYJS9EsI
 0oUcxw2Wq/xiVnsakyfWihSoGP8B7hfNgVwVtl3tqsuaDoEtuxAHFPsnf6ZHb0EfzWeo
 sV7zH3UwkAWVMZFdjqadTY8L/jO6EFhZZquRwU3wpT3mlmZqOiep3MU/OTY9B9wEx0eE
 1peQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHLqP3fMWK23qxy6S6SyrJAY7Yxw4KLQ5rDhYG7RVygy+stPXo7TWZq3A1B2nmQGASzVuElKcs2bHI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHVYUfz1+P7q18XzcVZydPlB5DVLWdTskWyS17b6qQqRommdNmS
 cZ6PPOFiaNNGkM9AjqVkzYTMLQd/1oZo7bm9hwe91oKNsHuMGm3gxP+3/2YyzoFZJaOk9wRHwjX
 xE/ybz6D3VZOWhq0OBohU/6MawI/L9PX2JXhaep7SEEm7kgIStqRarNnTciiYv7Wfzevz6sE=
X-Gm-Gg: AZFdTZe0PmTlkKM7LfyjzKHmE8RAbdOjdC4TCUBVSXHQlXORXjfuL7TH/J7d2uD7bX7
 eEfX+gzgjEv94QeLCZ1lP2M6gRo1SNc+KA5H7UHlfebzYjpJz+MCd9lFML1RprzEwuQjEgrOuZ0
 sjr8VUlzWpkXdg+RoWQytvlMzBM65ea05Hg32Woc5ZVau+P/BnMTFDzmhk+zGPKwndPzN5PMyOf
 MvzWX5v0zJI+mgGvw77fhttSYOUA0vCgpGawsp1g+May52yDDcN53ms0y3605JkazT/gjMdvNOM
 N0/YuEKFua6tw+TEWW9Kej1PQHKorhdLjhwqzdrmEufRJxRHAL6Gcs5VIvsv0tZKDwZjgB0jsnj
 xknoucyKQ9GKuZMmc+ojtOy4sdIPfguzObL0TKR7q1jE3WvunR0M6iXxH1PPLrTfMOs2O1RLmGX
 nANEhLO7vXi6xQb4ecbVDc9izA1+fIAhIZwEaCGDAZPhqRLi6elz2OV2isGSdd1TkBgdSCVXfC
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id
 af79cd13be357-951de86b730mr6788885a.60.1797635216877; 
 Fri, 18 Dec 2026 15:06:56 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:93c:bdb4:2be7 with SMTP id
 af79cd13be357-951de86b730mr6779485a.60.1797635216305; 
 Fri, 18 Dec 2026 15:06:56 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:06:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:04 +0200
Subject: [PATCH v16 20/70] pmdomain: qcom: cpr-common: Add support for flat
 fuse adjustment
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-20-1c47a84870e3@oss.qualcomm.com>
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
 Krzysztof Kozlowski <krzk@kernel.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MX4wbn2s+2EqLGIgkylKNo/6xsB5BRCbG5oVQWdsAgg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwomrQBbPdoJF8f6CJNeMXHV1Qo1lJjdG3mB
 GTH/jJfY1eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8KAAKCRCLPIo+Aiko
 1eNSCACiGNAV4eVkbtoty1biKys5op/1ojhc6ScJaX5mGiuUcfZCpkH3wSEc6lqW+unMTJYbLMG
 PEJlkqqlaShrwTxPni1JxoQokXtFBIoraFZcKkM23P1NSELDu+c3v4+FLLq0Tpwq+PgvPNbapec
 46TGCcMsCnkC7zokOdTL7riFwnR7r6gjJwMYpYhFCzb8h+GW2IfXq+zOAPVo3b/RbREfhxxSOsX
 C/5r59G8jNHbLyD8CYBILR+nEGPsN6+bpFbhiyKoviEppcIbjr0N1WKWYIQjk9IHvmxyfaG242n
 F8TIf8koIfmGTNoS/Mp9RE30fy008BlPFcgYCMWP9tlQjG1E
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: SOClUKTDGw-6YAAKc1aX1mfRPbFPhV6e
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzmDGzyReKl1b
 pe6kuylJ8pzJk0gue9KA5DmvEbS/IuKbjsrsVi9boF0PDFIK4FxrD4N9hXFJKWmlOM4MprskY6d
 bl8Zsl+DFWUpZMUFkfWbOvzDBa1dvK4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXzjVMmv68uoWu
 dW3a5lmw+Y9hRixGH/MPfjNFClpdU2hv2SQWvwhO1LuLTl9fEOcOAPJzfA092SrjqeC/9WLnzQl
 eQz0Pwsn2eXz7MgMjgoRr4lHajS70F1C4EnT+lfKYaavAes1hOh6AgmhyDDTsIXxgJCGUl6gRhS
 CLbisecz4jlMCdTZDVDDtrURrfadjepoiEQxOlGnWxl589Hklmynyt12U+ny/kLy81LduRJcJ2H
 6dSpLtgz9c9ANp8/Nv8q2YwxpP0wtCOFTSouN9MGHRcxL8UwnuI4OzZR/TZkYLMeKYGwNg2F4Nv
 bMyvJRoS33e2TMEstQO1r9RWy89D+1EIf99Qb+x5MpmLgmFKJQbvjhMKPJaxzG5KdX6tfgCO+97
 /2etowmifMyVsEM/A/faS3I4WIAfu1SXlTg06mk6QwpyLk6KND2fVuowIl4uNBadGLvEXSopDwQ
 48L3zwu1aoLUG+RzgpQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25bc91 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=tVI0ZWmoAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=XbtVAuadWsDt54RRKHMA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: SOClUKTDGw-6YAAKc1aX1mfRPbFPhV6e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180092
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

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

CPR3 makes use of post-calculation flat value adjustments. Add the
necessary bits to the common functions to support it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: separate this patch out of a bigger one]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr-common.c | 9 ++++++---
 drivers/pmdomain/qcom/cpr-common.h | 1 +
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr-common.c b/drivers/pmdomain/qcom/cpr-common.c
index d10cfc8cf56f..f388263bfb55 100644
--- a/drivers/pmdomain/qcom/cpr-common.c
+++ b/drivers/pmdomain/qcom/cpr-common.c
@@ -49,7 +49,7 @@ int cpr_populate_ring_osc_idx(struct device *dev,
 EXPORT_SYMBOL_GPL(cpr_populate_ring_osc_idx);
 
 static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
-			    int step_volt, const char *init_v_efuse,
+			    int adj, int step_volt, const char *init_v_efuse,
 			    struct device *dev)
 {
 	int steps, uV;
@@ -67,6 +67,9 @@ static int cpr_read_fuse_uV(int init_v_width, int step_size_uV, int ref_uV,
 
 	uV = ref_uV + steps * step_size_uV;
 
+	/* Apply open-loop fixed adjustments to fused values */
+	uV += adj;
+
 	return DIV_ROUND_UP(uV, step_volt) * step_volt;
 }
 
@@ -119,8 +122,8 @@ int cpr_populate_fuse_common(struct device *dev,
 
 	/* Populate uV */
 	uV = cpr_read_fuse_uV(init_v_width, init_v_step,
-			      fdata->ref_uV, step_volt,
-			      cpr_fuse->init_voltage, dev);
+			      fdata->ref_uV, fdata->volt_oloop_adjust,
+			      step_volt, cpr_fuse->init_voltage, dev);
 	if (uV < 0)
 		return uV;
 
diff --git a/drivers/pmdomain/qcom/cpr-common.h b/drivers/pmdomain/qcom/cpr-common.h
index 5cdfc6e80336..f3a297860c2c 100644
--- a/drivers/pmdomain/qcom/cpr-common.h
+++ b/drivers/pmdomain/qcom/cpr-common.h
@@ -22,6 +22,7 @@ struct fuse_corner_data {
 	int ref_uV;
 	int max_uV;
 	int min_uV;
+	int volt_oloop_adjust;
 	int max_volt_scale;
 	int max_quot_scale;
 	/* fuse quot */

-- 
2.47.3

