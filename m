Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABCC606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gVNIUfyS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PZFoYKWm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85DDD10FF2A;
	Tue, 15 Dec 2026 13:35:24 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20B1910FF21
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:35:13 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1AjU1238340
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=; b=gVNIUfySpWLJd3Xu
 Daxp3cIsN9kiMzx+XRTf5/bfKqxBXy+0z/bhh0BT0wovIZ/CBw4q6Fcabi8+NT5E
 t17Ylne2ti3cKNiTIWyTIuHBf+sAiTLpA3KR9VGApDrwmF3wzIGu03nXUcbp//8X
 eG4micm9Nl6okO3GgjkTIof+46YmF3yZsIMwxNpRqwZwIi3qiy87NAMHhn27A+tU
 eC+dOtkt0RXvrS18pVt7MWuRbQgD7M5pwXAT3y4rhqFiqt4GtG9O6e91aLKm35TG
 sPX14CNt0ONhMrp9NA+Z99FFvAU/wYAx3lAL9r+knz/cUMepjaCblDrz/f+HyG67
 Tn6q1g==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj5a7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:35:12 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-8eeeab248d0so505929b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341711; x=1797946511;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
 b=PZFoYKWmL2kuntkwVYTFgxWTcCb3S5CvFWs/rB5j8cB/frkDXmuIN9vTZ2w0RDKW/+
 g6Oqqrg2kTDX1TK2ww7VgftiQGoI7Pnax8U94h3VIJTvwWL+dhp6sqfR7KTVogJdnqeT
 jG0w9gzEjYmBRoLR/3xjgYA8b6AS+weOzo54u+Xr6uHXNfiju7/h+huG4nwsP3wvmciz
 dXy4gNMbWPCokaxYi4VaikxK72FzJPkLEBXICh16azRzLYKapjmV/17K7juzE8cwgV6u
 SzXCC9Wdmsh/R+O/cMKpO7U1H+UfRnlk1g5JEYfamKC+Xgi7cWnFgQsObhQ7spup9IBe
 iV8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341711; x=1797946511;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0wca1s0AyrQxs3JwftMBZRGmgmxoUNTOcz6AM2/JNYs=;
 b=ti15eJljuziQtDPXMCeklOFcyA4/uEJGIzfFa8UF4hN9BeS6jJFRMUxufEnl1h8wd9
 SlEpOcdw8u6QnsYGxjZs6ulltBTl4PgLp8vLzPJdISuRlkk4e0v5q5ZAAita1jz2pf9A
 r3Mo84m1swXNdVP1novlLuVPA0kIgwzfk+kd4a0yPbOv0dUGcgS8raPIk7Ef4TUPSSBl
 wF5kPBFrkkY63MFJ2bSBgNe9+8OHVvg29GOPQ3qw3i2L/ppybdgQ1DmjXJn/PW3hpFbq
 jqXfeyAqnQidRT62Darl3cUUTn7lW7Qnf+DnrgZFpVfliBnAFKBhb9ubRBZpPGE7JvKJ
 dl8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE3egcw2QY3JF66O/ov1OW6E10c+wHLBHikHVwzaEtueEqwzWpmzmW/rZ8W850uL5/S2fPrzCAsuxA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHGmWLfyR6YI5aCllkxqX80u0gIPff3L3zgkt5MQWDn0TMpt6JP
 I63XYvNrYLoS3VVNietmkHbMx5RQqTJxws2U+s6cnKmwSkz8f6jEf82+u/tUi9tGYBR8cbM6Q2E
 /ANsA14GlEwzdgvvHw1gLKaIJkTeCENFCXU4impwrOGYfrZK9SLHiIqBXrhBINMaxWOhy5TQ=
X-Gm-Gg: AZFdTZckJQ5re8J8cmsNN9P3iC5EdYwMeUDkRlz+KY/1XtVWD9r8sOgsmn30BT5ibyi
 lgnwmpwQeGpUGfs/uCfcUvp2BVu4cTJbnnHQ85Ogu6u/43gWWsekjm4cSjWX1BMYbr+QlPthUU+
 Fx92WCDJbeNtvvqI+9NeZxIWiDDRsQjaFW0Aoj3fWNppFJ4BbOatPACvFrajq5J0q3N8F+fmDyn
 vPTuYz/1SLHo9jZrNAno40qtfpkUMlvmWSy4yl0o3g4c0E+DEow2gRjiAxFjBtGrHTv474yNQqa
 4399U2Uc3pkaQ3/m2pa7MKn6p9R2kwalOcQ6J0T3z8En+/StTuhYCuZeqrZbcRXbK/2TqQfJ3La
 7/PcNMdJFOG/KgC/PMAQyay7hE7JwHPyg1oGPOg2MjoqtV3GNz+Ru015XgdTTtn2nKRPHaNtwUQ
 ==
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id
 d2e1a72fcca58-8ef4f400175mr1722042b3a.30.1797341711289; 
 Tue, 15 Dec 2026 05:35:11 -0800 (PST)
X-Received: by 2002:a05:6a00:a8f:b0:8e3:a91:c217 with SMTP id
 d2e1a72fcca58-8ef4f400175mr1722019b3a.30.1797341710829; 
 Tue, 15 Dec 2026 05:35:10 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.35.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:35:10 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:42 +0530
Subject: [PATCH v2 17/17] arm64: dts: qcom: maili-mtp: Enable GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-17-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
 Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=755;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=DqoqClNEm1hXXElUAcz3ciRakq0kWX/3CTRWLMvr7c8=;
 b=uIfQ9mTkLpf5Iw2gbOOBdqGk24ZcWlEjm/7fW6LQdf6Mm2M5XoCIYpyaJ39cB3tr6hViSfNUy
 2iMG4+lUOuoBWH+mUsM/LmihnIJFxViqhraj1817Jj0zZgIXG7RXG7R
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: hLBg9py5h9HzM-Gy6oAk-vDF9eBpzI_-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4OjMUv6axVbZ
 jpJOXF4hazc0rn84kAj0GN2yTNDLx0TiA77SoTKbFj2qCzLgWTJ+dZct06Ynx067s5xv8bJD7Jz
 I9xmxiSkDeOcw2Irr0Ke6tlvHlTFka+eHd/tyxlmnF8ErDgOrNxK4YZRtQmQNKrmMnEBi+3zRz4
 Ny22pUhICn7dkrUxe5MGrlWynLQto+4abDC5GN7xrv6dvsMFS3CCPNAETx+mzXHFV351K1sBXbm
 YwnhIb5NUkbbKJJDYQHhMLVPJ25V0FameLw82Uevq9vqrUiDwFE9fPPFaZGKALaCBEJXko8ByoO
 LzUAJXfOwY6ZWhgox4sL2/DI86+Ybw5I8UyPA9quB2qkUdBzdPEMsNgDz5/pAqV0Gd5aa45Lhi8
 +V19C/xJ050fjJ54mZwDLvcPYUu1Sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfXxjGz8gGRIbUw
 ORauMAxVyWxzGwZvY3kQBZfgJ3UeqYCPX1crIEsCGJFhdSPRFz3lc0bTzt1dnkofSgGOD9m52yO
 Eh4bHXE+Gi5mLH/qbDmGv9wZmBPc4cI=
X-Proofpoint-ORIG-GUID: hLBg9py5h9HzM-Gy6oAk-vDF9eBpzI_-
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b214210 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=bOBbJXBpTyr2JeYZIkIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150053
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

From: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

Add the secure firmware name property and enable GPU support on
Maili MTP device.

Signed-off-by: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290..411873efdb53 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -805,6 +805,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/maili/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

