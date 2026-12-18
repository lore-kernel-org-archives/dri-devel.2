Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7451E606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dw6ggDvz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMQJKIwJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4104113640;
	Fri, 18 Dec 2026 12:36:20 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F4035113640
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:09 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBfkR03727298
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=Dw6ggDvzJcg4uuL5
 YjelwxGiHOa3g4Lfmc6+MaERGxQTwvB2DLShPtL109kjXELiHh7++JNcLzKd3H3b
 Y9zVaA9ivDoKlHCf7as0MWdi9SP66Z50fS4iLHwAcYOgMW5zSdryhvhGjr3BJ2qN
 hUy/DmQKquR/TCERfDknmYeM4EbToWGk9Mm8xvOl6wS/2vS3li6PlDkJV9+nqGI0
 CwZOqEy/UFs6xD/3QfW7IaXW79TP30nC19rF6BT1oToIlLcOQb6hv8lLYp3J62et
 MvNhtdrdIFUBXQqMXz9TJFEcHPwdTVJ6JzgwK0Q7mcPASdX2LPdEOAQqPglO5yLC
 xsV1lA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9fnx-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:36:09 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b94b4d05a7so1510859a91.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797597368; x=1798202168;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
 b=JMQJKIwJxGbdFLgK2iHDFVHcO7rOs1vQBI/U+iw2tVQ6eiRwfGoFK9kIhnbptE3fWf
 HDbvt1ds57m63DVXyqtoWvlXgCWndz8AEuo+sSbkPBplN5w5blTIoe00ljFPi1JprK9C
 +8TzJxMyXe00OImIGNRxBT/eGKBqLm2H+/oQNHyyQsjAyhg145Zhjdcmvw+iGpTk6Eac
 0lX5zuv7HKP/rDhp0lHMNbFLIexARz3mqcYCKfpA8UEzxqvmVYXnK95WgWIzK6PulwMs
 SfSUvNTOeOHlI1R05RzLDOfm6VIcT/6ylspu3vqrzcoGX1lrMzSON6SmTB4AlVavFKEq
 49Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797597368; x=1798202168;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
 b=hZ3A4ovbOZDL7Nq6KGZuQ5Ii0DoFpjB9khhQaooKmG4p+/g9CUl9pdYsV54f2BzIbk
 LCplUlAq7LMFGhoFFR13gCqmIAYBmo19Z6OgfOcDuXWHPgpfVIN1CFzz778EQrHUqrEd
 4dtRleYC2s3nrFZrka02lwjjq7CfqD184SVyYe18SeqBv/mJ0oTkXUR+7GxnE5vammNZ
 ofhNs1S+Ckk4pOrSyDl6dEbJtgqBFv3IpZYpqNJiWdoeiVzrT/P4mSjWVKqEKQzTkzk9
 rot+iHlc4IqOGFph6G1x2im9hCaJ1AAgV+J8PrWQum/HftSRd6SoetSEo6XLndWyMTGf
 LMgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHuXS9yw+o9n63YiJtwtvckpoUnrBqmA2czf7Hxn6Yz19Ti6sKIRR7uLl5+AGJZaePhgoVAVHc37rA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFTGvu54vPVCrCL95XmdLLGKqBy/WueVV2mNj2k31nvl5BufquS
 O+24gNFFN80hzJ9Hs/MmAub7gP/5iFhm/K10hDZOX3IhVG3Upc1hnb27kmhzYOoWswulRgVx5Wg
 /HCWiLRQ2LC7ugMMy9hdfStjy1st/1RGSL4nx8EzHpQh+jvLAQPHQNUcM1mWvzlR4QDHkBdU=
X-Gm-Gg: AZFdTZcb2iHxuzOsDQ7h4ohkAgPNdjJcBtB77j/vNF/S1mo05VfO4sS7WMbqxoCg0Rk
 Gj57KMqt12xS8/4jM1aHEMh5LiSRl2uCnmqP/qTwEqH/H3l73sZV+ifoEJRxLznrB8BVcdK45dv
 ddpqeH+RZx++cS8YZkHAxCMqUD5wnU5PH2jN2s9bS4rCwkjNrLu650jdCA10InUQBapUoJOauZs
 vpPCt/qpvuDtmhGvbK/Dy/wRzeUZn+kgL5GgC11wkKmwmHdV7OUB6dZ1DU8ROMf7SCQYwPt9Np/
 2JhF/YGtbVw4CnO1gdOiv3occhict5y4KXBP48q9cxMPgNA9D8DipaqbA4jjimPhUzaIzt7iOGE
 rETdFTTX6bATI5rDKZg50+AM61B4B2es5roA6mv+UEwV4KSI2h9iHg3XZNr0ZEx6bTKrhmYtdz+
 +swLgKzLSKJH4=
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id
 98e67ed59e1d1-3b970215f32mr3859476a91.64.1797597368398; 
 Fri, 18 Dec 2026 04:36:08 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id
 98e67ed59e1d1-3b970215f32mr3859444a91.64.1797597367894; 
 Fri, 18 Dec 2026 04:36:07 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 04:36:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:37 +0530
Subject: [PATCH v6 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-nord-drv-dt-v6-2-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=iVCRQjtxsgOW95TaPI2sxo7qCiKgHHzrKNvN9vexSBZNVHbGzdECRETDDMzcJlvqgn348wOOd
 X2ww2YB+EeHB5NEJQTPyLVHa1ep6GhA03RziD/IjV5/NlOjtMBUS06X
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX5akue9M4Ta5L
 FcE9IxzlZZR951ZOY6ZU/cEqgGk7MHPih4YmZWwjJY+X9pzk6U1L7YuCYDHAvozxI043O1dvAdi
 mASpiEFOvO8QO1X7gBeaVmTM/D2fQF5WRCqxSvnbDXHrA/MVf2WcYnweble2gtUqtiaQOfIZoa/
 WM4dY0QYCyAt/4QzmPnJPmFWdSyErz/jr1IJRytuzBxg596RSClVN7K07OZy4JGOI0ja1XtRaV+
 bS39XIfIIclGhUZxtMVj9FEEZnU5/eWlNi1u0c+jGSUNTmZWUgd82CfP4TTmob37r809GDeqtpD
 lfQVC7EvNpCfgrmMMvdgR4VQEIeCQOX0u003cj6YLNzR9BTqpbLyYQ3Vy3qqFeo1vOEmk4PbKaq
 j7EoK5nuAkihFNMw2QXsiTMIE3LdOpEUVWebrLd99CeDGg+BrT6pKgFPbo0dgLgG8IKuzfEAkHF
 HOZxdICAibLo+W4QPQg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2528b9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: bmdOVv76ZfhuBEG1jh3fY1NTcDQZZEdd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXxcER7qFBCwuV
 OEtg60wPoFrmr8via11ELNFb8AeShy2YO7e7ZIfX2rb/E18w5EcjucYI0LwAq7UuCuKq8TMoPkM
 wDygPa+vnx/9i0QMgXrVPN9V6dtH924=
X-Proofpoint-GUID: bmdOVv76ZfhuBEG1jh3fY1NTcDQZZEdd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050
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

