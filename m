Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2DC6606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ax+dI1fX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 13D5B112EE4;
	Thu, 17 Dec 2026 10:09:49 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9BBB112EE2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:20 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7blKj1859713
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=cnUF08H4CGCwvpDW
 7ucm76GWFWEKpE/LCvE/mYX3qJM6FrB3qa68LF74oEJWfMqK9NJhmETFJAOYAwKQ
 kJg27GIUYQUM1Ajs9OZODyFp36lj4ykcBSVx5wOxOgZqoZ+JUkUk7s+hvVELhDQs
 iXtab7gRcD7aHSL/eY15Tjai9yUAl+oblt98TvEva6aBcN6FlaYDsLRZwINELk/V
 PpANbwsccdNus/6daliwTCLUCW6WOOSOa8JuKOH2jhxp4aGUVfY57d+dPCMd+lOE
 nxCVBk3e9fd+GjF8LPdGemKt+N4tx4yp0F6XxBbFB5gJSMjThRYZmg2bRUsHoBx3
 Fgd2+w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3xp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b075c37d7so136535985a.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502159; x=1798106959;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
 b=ax+dI1fX3dGQIdyuDBz9bHGBffCAqlHqWa/4x3cM75USv05rhNjR52dXxYUbtAzIet
 l6gsU9YPoi7Tti0gho6XdqvQSlM7runqb34dT7+2hK1/UVhYL6mpxWoCn4dD542ZL66q
 ZYSlJyIU7ROR4ciq7zR4KC83w4k6LvL+QnSBIfdABp6CHS9mybMZSzMgUC4g1E0ilSiP
 ltAU88SnTY2srm6WkS/6bsGPot5OFzPe9A2rkkZkPdDwxtDRtnehXXXrkzynzZRiagj9
 jsiztxMBAl8EdrIKIvQIsYRHXu0tcQsrW4EL7BGoUrvsZakyi4TEcACWO+qF95I/r9m2
 2iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502159; x=1798106959;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
 b=dZAxBAyy1Q9xhmq7Gl3LKZUN8q3sQbUtK9Ojxyq+0Snnxh9JhmE2r3+hzjiH4UCG7Z
 y/IWzChMnQK2wRgAVDoNBLBmCvyF36nIx6xPka1N2O55CvB0HMVWHI/7NMgzmQfz+75B
 vCW4R/dwGuJxk67itS8YdOGXahbiOBJSec8O2t622mN2okMJmuS8RvzAYgZghcvHUyGn
 AzCXIqa97mSbMWye/q6CuhHnMP0HAd0Y46ms+H/daRp8WCWzk6imBNl1UNgRwuB0Mdfi
 CFshwZVWXXH1qNjHdyQJUk501Y4FUVyy3h+TFr5ZHQMDayA0lVgTmcwsj9sjeXF6358s
 weDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFSnwhUfNqEucOWhSr+xBqtD4P5LKRh+sQxAosv1juzZx1as5cUI0Tmy+osR4nTiIykRbeqbY4idbs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPOQZcL0qw8w4x2pdDsfmSxn0pPOpuSM7Ng2YQdOTq4djWO7BD
 KFSjShgZn2g1FgcQOixvkG9ovQXz9sCG7X5is5L6eT4m4/ym07UMm0yAFMDZHy4z22p+cEhOwsY
 FSbyO5NhFD7NfO3tJOtpr1Z9Mv8Tx4macRDMt2+clJWJLeaLfFRvLL/H1dGZqPMxxwpI/+Wc=
X-Gm-Gg: AZFdTZfzeHuETRZVTuvlFyUjy3XeBYDCJbQAEkZemC+xnVy2YWkJ1wAGX3xHyg1vaaT
 LZkOfo0KoSjzH0irutgltFCAqdmTcT5yqqo6R3eICdpk/1CxoNNjSJ2xv7+VOrtEFL3aWlZic4s
 OxMdcLF5nqUoKm/GtlqRVRlgK5BVzpo292L2O7aXtZYvFo6wZqYeY+Ro5K+s5QpBa2Jqao5mWa5
 wbhzXIm6xgRxcmNE6W5X+PdD4UoVVjRJElG4mujPhLbLNkT/OZuqq1qRblymYg89V0ECYhQM1e1
 38Q8FvVm2UqpPUV0dCGfky13cmWiRjlZuZGIE29fNYcTYWiLERiqsc9RPg/cXpkc8GKNCuGCcMI
 FgThKq/2z7fO2plcFt8mvB5lkDisjhW4vHlLJshxbasX3Vw54uHBrSvOyUeL4aBU5ukirsUb1Hs
 HNTD0spaPKm/S0ES9bcmA9Iv6ViZ26aNSsawZScB47nHoVrZtP/BPCE2OWFuRgk7i5aVyEPmKP
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id
 af79cd13be357-94f116212f9mr201488385a.26.1797502159427; 
 Thu, 17 Dec 2026 02:09:19 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id
 af79cd13be357-94f116212f9mr201483885a.26.1797502158947; 
 Thu, 17 Dec 2026 02:09:18 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:00 +0200
Subject: [PATCH v3 4/7] arm64: dts: qcom: pm8150l: add LCDB regulators
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-4-19c16f1f2afe@oss.qualcomm.com>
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
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCKYl3GKQvCdYtLCR3YZ4Uz6FOPo8HxrO2W
 c7+BzBBR5qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1fYSB/0es67vtOcHQGvqacL6JbuST5kYU0ffguMuqhc9ZeDcUGi10Qy/75qNXSjJXm64Rb9Yt7g
 eqRHeFy9rhnqcWqiNXj0FSPrOHrF7fpj2+WLb44fYbtQim8lu8XwA8bvPRvmFNkYcajQmKev4tq
 RpolwKR+g2jsA4zf8Vn8AXh5WYcEJWdwhsdkM03qDf3dzPHnQwiNF4kzkHcSbuAvL2asvREAiTi
 kZa4zfD3Hlr2jcH1HA9VpjL0P/JIurahUXo95NcCPIY43kdvy00jaVe2TfDiJqIFJ0k0Hh0nhrd
 K0EbCQoUf9F0kqSxzUALEyfe0oMV2wiKciJFwqOJWxTP6RgG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1Qg+zEMT0lnW
 4/DF5s6OnSDLfubxdGtDW21zGgHYNdyH/flK8EmgYnNVZSb/aWk8Nli17vxI6W4IBbzZpznEQ20
 ofbeMUNnhOLTGk+npPJkB3bKwkUNJyg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX1X9Il/ieDcSf
 wauruxc8U3FTgMGGzTZylkdGBQ0vdjAPxLCqED0P64AJ++VsZLTCis+QrtoLWSQ1MxCexMXskd2
 UC+1MKp+rcfiEIdAUFnVN1RY5Yt40/i1X4plCjCrSU+jJaMv5Fzp81De/pHu3Vwc3rT/wzHqR8a
 K1MH+oJc0GKMZ4uR/DJF0UInlc9woSp/9YdnmSQZ+lat7rTSoLVu2Dr/oeA4rq6m+QxnMZyHoyX
 atGrVl1nmagrlpn6VCwOhtfKvM2+SZahg572yT1h5+aTqD/9MSsESdR05M8ZdA2aXNQcYNqPpJX
 6fZFxtCsS0OM13+furfvw8RrdjzYMFOHxPDMmqXvf6o4uHlnoXHUj7e9V7IIeo3Dg3Nw1hCga+v
 WwHWEkiRkjYoVrLzLc1c6iRJG+HLVBvnZDKU7Ni9ZR6f43LeBrTUaPOAiumChTOPsYSydxkN0fT
 U2F/m0moQmQm4sb9fcw==
X-Proofpoint-ORIG-GUID: 5b8tIsEof9Je6zttXJ3MydLUUAou3lcX
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4d0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 5b8tIsEof9Je6zttXJ3MydLUUAou3lcX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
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

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3

