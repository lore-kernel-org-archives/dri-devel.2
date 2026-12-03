Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6AF606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e6OEb+rY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF12511277A;
	Thu,  3 Dec 2026 10:37:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DD2AE10E588
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 10:36:51 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AG0Vj346113
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 10:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=SaLkgfspDARs8Cyf
 oT5Pf1hbM5cFRwm6I6ReZqw4fo0S0k+sWf1c27aZ7Gbz8pRESn+6jLuRVwbxiPqf
 N/Y9V4r5oWbHvv8iEr1sZvKmQxItpn707y1WpIBE8RIF2EQFLj8ioAAOrOlF9djB
 k5ia1s1XZHIHTJ9dto+5TQw60gJDIvSn8jMItI/YyhbxUgUchiVmhq1bMbXQ1HH7
 geupBWOMwJYEnvxZMT4RK/j8aFrtn9IJw8KACfDQEr9Xe/IxcUV4UjME3AycC4jK
 QynthzpdgwZBJIbfqlW8QGKj7GH19SRExXIcjVgCYkHCUoNs/J/1g8Dp9bLD9wqX
 PYPHrg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqh5jv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 10:36:51 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-cdd77f53db5so7007541a12.2
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 02:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796294208; x=1796899008;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=e6OEb+rYljtnU5jUSoPAROi/dTdZrE0yrKD0K7g5/Uq6iKs6zWFIxvo2yT/MaGDDoV
 Zk65DccH41ZY+AOv1rrVww6Xyg5aHWfbj5nVwt3e5KdmMKQ7YfKE19wC35oXA1bIAhgn
 nhl9ElK/NLKisV+ZH9kZDxEomoWi3ttzjJiRCU7T9qbjt1RBcpMrsrgNInvli33GfiHU
 /BpRC4nVn123NyajideBmYXrJxFF98ABQpkU8CbY95kp41IlXQbj1ffwNCBE4tAExqsc
 kUYDp9kMWkirQWE8pTPfPv/5D8Q9eVWkfJB0DNr937hJewqirhBrf2UnrCLy62zjqqLM
 DQeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796294208; x=1796899008;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
 b=dRCBgH3djcTx3vaOHvs34RqnE0RkNO6Y2LNm9ucZGxlJooh/JRSjpak22tZobx8Vzg
 AmWYE2P92HfWOk3G8LLZxJAr3E58rLOVuCW0fQdp0QoBXzO1dflq1DXBGDV6mi2x/QG6
 TiUld3Tl7S45xOmzuy8e+2aZoWfH74pGRcurh0IPwD8IaMWARs28hvEPNiTpRDkJfu2Z
 aXiM7NCzdYjth1H0q6Fn1rTcOUEAnu8C0FQLO3s8TFFWvXICpMZH3Fb3RbjscYi96PvS
 i+ZtoH3EnByf4eb+5KvUG2ZoCDHTTVWXlKaJHwDXG8CGDrIroDoRK1yWqg65J73f1Qbw
 +jfA==
X-Forwarded-Encrypted: i=1;
 AL+hErFmFyvWXcMjx4IPgRTocsmztY87yRHcOEjgOcVQY1V7JsjuiguO4wDCSvflojLuCVeZfpLOBQlr5so=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9ied3vQZ67c7JZoLxVpQXVeZmqjQe4cETYTlXwn7S2aSZTG+bK
 3A/AjP0XHBfFceh21a9gueZTdzTNxbAsGJEIABDKXxPdtOpXzjXRPGFddlel9Y8T5IJtLX2TPLZ
 OecHsP65Jl9g0jwEoQFUQ/mAWXQxjY8vVAntN7xth2Z4OYvGMpWooE0pl/T6cOkQX5mAsMZg=
X-Gm-Gg: AZFdTZcaswoAmSDZ2sr8VZvkn17gzt+AXFOWPz8t/83vNfjXF9nzpyUtjsikiAuLbG+
 7E415ttHSiXu3UEua4rdMlklAuLg2Cf8jd1XyJff+87cockdfyTW4DNj9lSPiAiBYwwakuVKmbc
 eaIlpJe/qGxeDzVdZ3vfJdvz79r3doCKk/2f4J83RcS+K5bSMQHsaW0VRkZrAL2sA7osvWJ5yT9
 Ixy8dgwXqDZ3pZ/ogk/OwgaAuuYKESMZ0QPZVQB4CjzklA2T0G+0UTzM44Zj8Y4Xuw4pjB86lb8
 Y5joWLjUWaQxj8BzQaOpcE64w05TWv4EBWEXx8L2nh7gvjbEBmlrydOkCT0Gh2qWM4MXIKMI88G
 233kT3yU81IozcCLKcRCx7iIMgUU4fEoCy6ZQVKSK0A0VZ+QWGnGwXb2IBSztBYWyYfsiNiyKT0
 W/
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id
 adf61e73a8af0-4014b65a870mr46356568637.38.1796294207617; 
 Thu, 03 Dec 2026 02:36:47 -0800 (PST)
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id
 adf61e73a8af0-4014b65a870mr46356530637.38.1796294207135; 
 Thu, 03 Dec 2026 02:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 02:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:11 +0530
Subject: [PATCH v4 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nord-drv-dt-v4-1-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=chBWV14x1wI58GsAiStYfuLAg5oq0xOFqbId69uS3mSXfW66MKiXMU7HJMkGdk7g2ahNyRVIb
 T0grncM5qfICeiB+N+5uNEPc5nMZQs/MGbbBimZVx8ltREEOGMV+rzD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXzRIOhBfpytZT
 XgX9Jz/FqpXrUu/mIGBd0lJL3VzalmnHumiWgIyXAteM3MlUHeWuS4rVBhGQRbEWPq/+7kLXAzI
 j27Kt2YA8OTYWJU1eHSsoqSt2Q6+bJ2j8RoyXBMk3qprlEyQKwOIHGta7WF0hJ6qWLodraRK/FY
 sWdDZhxSue2Pf4xEJAI7+OOTcZsvh2Wth7BIQSWLXh219bllF/JXz1dUdrEqWJWCG6CDiZuBrks
 ptmsKD8uchlnRT+4AWrnbVvkAxQNz/XhOTkJwsvz/LNYjX2+WnTTXKMPBlL25U5s0Y65SSP+6e/
 CSrxqhNf+DrakYkbcOG+z2oVCogqljzMR3OAw8MywSpLoxUSvzWU6nAZ+ORHiOdTrN9mXeqrChe
 Gk9M60kUas0PsnD27OgSN2/cINwN+VlkgOuvaOesoetCTgqEOKmJXcziUnY0E2s26LCQXeUzD9I
 ww1/BfCl4GCfh9YIAyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX5nTfwQBCQpLb
 AhUBWGeQfhD6yk5xlXiVn8BBHdOAah+BZZ2KRviwy4FuZK1cs0YzqS2LuX/VoXpwgbkUIthb3f3
 kCGHFWcZLlrf7L3xteAyNUtqjEfygK8=
X-Proofpoint-GUID: e-_O7i4yTk3Brz9EJW6SXQfs1QJBALFq
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b114643 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: e-_O7i4yTk3Brz9EJW6SXQfs1QJBALFq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

