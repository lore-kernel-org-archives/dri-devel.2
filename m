Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E88C606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ok+jIe/Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erBdkCUU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8AFAC10F032;
	Sat, 19 Dec 2026 11:13:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7553B10F09F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:35 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6uXaL775663
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=Ok+jIe/YTuCcLJsA
 gXWM2upAofl05nKLMCv4eJPB+UGX6CTHvhpdsnq0pTzswirR50LG9ggKjmrgRsi6
 n8oWXoPV8L95CdNHFqNTLeXatdWLli7IaZOqxRVa5aCLgcReQZq9x8VdETl7zSJG
 EGsLp56BalAkKYnSj6NFKtkCiMsaxJZvy3mYziMoT+T9Opee4eAwRyx+SlG32abQ
 +rjZN1XuCmP1xK0N3IX1DwLK1LHYVsFMbsNSOOrQFRE2DLJnLYn6hXUbTlwLeu5u
 pf2eEViD7YRw9vfOi9vr3UE7SmRLZy1912PrOa6SUf17uUjlnFFxJN3LLioec0Gc
 V1WNYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes4ww-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so583406585a.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678814; x=1798283614;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
 b=erBdkCUUceEXw3iNod1Whp5o6ppdAMk5u6y9O0V1rAEWi2GuCunRKH9xGqUM4XoX9T
 swK0SswtBmlyuLaNNF7mTQLlGCVnmSCnTPHXAgeDOTepnjOp8ML0QOYtZSP/Ex2iEXD7
 wMW09kDatFrJfxOeGleG2GkeBnNyGA+dbr55L5/JrZln41fs0bX4UCDQBeNrmFcuVfC0
 geyjZcXUQRSUEY2bmvk1ipeM5MPaTHsTu3u/a2pE/7+quCIUcGMzYinQtNnSGCoBbf3L
 Rs/XEFIOG5OV00BaVwUL2ta5ZXZAF/Y7Bf10XjkiofGsAmHxac3sp728h/nW18Kd+lnm
 pQ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678814; x=1798283614;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
 b=qRKFC644eMRQzj/3xXiE5f8VDmHQ2Z+20zoui6TDmYOnIrHAAoCffM8ud80DX4cqI5
 t11NycMD5j3ajtjeQz56ke5d800R5Y4sQVKJempJ4Xtc5C/9ELQyZ5jed8/lJ4r9C6hW
 kYi8FPE0Bvww7apb4LJk4oWqBJOoNGR0RZ33NcDIPk/AxyBoZvMDQUVQ8AzSyI7T+wQF
 TfGk+0wjN3NnVyKkPgDDuCBN/6BaX+o5I9RmNJ7MToqrjTaXJqeJK1rNa5aK7jo7p7i3
 wF7xZjbbJO0qD6me76sljzqkKXgCBqk171xQ4AeU49jB2XxgeduVeTlx7akFgqYBPcVX
 hvVA==
X-Forwarded-Encrypted: i=1;
 AL+hErFasLBIiXiVgYOnCwPjOCQmRyEbpNg7YiQ/286VxfrDBhjJXX5ncyssqAZ/fQoVg2CAK8pRH4VgUWA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG5jZJ4HmeIJnb7riJ3gq9FWEtY1F0oqkSxzPsJDzIguRBFQNSq
 BMzwb0KmlVdfHfgba3lwU/z3TuA/lhYB5rZZz0bsSREB9MeaoKj5tYc5wEoSuKNRoB6kTSGrFcU
 Oqfgbj17S1ppLOVTt3mUXWN9L0OZ1Y8J8N1/DMI+FeaS5nNXo3iK0X2rbOKhF66SAFaoYMFU=
X-Gm-Gg: AZFdTZcstC6fpLfqq0oWLjYDF2XJ7NzDSmzhxsW/XR6E7MAplfxZOZATbEzh4cZD/Sq
 z95vv1deevppGijSbEVDHt6ttX8qJ7yIceBwq+2iPoLQigK1CWNm5v/UJ6rgLASwduYa2gslbwz
 YGFOqIWOmfRW9Uy0/Fr1YF4Ime1W+Wigo7ufaQ24yA6wJhkYqYiogKaLSTJmqLE2cG0Rna7cAWo
 jpNLn1ST5Cv10lN/C2mtdrDhj7BCF5m6OLoUVMqGLSTOhlMOfGH0MABGZ+2XebFaSSUKG9QBHpU
 sfk21ugByMMqzFr+LrCSNDsVGQYLjPyda/DwTwULzHhoXPak0O3EsrkY0MvX+ZJ4J6QDZUP7PZ5
 AIJHTh/N9H7SH10UbW7zkQbnQ99B24V5ucPDqrea55GOIvme5YDRPnUWRTCD/8S/sWOzFwZBbrr
 vCewIV3JPdWrLRk0IzrWCHGP0InZ28P0Cw9XLN9yFBMcEtQrc0eSoyhjltAFPpIZcYc9xiMx/7
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id
 af79cd13be357-9520c3223d9mr150435985a.71.1797678813807; 
 Sat, 19 Dec 2026 03:13:33 -0800 (PST)
X-Received: by 2002:a05:620a:294d:b0:94c:9c51:c9cc with SMTP id
 af79cd13be357-9520c3223d9mr150357985a.71.1797678797583; 
 Sat, 19 Dec 2026 03:13:17 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:13:01 +0200
Subject: [PATCH v4 5/6] arm64: dts: qcom: sm8150: add MDSS reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-5-693ea967f968@oss.qualcomm.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7Za2h5tMY25nVsWrjrOtqebcYv3TZ+DR/rD2Dnkcx++a
 8l6+GFLJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmIuPJ/j9ioqPI6QQ2Nftf
 T6yiV2s7XHljxvcg+1jCfRUud/fyKIu+G0kzDa+9DF2quX7xQYmlrF0Flq9vTPNn11uqeLCO5dq
 q+aovQx6kh6TfX7IrVPw+kx3/v/tct356LFFhS9PznmCh9pZ19sd1nBPXBYkkax49sFwswkymtL
 UiL9A51pJPWyBiBrOUuPDHDPvjf2LCMhaF3BXc1Ft0ro9LS0950zfZY9I5JSozr35I9NtqUbRjc
 vppBz5fn6gLzypTF88z945x7bp4TOR4ycx7ri/3cHVPPv7XN+7SD78lESfiRKKq49a+XqJ8W3/p
 XqYz6u5hgYx8gjqhbtGGn12XTn9deaVQ5ZblzmORrf91AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hABao9_NemYS9kLYyhWhyK8nqjtU0qj2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2wP3PFJVgT1I
 jqVUgM5tuilIOIe216H/yY00goCL/uPpSi0F4KJLGWV9UsNrhROrwsqmgAX6uW6Z1Pz2WEGw2Be
 qErIzUHTBQI60sd9bpcb7uZN8ZZp9IYLQg/xhy55cmDstilcern2UVpm+b0c+SyF+vnqhGDtCDn
 fr0/c0nJWoC3EWXvZ0Ny1s89A8ZlEp8cWP4qN6z/voE43H4mfnmYqp8XomXjqeDPpj8XAEBbb3i
 KFylZAQeFQrrOojm0Kz5x3FjWBWMo09KPWuf7gE0JcrBVX6pbClO9VacvH54U16ou1G6VE+bySc
 0LadpF9RNZW9XaQSNr54eOmAfr5TWnycMafAqdlbDPt+wCzOGBaISZ/n78EY8VR8Q46OWOgh+eU
 vFI3NVj7dzBPkkiPAG72fQDlEWtYAA2Db5OxvqRUaGf1oRYx/IPAmNGBEgt5CFd3vGeUqkLCv0I
 esh9HEYboi5jO3YbTJA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b2666df cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: hABao9_NemYS9kLYyhWhyK8nqjtU0qj2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX6tV+JVh13BUy
 pzglBZoCtwj+qGwVY1tyomb5dKKztLdYILbSm/124UxoTi8tnWmmpTPmtn7dco4B2LkubV5fDnM
 h3akTl76FixK+BskEFx2bIrMVxMM2jU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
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

The bootloader can leave the display running, as it does on the SM8150
HDK with the display card attached. Describe the MDSS reset so that the
driver can bring the hardware into a known state before using it.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..d33846b7ace7 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -3832,6 +3832,7 @@ mdss: display-subsystem@ae00000 {
 
 			iommus = <&apps_smmu 0x800 0x420>;
 
+			resets = <&dispcc DISP_CC_MDSS_CORE_BCR>;
 			status = "disabled";
 
 			#address-cells = <2>;

-- 
2.47.3

