Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A82606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmJjtu1V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfBeLLG/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D6C910E55A;
	Sat, 19 Dec 2026 11:13:33 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5224810E665
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:11 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6ugC3806050
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=; b=MmJjtu1VJElm2Mpl
 y4cjBLajprXtPQmXcfTbgZ9kVVwK85ACrNp5eTmsIB/9mTv1fvjgpO+iA/I8wl3R
 SHJsvrmtPfBecIWGKhSLgbZVTDynzBRrudGY5JRxU8kjEYicEGjXgZKqcGQiwFqg
 zs1y9tgBPuQ7k+IsC7bRImqGXuWBvmp5pRmDPcCjndbamNIn8t8ak3o8aRMJx6Bu
 0HulAmeeORxk0XuhOJh2NGtQnPOqlUF3sKyEm39/4KIQreKgOqrK1FTjE1sikAwW
 DR0nunTY/ONgLkKRoB4H3DTXOxfDsh+G/Mnheii02SOxLJxPKYvFSIUPGu0M9OyM
 f9sZIw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gxfm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-9524f0b3854so56108285a.1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678790; x=1798283590;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
 b=HfBeLLG/o7Xn1nLkg7c0CTZb6HcUeov8NC1WrskZ2pKLelLC4wSGKaY5uHj9vs5NAn
 bsHgNI44TIfGKtCakV3cmYqylisGGxTCDHHjikDAgJfZ6ZJtxv1WM6jPKEO8V886EwfM
 SomxaaAzPQIxDHW35OC6NyR75q1ML4syulrGT7FYl2hW34GhNZTSdHwnoCUkhe/aO9kI
 DTMT+JnrCAsG8nTq/em9m+FfJ3wR0Miwerw74Rcx/URxTrBbvBn2gX2rBX7/Llb5fCFa
 GpMiUPaAZEBZyAGx7qH5LU3J1MZclIm0SIJvW55kz2RutV+ZQ6qpD+TqafuD3m0BoFVF
 Yszg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678790; x=1798283590;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/C1m0rmL0b0kbUwtQZQ99lizv2ceixLponju04e0vnI=;
 b=zm2zftQoAB9gkhpV61+74jNAM1Rj73YjauKQFAY9dFYEBoYmabrgZHz1pfcQqFqJgS
 NAvoeLbE5Y63RkdEIwSZkLOL+p6VVouYpSX5VDORMREaO74BoruZOEDXTAqeR71vAv1v
 cp04g95FYd2yrD0GW0Zo9Suki2/QsGZFgYRrm+q0NgE4W/QryLBEzfyqJljROsT5/DNk
 nuSD29O/80k/GGW0nk1tNJjENQ9ZSzuBdnPhKxYy8dIKWRXumVXBv+LmGq+kGjtb7V41
 OjR+Tz2tx/1dLPLe/1VeZCL8/BbX5QkD852BUvPLDS15ITnN3x/UISQE/7FR4YqVMF9u
 NcMA==
X-Forwarded-Encrypted: i=1;
 AL+hErFzm8wO2syEK2cQrJYA3pIFjObIF0vizRSgDmG9mkGImr0gaJmgyIXwJqUwN3UjHJfCaETfLCDh9WM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0Z7FjmHEDAzFvH+cdBCNWRs+1wsBCWx0sUlKREHDNzEfLWmdY
 LXDvTlK4He6LjKbtvwdCnTK4IWIQF20jU92Sc5aXT+/wjGO5uMSO1OD16FndFBIMn/FgyFU8hG0
 +fkgxDR7pwEyLS9fh0WE5dqdOyn9x2msrWyLciXSSlC+oAz8BHTfYm0xhuth3s7ZOJfGuH0U=
X-Gm-Gg: AZFdTZcYf5sb49TYKWQJiJ9exaokodUSCtl9i7SK63ZJvFKblo661SRPJnbY5bxykxl
 gs41oP2ImSIyh/cneDWB1w1FdMiD0uehoSKhhf5+Un7WmH/P8z7UZmtYutJkHyqEr2gW0SC2Q5n
 BDVXeKpV74BmmRMieHQo4DbeeRATp4CAAvtGGDNX9BlJbZ4rxVlziZE7idwjpEMYPnk+aU/TBIy
 j07Vtm1ELMAWOAxADkpbwQg8HlL0Q8OA4M3gwrtkEUnkjPYl1epED41lz6KB1tV5MurZRdNJjia
 QQNE3n1zLK7hgwtT2LBwRfRhxpcC3h1wj+B8GWfp+gNGU+6UDv8XakJAdk1bn+nK9RKZPZ6pnWT
 3OdcFJNh4HOGannVDG/WU6FFAtuAR9cgTL5TSi9rt4D1VMSOjIkI162U8EYAzTmXcxAZCXipMiC
 2JwEkr6jYbgvk3yshYL46TvFk2AFh7vw6ioQmONcYfaDR/PldaEXm9LgEWGJRkorwotfUWMLXO
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id
 af79cd13be357-9520c421f0fmr149573285a.82.1797678789757; 
 Sat, 19 Dec 2026 03:13:09 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:93e:c12c:f148 with SMTP id
 af79cd13be357-9520c421f0fmr149568985a.82.1797678789295; 
 Sat, 19 Dec 2026 03:13:09 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:58 +0200
Subject: [PATCH v4 2/6] dt-bindings: mfd: qcom,spmi-pmic: add LCDB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-2-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=941;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bClCjUANdgTExybxvSVk38LxhiHJvTBw2gZJfaKrJQI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6Sn/jK83ihYuovif4xL6I44n57VUMij5yq
 DX279FTpUCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1WYHB/48yxvQ2dxp83HvTZgDZvoq1MBUZ2YirMnirskmxOK5rxsUHcqk9LjNLZKTwgXHL7RgkBK
 +OPXunhBGq3xg2nVWxXR82mQCSa6wXLTT3/34WsnH9XfQZ1OlO2TYkawP6+8ACy4bLWE6jgmUw7
 b00+ggnxHVzt34jBXGPT8fY98whiuEbVT8ilIavnOMgaGdXMdAXzyCJmOaF+7xTuNMF90EKtMHg
 AnwTQQKTWIdLFEnjXJNlpBl6Khn45ivSveG5pOjOg9kTWM0AcTHa7vLcw3h3axJgetXooXYrkqZ
 EqtZRd7gpg/QedyG75q9YemV2GCWohmnwXBVGfOHsrw58ulZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXwVpWvfvitV+F
 k+e81fh5cAql3Lxnkqg4710rwBQFe7fC9yEhvnjD0WSpsuq5v2DFeHayqmC7fI/9dSBIJ5aStbf
 JOynJcvEfcEdPpdLrI2Z8JZDtGFnqanPvMpxiLPx//sOaCqrAI87JCUhmTgCg5fyG2W0t7P66bP
 0VxCRE/AftyK6AesE/c+6rieyyL38W5Dkyt8lbYr468MwBptdOdie4FodCzn7+Oerbh6wLYPdB+
 IOaG6BmUoMpuR+tsk8WTS+q3R57gFh/QeROAv9LXiUxxuAPos/PxFyrScUuyR+7+Y0xLyMsHAps
 62ggoHjHeeS82TEkFaHQd9jHPhSKf0JoCCXSuSg0MQzvoCWlJYOVz/P2b+hRh2QW7W5aSXBtfVb
 1m9cGrp2jtzGDHiYq5/8Q+HE7iTuWWBMi9hlihwEV5jIaJ+YPBurUKvDpHCD2sBNGPbzXLClQOo
 VgDXoedtDARwcvvVXcg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b2666c6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=h4akJDAI8n_uXVjRi4cA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: gNM8Cq7j9Mh_8gALfx4_hjuFOrI10TSo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX0Xg3Y6Dk1VIa
 loFsFiD3Kf3qPQFVPYXyWRndydPIh//rbiuEFMavFk5EXoG/KVj8mBMT2s+sUCc0OqXn0Bla9BC
 gLiucxk/N8t/oeol7OaoOp35xIF+vQA=
X-Proofpoint-ORIG-GUID: gNM8Cq7j9Mh_8gALfx4_hjuFOrI10TSo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044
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

