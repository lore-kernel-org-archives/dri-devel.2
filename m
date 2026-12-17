Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CED606A683
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqp58MMF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ng3X1tQS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1B06112EEB;
	Thu, 17 Dec 2026 10:09:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C0DB112EE0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:19 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7c3mr4071311
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=oqp58MMFZUKWqSJU
 UFwOTXC0BzqS9xBabBVLKDKc8GptUMsyEELs4v0LbRWZfzRz24+ThR6U9YnKfolY
 uxjfcWEB4qrdx2MVmKGPEWtrAn7ZbxAPC3M5PhiTQppIvvDPzH4qciLFstTnqFBO
 JFbvyGX1tTqj/Et4G5a7+01zmgQvqPN0rj2tPsLzT65fxcO6/njEnqauYLSplydf
 x66elJyZiMsR/Oikx6kQ440FQeWT9InYcwngulpJ1DiP8BAmLt5iHkrgDHqeYsS6
 8h1FGCCd9Ub3vKQFmyWADrQ2fLB/LFe8Sm0JZ+XGRMoESCgFCRR3j0TWgXZwX+lO
 O1KnSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h4fs4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94e09c4d687so100727585a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502158; x=1798106958;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
 b=Ng3X1tQSl9+WNeUbKIPnwblUa9dKuGiaMEECkI+mWgcVGkfqaEY4CB1B4ZWY3zGWPh
 s7qoXNfkxUL5MeyZFbpGM4i7wzyaNzpUVfzbo3DLxISC02qQNSAoCq05KrHMckyTjdVx
 X8hlWO/Cak6Y67VwZ9ZzNBARBmfVGs8UYl/2y6il/vamHYMqfFouULM0M8EvfQ+yvMmQ
 UlKMn7IF69ltJTOHkupNSV3y7oiGrJY1XdhRUZcNaklth8Mord2T83SYkYQY3HaNVkxP
 i7Nn9ZwyU5uudloq6aYCVerXzB4kAm5PFWbxxdDQFw0vh+7YmQz/SOLaId74uPEKzNnV
 yWqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502158; x=1798106958;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
 b=lthoJ2e7TV4P5NnMpWpbG61cEBY+rw6mZRWqtu/RCw7y1edhuSr/gw/RiUso6sA1Bg
 oyGSmM2WkkvPY6Oo2Gj4mNdzNBV0zguLcnXFU0/yyB86hEE+4pwlnuJ8vPwvjM9+Vl09
 cmunBt3yU6NpJX2BwRHC3UcOuQ+RNcj2MoyENtZIOqaO7XcWOHHH2Iiz4R5Dbyb3we5e
 ZlZcLFkSaYZJC1Wf/aOleg3EuIbgZ1RLh9jGLWGTGiPCv3QTVKgC2ndOKYWbhi7l0jtb
 vRgOkH1w3eD8vlXz/HH0LvrG1LittH2j8qIIwFCNPfzyQK87OoCiO1jcje/IYiM23qJw
 jcZg==
X-Forwarded-Encrypted: i=1;
 AL+hErEDHyzNNfM5t97tVlKTqMeooYWFdKs/OkmAbPCps3KQJrOZmpwN4cHYZHGG/S/3CRPSbtRcy5RNIG0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEUS6GLrmJoRjMAtMhY1iilJbi7pbc/TcZzyc7L4qM4FpLOY5bx
 tTZCZG3J/jo7uuAzkYRaJbz1Mtb1XMmlyDU0A+e7IfICEt13cK523G0s9Op46m6CRkeIGRYccXb
 vUcHlK8ko4ryVK6m1n64eVVPd/ScbF/T9NOUZ8+ILK2NpepwN9d3kt8mQeo4RojwROx9vkaw=
X-Gm-Gg: AZFdTZd/RMHOlLp7gK3BX/Blc3s6EAeOAYXdfu/RKTQfWQY/n1yhStLIKL1O2f5kdqG
 EILumzDmhlRFhoxU+BHWhy/0j8UlgOy0kKqaLqVHtgYPP9owk6u10MJhfYfhK6SODV7b8mxMxg9
 aAl/lS4aT2W5iwvUWc4iTyvQQnkrV93cBwJK0axLUAHMBrVvd1RP9P3ZoHnxapKgVeN+l+iEdKV
 yucfvDbCkVs6m1+iqu4d1BZ6K+1kQmzVjcKMtRMb0uIS6VZCet1eRJPMg83Zf22DA/WVTgUW0Ok
 WAAS4V+Umx5IYWZks7nFJVcmplutHGlFaMVApQD3AUWsL+aD5jaGWi0xLBroCft870Sc2fHx8AG
 N57YiqHSbO1BHfXsbmzfMIc2gE6l/cMtNHroes4J1s5+yFyEHoS4dKBt482niStEDdEXpqKdL2J
 RDNQW9OOzjkRfCAPlvhLeEE1IwQylR8amx2tjhNtpnY3kYpOssgiKRNTuEiO2Cl4xwngO+5LRP
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id
 af79cd13be357-94f12ba497fmr183620285a.71.1797502157878; 
 Thu, 17 Dec 2026 02:09:17 -0800 (PST)
X-Received: by 2002:a05:620a:4002:b0:94c:8d50:b8ba with SMTP id
 af79cd13be357-94f12ba497fmr183616385a.71.1797502157263; 
 Thu, 17 Dec 2026 02:09:17 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:59 +0200
Subject: [PATCH v3 3/7] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-3-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TBiI0H7+DOjTjsUr8/NO2YcrTzT9fDa67pE
 kHBsmIE/VaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1c9vB/9NgeE+ygFpxfPOO6ua+DIsN822lnRq/jeTL5/u/hFcsqrrn45MLiZUqAEr2rpB+JOsuuX
 JQ9uQEHsz04WO9kmSgOLgWYq3z91D2rutLqk/xRygCBHkspoogV7TlF8KIz9dcseorfpHwC0qSy
 6O4eNitd+6KsXh7iz+/XeHF+BrEvwKDTd7J46yyS9fD7ekUJpxcSFfAEpDutJLxYF51BnZNuUwC
 1MuAKRSjU/aJXBOh0LiK2xFgcHkq2Y8txnwhVWQ+3StgE03heIaKmfKtKUb5C+ycSes7rmi6Sdl
 aEHTvYfmmWJRBdBNQ14CGzGTvm0rxoOKER1E3fzydP3v33F0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2ivCUaQ0UawL
 h25ynp1PuP679j8bZIYKeyjOfHkxzBlNgaiX77jKH08vzdRVKwf/bGcbIMRVLvvResmJjVzS3hG
 N1OtYvS/kljvXomRpRnVajOP7wSr59hwT9+PrzyCzFhkYioQyoAPwx2InQewuCX7Dxwxqj6VQat
 ywgFaUj1yJwMTIUIF9/3SpKGfw42GTqQTxXcgCfETGyy4PUU7508Iyvw6DbLg1izRFQX+/xhXKK
 e9CvtHBZ3NgC/piLO60dRIZgeTlxNG0dXRVWbnbunveBgrP5DQPX7dLmfbmUQt5oMaSqD/LrpfC
 fOeEqUg/lzTpDszjly9IMNClRY14hhCnENCJKWvXvwbk0MrMXuVK9gHYunBFUptR4vHEILf3Uqo
 3d6JsXoVR40aC+6Fc0YWbZPWgSlhUkXfOD6rh/ta7hwBrEs6Tgwl3WW7ePpO2WI+sk+qAPUevK4
 AoWAup7bJythzwo3WCg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX0THQbDECIpve
 d22lJVsaqxWgc+vT8CYDNW586CtmuvMZ1diMAP5+XgUYQ6qTW2KdAiuxfidgKEFxv3Oirc8qw/M
 VfX0q/EIutKF9kN5k9Ym/Mdsovyddos=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23b4cf cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: LFkc41p3sEGP5QJ3FRPWi7is98M7cbQK
X-Proofpoint-GUID: LFkc41p3sEGP5QJ3FRPWi7is98M7cbQK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040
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

Allow the LCDB regulator block as a child of the SPMI PMIC node.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d888383..8f9beb283012 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -193,6 +193,10 @@ patternProperties:
     type: object
     $ref: /schemas/power/reset/qcom,pon.yaml#
 
+  "^regulator@[0-9a-f]+$":
+    type: object
+    $ref: /schemas/regulator/qcom,pm8150l-lcdb.yaml#
+
   "^rtc@[0-9a-f]+$":
     type: object
     $ref: /schemas/rtc/qcom-pm8xxx-rtc.yaml#

-- 
2.47.3

