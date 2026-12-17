Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844CF606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DSj4/Y4H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rr0Wrocx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5CCD112EDD;
	Thu, 17 Dec 2026 10:09:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 318CB112EE4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:24 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH9ANPe1013568
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=; b=DSj4/Y4H5X2iSdgo
 2CLDcDtkBgRlWEtezG3WN7SsOHfsFCBMoO3XHBFamzHMGGr4lQEP0ZKVmVL4FR3Q
 MIZt5FnDSK53a7kmTZSWujLPuJfaF+t2jcC3UKcyhs81tMnAqBy1/xxF8mK4Jzbv
 2PrdBOQ2Zf7K9zWZav9sIOaNhIxeCRxBgRjI/1xmeDk9GnSrfhSvKGyt+39g1OfE
 WEuYWYjXaonySa4qpKfR4Vek3rfuZIdB1j0EZJb2MQ2VltcMlDMafV0zZe1ZOwnr
 V0ceEEMbuy++FkSLLKI8hfk+1zfU6/x/mOLmJtg2qkcfMi7tw93sqweorZN24HrE
 fpdAtw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg7n5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94e09c4d687so100736985a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502163; x=1798106963;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
 b=Rr0WrocxELfKYlpdJZixYYUg8jwMPV7gcojFUhXq7yP1K2wRdZUcS63uJtAD0V8wBt
 1OmIh70BWqQXGtRXELIeIck1hVy6SRphA064DFeAeG/qktI5dRw7RVceZDNV9+ASGdS6
 mbHLDqP6Ep3Wyz74TL3oMYEIInynFkFRi2uOXP5EUdeVwFG5crF2eLzSRauoT5z6OeU0
 Gev/RDXCE0+pE/yMB25QWsHFK05EatC10FkRj6fCwKcVNKGzMIfeisV9ZSPHn2KknxJr
 Jam8IkBauFwyhlfZGU/5dDKTaK+wao4unuZljQ+jPUMWLl3K8MpNZnfYU/59HOWdtvxl
 yxhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502163; x=1798106963;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ddEJb1bYGWqOeOO+Km8ExuOcOAaZ1szoxMx4sHtfEAw=;
 b=miNzNYqKpfEu/O8uwGXZziYkxLWp15VR1q4RfKDxfucYVLNi3bjmy8Luc+XU5LKM1e
 exIIBe11lEKocb7bD1qoJPBEbSs8NBInsgCKAG833P3Hn89CbpYm1fUKaSxFWl/qnRXq
 sWXybVDAtjDHEAhq/F1qyxAiW3OVvHpmmwpkdf7W0ASYWklg+RI9VK/vWFzIlgruA8Gi
 4oaE1+DsIhz8M8F+N1vViMUPOtWACkV6IEAjKzpaIqA9i57CYckyCeavNIaNZ7G6Fzgg
 BPOIlqdMrkuaDHXV3rTVTgWogw3v/gxwhf4+jocBhXtWbvgCKmfQhjFCiyncaocTWseg
 b41g==
X-Forwarded-Encrypted: i=1;
 AL+hErG6TYsxfOqHJtfQBkUxfzQzF6YU/lnyc08nH6iIadMAkw1/DP3eLzh7ifNtYScIJJZYLYA5o8tZycE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEY+oBeX0M4F/bKu7jdNnCscjL3Pyf5HwEf27ft47rJy2ovWQ7k
 XSnIM32t1y2dEfWKNXnnYy5Lxn+JNKWFK4dSWjiNFm4wYpQ56YCIYtoMZuSjzjGX/yE7v1Iz4Ta
 6OUEs0BGEfDKnh4HQQtFpGCWVc4s9qhqvfxS3cSpwep2xfplbk7JZEcQDajFXXavY2CeIlFk=
X-Gm-Gg: AZFdTZeehag6ij9sexrHTTtXN7Y2RryflNtngGUr7mzwV5dEN1EW25quAsNZDiK6/Qd
 8+y1zJ29C6gRTPJ2kBB7VEcXSleGn/5ugIk/OpIZ6ggV8IBrgQVA1HlaNysgouE2Mo3rZ40tO/3
 SkUyD22IJ0jFt6kJ64MCrdZdSdeP+fAHG5snktM8H4Wsu2UWyQ+z9mLLt7E6VykcfkWDIkwTF/4
 RTayQaoipvg89tup1IwpfsS2k0C5OQSnXH2PDxOC0qlOgh28Mr7ngYEMm2OAa5Y/wmPW+o4lIbM
 jU6hYp2Qf+1utEvCk0VJyjq6tNgd9fA2sXm5SwaxnC29WbG/DBC9NwV9xTDsbyXTcI5bR2K5A/Z
 Lo1ijRL+y1iGNpAWNxRIpBYjynX01ZZvqAS5wRNh7PvyCSU1nMqaMnnetMqhrctNvokJhf36qV+
 UDcvQj107A9h8NiLL/LmK9Sd67ITtRS07skybItoXMuUfQqbS8t86bji3xNj++39iPOfqyLAMW
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id
 af79cd13be357-94f0ea77d6bmr222648485a.7.1797502162657; 
 Thu, 17 Dec 2026 02:09:22 -0800 (PST)
X-Received: by 2002:a05:620a:4083:b0:94b:fe90:86ab with SMTP id
 af79cd13be357-94f0ea77d6bmr222644485a.7.1797502162183; 
 Thu, 17 Dec 2026 02:09:22 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:20 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:02 +0200
Subject: [PATCH v3 6/7] arm64: dts: qcom: sm8150: add MDSS reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-6-19c16f1f2afe@oss.qualcomm.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=922;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7Ha6ZUJgTdpjTWQV/iyxV1r5GbJunwW8JqkvzZYGBsc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bylsPKc7YtfsjM321vvyNzwlX9bNUFRy4KXoqc9qryt
 mBFmX9EJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmsqWQ/X9SUv2hsOhj89RU
 I8oV7jcHf3pwzL7qhaJRwsmKzcmZm7mifylx7ckOTg/LVF46jXV+V5/6t5aozW+u/9er3LAqSGF
 3RmRpUNMcli/2pdlX8uxzerv3VIcoiK/sjHtT7u+mu/LMPU/GRM3zxvfd5lVOmD99sXWK9U27iP
 Q0rsl9wVUqhtJcnILTvLU7a6SaPD/67uQ+8G/z+pgagXPnKmrnr1xqPufmh6iXM79vZzzS1391k
 rX5hkepkiumq/O+nfZpvtFtkZs5DN0pjAnpwQaMoRYrejdpijyZptf3xMNa8G3j6iXfv79VOSmU
 krrcV+j83fT6tCzuZ+VX54hbrG+4pOg5O0HwU3bevv+qAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX4c0zsJWq0Vmv
 gvYRGjCOXviQgSB7hKE3n2o4QsRJ3/bds/cA/u3ZjnmFSuD3pwoeXmc9JPi2O0wTRYjKKAo/6iL
 ppnilPQJYYg5Zlvgqy4/m0hsSB1cc0o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX2jhwQriyrxtg
 FQFkDy/jOVlTT2Jozvj9pJfAKRTYOLMqkxJKldlB2hbWKoDjtORe4rFhL6pYS4x+4VwBuiQpTmD
 X8iY9eA0p9CDWmmJwJcB58JpZ6N466cTKCZehHfcsfvToSRGDPG9jP+GNudg2SzX0OHvo8FSZCp
 Zwg8s7xN/KDtyT17xzyGdjn01EkfJOvB56wR+QFs75FfXOf8HgaRkWBLwqIcW2HRg5qwThpkEVZ
 vZTR9ubxTgf0VR9xKTPdUEIZqbCgl9rOHKLGdpBNzKOq1xJ4LBrvDa3dwwvWSIWd8AM7hmkhrvi
 F6ky+xG3FOBl/IfX/cCjcW9r5PoAyqU12v602/KCe9PS5vvCD4jO/Zn4UCG9xAgaNyI5PCQRS4t
 SqIR1Q31jp/hNSepSzhqAlHZ02fXXRHWnMi0e6d0OA5DhA20RAwC7daXq3TelMoMZmmjK2UvFHn
 e6ffybyqnU2va5+DpKw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b4d3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Bz10KyuN3JYNdhx7gBUA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: MkyTcf5GHCJnbquCxVGJLfAx7MxnNIiD
X-Proofpoint-ORIG-GUID: MkyTcf5GHCJnbquCxVGJLfAx7MxnNIiD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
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

