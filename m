Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7037B606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBxEQbvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M0q5Ez5W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEED310F146;
	Thu, 31 Dec 2026 04:58:15 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDBEF10EC28
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:51 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV2NWO73767324
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=; b=ZBxEQbvKUvH7RrM1
 mH2IXhPvWEdgJMmljCd6ZVT3w8DHb11kmfFKajJc9OspzJ2NiV0nmAEARk1oQhHA
 mdyNH4Px+AW0YIV3NjrzbHZlwfClCZV3g3brkk7O4n8jl4ceD9wDtHGVezBqNPXF
 xL+JruuLFga5KtTtRhtEfY3dhQ3T/wam0zX2BW8R9EkPv+V8vFwdTD1M+oiouyrc
 XKf+7PzHqco+5rKHjJXrZdkltAv/yPcltJ7W8K1dBxfeRIL+L8WBRKLxZPE9HGxs
 1KHwT00aQMwk4+VFS0vSrbL7CiQTcCw1WpQqinMz8q/LPDj3w3ZnQczdPvltKrkg
 S4/05Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com
 [209.85.215.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gra1n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:57:51 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id
 41be03b00d2f7-ce3e8479190so7994792a12.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798693071; x=1799297871;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
 b=M0q5Ez5WzGVpGbpdK2IFzndr3An18tGglSi3P1F88ZoBgtlLppY6ugmDGlj0LiiHDT
 xQMlZCfCGYj/OG1sByOnp7CNbrRiS1+MhEkn1oFMu7oanwaPfpC7/z6JC/7tL32ozDT6
 /WbgHZPQsZ0Tn3BhE5/7b3LFUF265oiNJnkpFsVAtrvYefKc545vk77WA1JHbHueBpKg
 CvvgP54jgz+DcX0BWvo8qGNA9fVaMRydnTprC1Fco0KH4CvLIhh4dXGiGBtYfBihxT9u
 Brw6fMOmQw2MpvjyfZUWRFWHqXAvE6BUOzSgjqFFQJ6ZmVXTjfsB5xr7RsK0wTG5QAqJ
 dsEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798693071; x=1799297871;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
 b=HXFUnT07Ywb1Ovw524F7+LUnV6xTq4ZF6GvjUY+XEsMM241tZ1n4Dh6tBw5gnInlVc
 rkWRu4hU/wJyZRBSNy8xh0gO4+lYjxLeUL1HM0pJ/n8yENX+pGkv/jzWPPXXotxlhW1g
 nfTIGPSTg9cZmfjwNZFXKNwVyrb1Pdpv+7sskAcs0TUbTHXiHxAJz0UZ7NU6exqxcl05
 +ba3cDF1fPhD/p030r39mSJjOSHuAYCo2+AUVgMt6fNwi2jD4YuvodV5HSmHuavTxyTN
 gUFb92NbVfLCHMqRXu95BdfKqkGcJI0BmvbiYfr20IqwMmwUKvHCwuTXEHENeGLVwuA3
 rlBg==
X-Forwarded-Encrypted: i=1;
 AL+hErENh74IWbFWy3hwfysI+iKPlMNxnQPLVOxaPP5F7ckCo7+vF82CPnW8s5pDQ+5vzbEkqAmL7EU6Grk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEZa1ab0n/FP1fVsaKQeENnQdqJ/WCBpry6e3O8NZHO8ymyGF3U
 CjH+aaFCu/PI2701UWdBWZI/R7wa29o9wWlGedc0DOGBJp7K+cdQmrD5EWH+t6vJFwG1E+TUv3r
 D7dq9c1IL7f4yV4WCuv9JVPBQOmceLy+wNNN3DMu9wHjgJ8BcKuVttc4QZKBNlxAxPdP+yHA=
X-Gm-Gg: AZFdTZddbK1CpJUVfSFuaVK3JLlvYCzI0PBxXgLdYD//twS5yQ5ZDsU9Bn9ArYxkMbr
 h6TEy7hPPXne60VoKStB/ovPsRF98G5IIGigTIz0r2asVNvdJUBdVmc0xxPVtQO4IBZz/qauTrp
 0fa/WPuttx33O/5xBYMAdRDNPKkIKZ6ZS+0QAWOc9pHKXJFNgrSQJsx9Nweype2j2D7ghfQ+Gep
 54LjrJFHH5KlQaYML+PBGc2v815hYckUKMuBh9okEVoHWO+eeBbI9BcsGy2nj/+RJAt1RBuHM2b
 mstZnVXw1uD04HmUSMmnhbjuWJ2RQJOL5Nq/DjWy/zF6OOot4zVR17GWIT5NVDIT8RNmnQUnch+
 DS7gFQ+c+pF741jzrJEChochuJ5gOXY2E5ZqDq1Xs2bWPP5Ng4ABmA/X9O6ceC5DRn/AF4p7IX0
 A+Q7kybked
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id
 98e67ed59e1d1-3bbf927da8dmr18765201a91.3.1798693070680; 
 Wed, 30 Dec 2026 20:57:50 -0800 (PST)
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id
 98e67ed59e1d1-3bbf927da8dmr18765174a91.3.1798693070208; 
 Wed, 30 Dec 2026 20:57:50 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:57:49 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:32 +0530
Subject: [PATCH 10/10] arm64: dts: qcom: nord-ride-embedded: Enable GPUs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-nord-gpu-2-v1-10-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=1101;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UNNFVS7H9mSrhO+CeHPTHeoZ+HJTZpx/LErWxey4Gag=;
 b=XOP9TbdnO/ZhAyrD9LUyAEjzgcREAFbklmgYGlPI1ilvJ/c2wS8fx4AyrQ/7QODnHLmARIWW4
 ZuyFx7vYrwqB56vhbyLxD4xWM2OkwqU5CKFzxjqoDO6AoXooIl+N/A+
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX5U3Q5B+r29/I
 u3HbPXczAq59nZCjg25df2ZO+Xr2WYmeoguA5mUi3aPIOyHfUnvIMPx7tGFjrqr0ytRqSD1HFFN
 dGNKfbMN3O+GyxAzrYGZlQrfU2FSknk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXwWjPG9ftDTZ3
 lym3DHc9H/MlvlPDymQorlfVFWDCa7uyxUoN7uXKZjvAQ7QHyWDkHipTOQIjDnaKh204ZPS3167
 KyqAtSIMyxPh2xEp3WZM0SuZRneXPyj3SYT2kiifwxscOE3wKNrzpL2Qwx9ofMSgV8Db9e05tvq
 zZ3tOadZrLHfTwEuf6GRU6fu4jL09qj0QwlVHLfM1PaK34iOIRPsTm7LKhBYno+WMODL+5tomvN
 fCTcbgk4v2OzBsS8BzevWYqQhf23s2U/fypdy27QyD0wooAYfAEsA6nooJi/Wb4qp4lv34/JTIE
 neEh72vqMVH12nGxHLiPnKXfFc6B5UDIaty1lMj/F6+djpH8XQ8wYF4CUM2tESAa90GoJT3YraF
 ds79Rm1P8u9c1SAgfrNdw5T9PFBHmdmmfZl98eOPHFnbiyZKqTAMXfTp75m8ckgz4q9RMHvso1G
 hlXfDO4X6drr1chU8kA==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b35e0cf cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=doS3iEISOceegCkkCwMA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: fo8rBJpdNp-vmv_kzDJ0V2WN8LlJJjBi
X-Proofpoint-ORIG-GUID: fo8rBJpdNp-vmv_kzDJ0V2WN8LlJJjBi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable both GPUs (A735 & A753) and its GMU on the Nord Ride Embedded board
and provide the zap shader firmware path.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..e5819e2b0495 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -622,6 +622,30 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
+	status = "okay";
+};
+
+&gmu_1 {
+	status = "okay";
+};
+
+&gpu_0 {
+	status = "okay";
+};
+
+&gpu_0_zap_shader {
+	firmware-name = "qcom/nord/gen71300_zap.mbn";
+};
+
+&gpu_1 {
+	status = "okay";
+};
+
+&gpu_1_zap_shader {
+	firmware-name = "qcom/nord/gen71600_zap.mbn";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.55.0

