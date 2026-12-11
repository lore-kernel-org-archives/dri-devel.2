Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57ECE606A331
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fRCQTWmd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2BC81131D4;
	Fri, 11 Dec 2026 10:54:32 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5939C1131D4
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:21 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pV4V3513050
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=; b=lvBUZDR6BsABdDcz
 J1SyYvX/PLvzVltTbMWPdQ9HX12Ksb5deQjC+f7iKi1vm+7k8ERKxycDlM8yZEws
 6hyssXkJjf0nuRhg2Ss5uVRYTyemhaJI0UlAfknp3w9ZMfaPbMJ78qxiMXamT8tQ
 nO1kzKsQDtB6BSjMdMZiwyreFn8R02Dnm0Ye1uDWVtEgFYDEFhTq+HkKRAhoCen0
 kv7pdeM0Sm7Wab1sFkNVQREdLB7u/h7anIW5pQWYBpaeSvqUz8P91zp9KZ1GUYDV
 3Jqq2kGBv+KqtiSsz9+WH9LlAXnbo/XqgVcDzvt1QiF/WVdMiU56DAQAi+UHCYdB
 D0Y2Fg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaxvb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 10:54:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so1192868a91.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 02:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796986459; x=1797591259;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
 b=fRCQTWmd6yfJu6BhB6TZ/wesNAdIpjs/pPuyA0TALLVf1oIOXSqMCPkg23GNGPiux5
 OaqpUInURr1vx050HzcRFwFCiwLqjgIFc1lhNE/9h/ujDIfJQTRBiT3IKkIEpG6gxQsu
 8cj5iVdZuNXFzsi2jdZtkiQ+iEmyAwTLzz/IR3ol0ZmAm4wJG1Xv7FxYaj5OVzbTiIoh
 gUEVMYEgdUedP2Xxd2SyyN2W19kamb0aTBwf5UFvUY9lXJ51IzI9Jm0DGG4gb9IfRcz+
 vFwK3QzPNj0DKKbxf8V5jZ+Pl7cjC+uPefTqDOc9BNfhLKx0O0jY4bZe3AFWUt4K2aQ2
 OXDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796986459; x=1797591259;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
 b=zatdfZVyw2DB6vtMcB5g5WzGca29hNhTuSotALieVbrESoqdZlD4S2DcJDx7WsPwpD
 n2saM3H6uUl3+eO0CKMoiqOgOIxbW0zT6XtlfpF4KwVucQ+y1tuidUh9Dl+CAZWeZA79
 Nx8jLnhFNt3WnJ/3qrLow/1t2XSMTc1u7euxmKnMeAb2eXUJs5+ri/W8ziUv/BaBqKNX
 Ath64wpDlxHdaNOQwYjqpDr2SO8G2UMu8UIQT0SIC1HGXSeqvIn/9O61CBfsHugod6My
 k78/kmvCh5RcMrgCwsasBEhD60SaDj0ZAZbqqkwemFPrITjmmDbIVycn6UFhaMTDqBoT
 +qTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGinLO+o0E7RBZm50C5OiNu03hlnL7X27T+6cc/iUiHltBRMCr1un3AtjqIEfKo2BT7w9MJjkJyx8Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG45StVBXPtmIXtJCoIVn+EQ1z0PVZC1JmyXVNcBWKOJHoQJsy6
 m5S9XLZFQ45xL6YtHu4sDRaPHOQfx5ORcc3T49ocRrU6POWpyTqqs5h3qy7Fg+Cn2fFKQFMn2XE
 1ZGw79qkT90rpV1cMuKW6stLsBHyrvRGBZIQNjzyimU1h83mqlxxlC252p294h07iPKM1EFY=
X-Gm-Gg: AZFdTZfW5f/stcA3+/vX482U35FuuW6Y5imUQ8cmriLdnum+kxYNyYKMBbqZLRW3QMS
 L5ZraMKtP0uNheSHLGcdKArDmFkgjnwxi6CWH2d+T8Hq5/OVEV800mZY0o0pJpDPugeegBvKTFP
 tiK+DXIEVtMDD3CkLh23E6+c2bmGs4cU8KCFauQjxuG5rdu/4ZV8zRHPVcyj+DSRIvCZKpVH9CO
 o+HH0KP/iKA62Wgkpb94khpZYunbjtlSQvHiIz8J4j9UAQ3gWHnIEFxGNXHko65ytmXDe0Xi4Av
 AB+X6FRsgPny4Q28Yr0HFecjKoihbf9MG0Svtb1Z4tknZiK33/5aTDyUiB43hGwAki7BBDq/DcM
 tbrnW6oh3Lf1PoGPxyWzFCm2wL6tzYcRdS/xY4/hHIpTUXiLcRlE9LoFRrEESIxCKvK4jZ7xclQ
 I=
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3b8ba856d17mr2094642a91.49.1796986459478; 
 Fri, 11 Dec 2026 02:54:19 -0800 (PST)
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id
 98e67ed59e1d1-3b8ba856d17mr2094614a91.49.1796986459035; 
 Fri, 11 Dec 2026 02:54:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 02:54:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:46 +0530
Subject: [PATCH v5 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-nord-drv-dt-v5-2-e33a86730caa@oss.qualcomm.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rP3NUFIqjFeO+Gf4WIzn9Gx0TXF3uLkB3pDS6a52/FY=;
 b=/Pz18z1Ea+nXMf2jrW3Wp5hKTP7yrTQLci6kgcPzmYpIm8Wa+t3c5Rfgcg1gZ2lJZiw+8NXyh
 sOeU2EZ8DVSDyAOmx4vzJisCOmjdbw/AlIZTGm4GMUrA0fRisThwNH+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: Gmsh7bclLj3JHPXl9VuoUYtjSzQaKlyk
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd65c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: Gmsh7bclLj3JHPXl9VuoUYtjSzQaKlyk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXymZAuT00eDz6
 llkaRSUYNTJgOdJhJqPrzMXwKcWTMH08TIZGnrNVXJxQGt8IkZpDqrf9cpS08CWU9Mwc9k9UzKF
 CkmBJe1SCNoM8T2ROQgHbduCAgMbdSeUCHRumEkV48TTYFIKtFEpuEY+g28OZhU+fkMyAVwHUZw
 jNl9x98ArlMokAdgpbYnfVGgzl4WPDUHdFLTe+jJhGZZOhY40rmaqgAfFlDUM3W6wm47URSjUDw
 Iyic4unH/v/pycFJzkF0WLPszbh8LiLNhqSXn0HmgzDvZV7XKhEXlL5qSDNwBtFctzrSpmjVdLC
 nybCE7tDI+j3weh7lE8dYLluVwhn7cLz9WY+7xoroDhdcynjkdDrDQH8Nh1IU2LgXPQ/XxASCmY
 2ASw+blS/O3OJQckCB9oIlLb7u7qCkw+ExNVCIZEJvKqYC+uL3hJ4vYU0pKX8FeE2e+wkTHdeyx
 J4e0i4MIMfTV2cagItA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX2zOag9ZCZvVQ
 ZcKdRaTuCWSgWHVLjaPyU5njKWa9nkftn8zy9MxenU9Axt90126Hn4Pxjp0Ye/I8StPCIBqbjQA
 XazpAm8aaG+gqUYyJAP9b2AYRUkqmx0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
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
index 094a6383bb77..703971a506be 100644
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

