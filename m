Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5B3606A682
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ABO9+mwM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3E011136A7;
	Fri, 18 Dec 2026 13:09:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96A13113692
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:04 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfkGm3727354
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=TTv3PGcAIcxPgFM6
 hJtb5AQIWiquDK0+VnpKhYmUbOsgaosrKkUYD78qxFIEKKNRWtMaG5j2rcMr5cVO
 pmLAgvf9zqnUsTQjXIEutVWYiQEE2eE6ywpZvzT1Ag6Qv7JkDVtZ7kqSCryp/EIl
 veKouwVUbKbGBprso5HDd2OHfXELUciEswBVTXMmfi5HwPLB3JsF74+AdYEpENsI
 dMfLCLziJKai4zUDkbNxvHkUySfzq2zZ+WJLRza6Q2m94shAdsdJ8P5tqbwEZ8/a
 RFR3Xe8nC7cmJYe6iOQfXqoNRqufmq6W4WHCU68Dnp64zAQ6f9xXgUJGycVgOnSv
 jAJ1gg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9ker-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:09:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id
 d2e1a72fcca58-8df6e0c8d9bso1218409b3a.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 05:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797599343; x=1798204143;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
 b=ABO9+mwM5j2JS+9W+UT379uuE7W/ZM9En95OYYQ1WaAEvak3HSCDxe45dJ6p+LaKfb
 rW6nUtbKeGeiVqIU8IDAUo4pPO4QwwKwJQ5UVLVHOwS/yAXkW96c3fbwcSnW6d2oZWKA
 9VFcdvNMSmH5DtyXKKNx0GyJsms32iWRZAMG9FaJSrOk1NMfk2K+YjND6WV0KH2iuwWU
 2Ncx7UY58G/NhFmfEm7hLEi7v8NuSAVaEzPvtQiJ07DFWKISsnMYYJkbiLMhrxxv3TDo
 Bg7e4/p+wyUMcXiEO3V33KfDQyGn6qxcdu6VRx+3RBHDOZkjkx+p9KFeJBwV8MGxvxTI
 yPoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797599343; x=1798204143;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
 b=vpk+gVa/0eOq1ad7pMrs0v3MSxWarY0/e5zs6JPfB95IQJHdvo1LAGQjBnYu829b2C
 Az5/Q79TgCel88aXp5Nrm4agtcG69Do0RWAMzB+4bukoSxs1J/X31AoV+Zkyc8DiBt0S
 jkk66ntaPNlm91Tga3B15bJJ0oIyZTaQjo1mQuor9dheF6KuNCvWdbLho1TEYtSPbV25
 fkSMovBiXJwODNFE0g+pleHZBrRZB/1nOfr39oiigO7/tuAZsF1nehWZSWV9zDUJ4S0g
 707Iuq7z0+UAOhXdJ09pFYFiS0dur+Z60rHsnhPHFcukEQqja3EE1vbJ9sIZpDSQMoNu
 1IeA==
X-Forwarded-Encrypted: i=1;
 AL+hErFVfjI6vWJ2udZuqqmP4yikN47StyJjMmZvHYKLmpUDSHJVzMqqKY4WJFR/S0VJRiHG84VsWIM/fas=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGS1TvLy50spFd0Umfynu/bFOa3WZ/VniVzdI0U9qFyU3nuBLKm
 x8bmJae3+P/mx5mYpVHM5bkT0tYBeRtuH8j27g6Yoo2PmoC+itAgl4sX18dC5daQYDME2xshj8N
 uGfjkCKY0Vb0SnR8PLvdWiS7U3jNx/u8MaxT9X0B9jqnXYuVDvWSlNNvh0H/oc98/GWHZpWQ=
X-Gm-Gg: AZFdTZdAiYZg/I0ith9mskFiO/d1mW88b/SZ/dsUCSOhg2wrD8cGM1NBZtDefUaq8v8
 HEFqxJ3GrUc1RcVQ0+FnPleU5rjeGj+qDq0fXohUmQSb6UoY/K+p+EQHgY324PfilFw1Y8tDm+C
 UPv6VSy+tqTnLZiLu4ApblBxJjHy9luoPi4U8M33eXnZfgPScLVJU+EEInL4AJ8nJKwhA4+xvt7
 i6FProD0XK2/UOFISXamB6/y0PX/tfAJX9xSfM4mFGIqygU3fjrRdMcGqWf4RCB6jy0ykJ2YgTz
 pu8QTEb3NiXu+hgrRap3ixjSeEvUZTjLgVslkpT5+TH69PmmRZN43zcBOhlb8Uoaf7sjRGP/mG/
 vZtN3i0NMFw8U2bhM6Cm0F/MmrN2mY0tRmNjNYRxTvK+wWTDsCFkGjR9r0nCCCHCRprerBEG7ic
 nwQJ89uzgP35E=
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id
 d2e1a72fcca58-8f21062fabemr4690500b3a.18.1797599343243; 
 Fri, 18 Dec 2026 05:09:03 -0800 (PST)
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id
 d2e1a72fcca58-8f21062fabemr4690446b3a.18.1797599342712; 
 Fri, 18 Dec 2026 05:09:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 05:09:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:33 +0530
Subject: [PATCH v7 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v7-2-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=ktYvlONEOnHJekbw6eL2Dv+2Xr7L3NK4AhFLqU800fYxCCmJZCheKst5E/jMPXJ87FSm27prY
 GqurG3GcY1tDwPxVx5cbYhAy9HlGuJi2vDrISAB23Lax4N4qn7ID1LQ
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXzfrjFp6RE8oI
 DzuA35MuvJgF9Tlj+H7avPrMYx0pZ9ce89TqggQwVl+/iaz0X3PWyfhgvGCRVfZI0JyA429yGJW
 /+v7KL3oBL9S10SNAydAU1d0EvkDas4E3lsOMSJabaNFuGrrEsF2iJAAqFhYceLYumMNY2QRzcN
 26kiEKdeEas7ejoumTypIPvkEUhiDCbxdDUUvqrdfnVzYdOczeHkyblIgsx4vpzepI5Ukfrrc2J
 zCyeZFCnlDuB2jD0yahq/wQ+Q4rtjC1JVm2y6B/fZd7Umf1H4VSQDYCJ4VzppWtXTeY4Z+w8Uk+
 0/PXQmaVRoXBkEuhAKkoaSVUKSYkXaggKG+TwETe1cldTn5ZPCT3y9+Dq1ey0HAlA2UW54rANwM
 8rDW7kdbudPoPrwLAb+ylA9B2tAqCapdEcCgq2JM1LAgdjg2masafep+1Brcp99rD4ZkcMAVPll
 QB09WXlZOzaqVfn91Kg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b253070 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: CtT4iN3KMZ2DDnbUYZObF5nQD_3uTv_K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6+mLmvbSBb9H
 WeeOwSGRbcfLPWaKOH/X2yZ7Hhwced0wqVeoqtYbegbU5oumisUXTSLT25dkQQRB8ADc/x26ZOa
 XUPJH5DDxMv7zOBTe6v8vJe76mBUL3g=
X-Proofpoint-GUID: CtT4iN3KMZ2DDnbUYZObF5nQD_3uTv_K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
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

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

