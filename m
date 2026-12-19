Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043A1606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2+oCAyS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 540C810E11B;
	Sat, 19 Dec 2026 11:13:27 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4BAF10E11B
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:15 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BJ6ts8J4061719
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=YVM3Ely0eyWpt+kJ
 U7Fhl+VVq4V6Ea9TduVd6zQGAPazvTzBKxreNQFD+Y4kPFHRhOBi0yk7co3wz4DY
 MyKzh25tr17wmU7aOOQndZl4lasZ99fB0vjA4Jw7Ze1YHjpwd6rqFWm6HMAYqmjg
 zFG7Z0LA7xhbIgBfydxq53DAdN0ZfUzpp0QyZB6YdChxJtm+l7Y2Rxh7QY7IGju0
 883P00zbQyFHLfO3FRSC0/57ZlqMjai5FYN4TSqHjfuB61bZjtkIIiSnB8vEtssN
 qs32Hfg3sUUoF5Vq9WqF3vgGGhPhdL/WWr5tNmami/M2H4S2JlmPeAyFm89a7w+o
 xXaRLw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540ra4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:13:15 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94cf0da7f56so683958685a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 03:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797678794; x=1798283594;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
 b=V2+oCAySqaWYfLcUVF/GXQI38ArV+XFYsMXpJw75tU/Wt8jv5F///5j98ruNXbTwqr
 o5o6qxsHGYVgMtV1Toehn7/Kmn8XfZjqWmMpzykkhnzVKhAI5z0S9lRvxszYnofq1FRw
 KIib/7hIX/lDzrI9rtr2xfXNGjHnCl/hxIvNSxi42OwoPBGMzsOPmJ/NL5UjjZWGj+cN
 44m2jfVl5rH42fCKw8k8pDJHGk10nkfmp1cyQkMtehkOrdVg1qTE1A/sgHsuRIUU9B7y
 iHswB3rv7WcZGvYsXLk/iFNSqoUhe2RM7Fk/YGbBBJY7UA5JN/kAG2Qa7mO0PsVxx1kx
 ndCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797678794; x=1798283594;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
 b=JftQ0Ds2/nsj1FguqHn6SjkVeQvlzpUDLJ4BlTnmFbu7R9ZjgBPYDdXsTZH9IMQrSQ
 s2HWUD9Be7DVlsFd6b2aaB8B6c9huIbVka5tu8rSvH/FfxBa+wFCSx5AMc/+T8rK88pK
 tutki/QPeqoeFwdnttn/VUoKcOfrOEu91xyaovwTG95dv2Nv+FL1IDs8dJ5Ev4N140o8
 Z4vyNEEJAttE0hIZFxrgCRLX5pejHqXylcX7JVqYiRYVaErbqC371WHH6OplcoMh8KUZ
 TdCbyJOhkp3foFEq32AGuRRW0KJcAG3LzLyVsvdgjKiEz0C7uXen46Cfm1/4dBziqxSp
 q0Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErG8Ht6wDebvdTx7vhetibbpfd/y9ZITzwa6NStSoOCuoRz0sCSNVagnssnptM2HgnNAeSNpyHvLPV0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGEhC9XIS9n9CIz9U0aGQoqj5u1ICmV4irTknQ4LXTT1+IZl91r
 bzWb7RxDcNGt0w0uxsyIG9JhN15MQ5lfbCClDSKoRM2IoICorfdP3O+sEjRh7S1lzK2KhCfcOEg
 wIs7EaGf5kLeeo7wc1AItYMbATEJk+qOgZf62+bfKa5xpS2SyaeGc0KtTVV0F9W28wE522Hg=
X-Gm-Gg: AZFdTZdiHm1tU0Y43xFtqylm/mxi+ayyIy1Fdc6uWqt8h/+qxCFYu3RwdpIEIUmmS7J
 cc7cX6ff0F1Ji6Zmiv4MR7qIdZFdrMX3uANIRMgdOsQwLvmlW0dNSgLCuw+nIstnPoBqvno2sYp
 kG3WXonJw7JvQab6g8uQF0MU/rbLPPCib1IK7uRbi6xjY4GUFkENkVur8afW11PmQCb52dw+rlS
 uR9Bu7E7+4jczEexGMIyWeX7+QxzTYfXdjpSSreGcjX9vtablriLTwhdw5GNV8Nq8Eh5kzVpA5j
 qd1r4MJpVh0KF0tGoHe4XUH/MM/OzW/eRc/RTP1Rc3821Mym2zanVnvabQV9enWslXc0XfBBmHd
 MwJng9gOKBnGZ23FpppQNu6pEqiRdehiOzNzpiBboY9ChObb0fMqpApe8+CPM/yhv4EmI+gUQK0
 JjcGR+yeqS5M4t51Xv58lGhPbwlkSZ6DmFSZKbB98gqo007LUUmLzth4jQ8t7COhLyXC/gjg6g
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id
 af79cd13be357-951da0ba350mr229418785a.11.1797678794112; 
 Sat, 19 Dec 2026 03:13:14 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id
 af79cd13be357-951da0ba350mr229412385a.11.1797678793466; 
 Sat, 19 Dec 2026 03:13:13 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 03:13:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:59 +0200
Subject: [PATCH v4 3/6] arm64: dts: qcom: pm8150l: add LCDB regulators
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-sm8150-display-card-v4-3-693ea967f968@oss.qualcomm.com>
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
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6gW5NBu1KMH4Ck2im4QexwzC77D/OLMzoj
 GkNfUxYP/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1bjnCACLK4nYebqzLGvUTJrfDxstNFvUGpC7lBv6FiCOLaSEO7zO6nNkg7wxJLZKFxLCeCF6NU7
 72OmuRZ/bnCiocCO59GGwD6cK4Ivz8cqS8Cq5Q1mRuu27GmINbec5tklZmR8w4p4PnAm/FEAEvf
 6QQ5ajqa8iEIFggoOKh3wIz6788XQRgjuzGzHqamkc4vcEbiVOI4OJgoa7QJcoJtNwV4u7nsd8O
 /N3LwoTeBsdvbknkF77awWoLjqf6HFIqj8TeHJRN2+AvlKjOe6GTeXf//QuS1Z1oI1s/32vocdd
 EmW2hc1zzkjQ9OcB5V9ZJuYJ1y+JM1qT1SUAE7f2juAlzAWQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzPJu54Xa4KcF
 K9imDB32LypKSww1U6AofsPmtKpLesvyz3nKg3zoOelRogHNdRbRKhPGdYNNI4GC19EC6pdSO9l
 ancbcCIMqsnYCCJVF6a6vpfXMmuLCOZCTSxrv1GiALiO+FnD7Gt4gh013IdFVJptBHJFafEx6ed
 xebmpf6I5RivWowusabkrYnVibdbNB8I8FosydKyMr4dSfHI8S7p1KWtarbpvAeH90iNsUpTW+w
 BwdkepMOe9DeRQfUCygu/tGCWVJroMjEpfBFP4E87TZQF4XeyXqWP30Yu3KJp2zvzkcduauxQl8
 z6UOk0pn1Z4AguPUSH3WqIJ4xJEeEDZ8UjzvjfAtKIRGVvnJL/mdxUjM5d4XwzRS4i43Vbfu6X6
 jkqB3k0l7mKpdaMZT5Yf3cD3b1CqajkGkqa8irklhm2YedgLZ6b8f8Gavzrw5nphug3iV4LVdiN
 +P0nVE7x7LNA4CdM1nA==
X-Proofpoint-ORIG-GUID: z51IJQio6lCqlgV4n-4f_qas4GEqFTMY
X-Proofpoint-GUID: z51IJQio6lCqlgV4n-4f_qas4GEqFTMY
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b2666cb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX178X3ijKnR4X
 UVhdJZBtNPORgo95aygqw7lrIQTxecoQuhc/fTA7pjuQjMG09Q1LkJp0aIpqrqfwiPVqOsIG7kS
 5iV3CGSFQX/1BJtiMWJaBsjpJSKFOQE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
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

