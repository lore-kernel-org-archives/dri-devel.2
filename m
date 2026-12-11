Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4481E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UcYGXA5X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86470113319;
	Fri, 11 Dec 2026 10:55:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92A16113316
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:01 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pHF5130987
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=; b=Xou5r6M2ZAonRIMU
 lL1H8u8RxEVdu2AdGVGJJ6ADkHPKdaJixcW4OQ5heG9bH6v9OAkM6uQZXKBt5T75
 N2bHSF1b4JxwS9FvcNRzs5OxW5GNoZMHYwUAhc3qaG/cXz+fCBTd85GHAnhW6tpg
 RDuxB91G0jLQAqJxxOdOrq40EaNuGllUDgAfAu3nNViY/oVUB66Hepn9453ShK8T
 odqhgsSh436hVADemN1AD/H+RClZ0qP3nr2hLwb3sVBzaU67L7dk7fMXlYuOHqg5
 Ve/XM6vPWOy4Ds37K0qWBqSPH9eMhyAJk1kR4SWu81+KqYthfdiKGSULNnXmJdlE
 bOSh8Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8gyfm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:55:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b4139b7abcso757232a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986500; x=1797591300;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
 b=UcYGXA5XKLIF0HH8qyuOz9Wv8KM99ivQ5yHJV6tRTj+FOIOyRdIFQnfigithlvt7Sf
 /b7PHHLGJientmv6uEo2WThBY7jfmsZJB3t/l7V3jZOlReeLUk0vi/mbAKrLAcRXSMx8
 s5MYYZbQqttlVZLagb2dyGQGb5Hj8sgh7Rh33T6ngygoM7tir4mkQxsoCW+NUqmUwvM6
 oreMqCRR2GZ2WOm8irsk4aMc+3QGplKrj7UFVhEui6AtDuihQYT6t1+/NkG5t1GZA1e+
 Hgyn718YM11rB7ae0oyd+b+sEHwpFdMaS04+pDsJnQo4yiPtIzYcX009JFcHgfXNjJXn
 QJTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986500; x=1797591300;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
 b=Qguj24nJyMN1XML3TS0qMuqsrc+03pAR6hRQgY7YM/clL057R92QHdxqSuKai+A6FT
 TuIXGtiPujVwGi8ZRXsvyJYoRfRifNH1tzwuMIEYEEC6q7Zaouw2rs+DAhENy1qrmBL8
 ATroIdir54HFqkkVej/mDXDs4KLxz+yw7pRwnF6Y5qDQNcb/+eIE68R31AagUQjyVQBi
 NQq/RSyG3JEFW+3QwogV4W8C+1tX/he/RzlM4qFFSw0QRN18fiZ5Q6scwaWpENA2B8h1
 TSUXvkw0McVCDUZD6+H6DNnDLzWvz+QYxszS4mX9dEVRWxnVHS/9kBwPJyCG0t68Qq8f
 nMRA==
X-Forwarded-Encrypted: i=1;
 AL+hErHiWj1sKSxp9IYXzbq2XahK/KseYKCYD7Xxuuj5IBp91m0v9Jy29aSJqN52FcrYjpKf4bBEIRZJ3OM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGY02kAOkgPpTce/sJj9LwQsSU4OcUNs0EE8MyvGsdsR/S2A3Au
 fdQINWsZyo5KAWL34eBQNWMJdwv0eEq3rd5WVEaGphLf2Ay8x2uZX40kSwcppkopumhlaVFZJR+
 p1s7jr12uRPEV1Q/i/jJrQ2PGqiiSrRgfKfpn/oCHFKnb9zILy58r1yxsM9q9kFrG9a7vntjDcL
 tj+Ms=
X-Gm-Gg: AZFdTZc08o/1zZuLkxXNGwrEK6gkDciNtLhpKsrWjdFOSMC+/kPBtZVTynpKo4yppZc
 UkhlQUvJ/1g6U+T1LpTS5BAg6CILpPavsdnMR5oev8Xs+Q+JEMWk3ZsywcRgEEDaijCvriSFylB
 hD3nSnlh1t5EFsCouXj0ijKl9uh4fgWisHo4v/6Zx6tn3eWTPHSmqZm4fgxkJFBlUhVRoX1FbBn
 cUDh9uOCvXc4wjFSd1Klvo+5XzVdq/ywuXrM+yHYXUX5JsEJbjNPAQ2rN93ie5qJH2O2KIL/KXb
 YFwOhHXIgRfR1jkIHDT9QcjEj0LJKmzMQfVY6hiHGAUY8x4tcfgilRZ16lJcoNeLlYKjNClccVQ
 6CpcxsuJZnB2/TpEadeF+TOo07yyshWaHBOFYt/XGJBMkbXkQtmO5IW1r0WTkYd34DKW83AURwC
 Y=
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id
 98e67ed59e1d1-3b8ba824e38mr1871540a91.39.1796986500476; 
 Fri, 11 Dec 2026 02:55:00 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id
 98e67ed59e1d1-3b8ba824e38mr1871525a91.39.1796986500053; 
 Fri, 11 Dec 2026 02:55:00 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:54:59 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:51 +0530
Subject: [PATCH v5 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-7-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Nabige Aala <nabige.aala@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TPerpE5ONNENjbD0VpPMST3VE3Vhdc5WPReM48stMG8=;
 b=eHxDFo5oKqZc0RxP698kwZsprmIshOLFdg51wXDz6RKCCpKiit6S+TZZy7dLBBHLrYkq2yBBm
 Wpu+EKvCsWLDnkwhc3XYJzGGfP3VuLRxE3hOWlyvc3yXl3UlK4gGIwB
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9AVMMDyRAD9D
 zS7Tzc8ySU60ZwvuNxbs3v7+cnrcgyeRHwTzZsaTXSua1fC5R4AEOaDCc+nSlGGXwG3CrNLm2CW
 1NiedgH1aw5Gn1Y/tdqLWUItiG2r0slvemcCIzwMlAr0MC/552/TniOswe3A9Aa/BhMl+S+YmDq
 MGKbgON4NSAU3K4bhWxZOZSi8mS2P9RONNxKHSQWNczd3C4JmaVcEO4FCad1K7Lmx5yFBNxDeeS
 vQ49VTXuZ8PplP5UsRwLvyNYCfGwfI4Vxq2q4/mXUGcENa7ejcgRMgp1xKC81lVYfoT0G5fwy0R
 zRpfqdnr7V4GXdlBOrj2UQVIV0wbe4zj9gOnd9rxSJv4Jth9XrnEJ+dq/2M1STQ2DbVUk9AcuTV
 q7XQzXKgxq/xPBfY+dcYfr4lHWRds0JuiuXMBdIuHmi1LcElx9syGSwjd5mg+5d7D9ZG3XJa7bQ
 HMi/MW6oimUMwXuTWew==
X-Proofpoint-ORIG-GUID: e892V2IV4tpqUNwzT8zfUwvkUtsfxdDx
X-Proofpoint-GUID: e892V2IV4tpqUNwzT8zfUwvkUtsfxdDx
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd685 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7c3HIQgWh9tM
 swaIE6HMosWArr4aXEx0ymzyK2gyxVE8q4zO15AgznNldxcwQe8Yx6vJUIdRQ9Fe4BaMfWZULEU
 Z1sOQV6LiruTsUI4Al2WtPpFovmo/fo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110043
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

