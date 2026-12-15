Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E385F606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xi9vAsMg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aXJQE83t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F53310FF16;
	Tue, 15 Dec 2026 13:34:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BEA710FF15
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:40 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1VKb351413
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=; b=Xi9vAsMgnq56dJJ3
 1tUmY0Pj79gcJPUFCyu4reeXcgOPYaOId5OCrUbYFuW4uqm8Yq+Ohq1p8OPTHt2Z
 +8WK0VmXPGKYeY5QhWUghNqJRRkm4zwFRbrTV/CJNdQOnMopLaKq5qYTxog+76uw
 qjZUtWNwfKN7JdZRBbCk07X+pTBjNyDJbAVbv4VCZpUJ7nRh8p0VyexkKhEiGgNH
 92itj6KY3RUzR3Zuone99mwQqupV49h14OLnPhmI+PVUVRtxtaPwF9GLD0liZLsr
 KhsKz+gS3OucJilP43a4/nVI0keftOpvbnjb+cKDA+KYRUaJtkLZ5Y42IBRQ3c1a
 J63JVg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6guksv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:34:39 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so1275673b3a.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341679; x=1797946479;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
 b=aXJQE83thdzFafa6DGkOZ1TI+sGabYh4AsRPC5vZGL4jcExjQquXpXZ1UeLpfcCWkK
 2XJ1gkV2PM985tl2/fFCi5om13oJ2Qql9zJDecVlgL0eQVBTLMReu/A6y+PoaP6Cob6M
 kslHe3Zi4ae0uMd3f+971M5WD+Z8JpKN6ijUTghqEkc6o/ZgeGu2Z/l0k2tpXF9xoeJD
 Zb9ocbuM/jxjZrl8kUuk3cYT7lC1pUlTTaS2eHPoNIfVnX2Fu2GGdQwUBHalEbu6rcVD
 tzS3mc9tSgiR+CwGpF9oa+F2iPROHFm9qIQLbt3gv/GsNZHuEiiyVEdfJ92xB3QxTkfO
 /6uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341679; x=1797946479;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lqIbowQ6PunbAYUlQM3vRY1yAi7Tgyw2bQyqgU8JqxM=;
 b=WJj6iLZsKrRFSE1HMaj8uUQ+dQ41qUB910cbbB34d+KdQKEyLkkQ3TU8CceUxA5HU8
 7v8GGoF327SN3bpuRkQN7jiYZury4TTIm7HWlsPOLSq7LlvhJ//FGcdN63IJ+CeP36zL
 wFxNJuHd762dqLl2PqaKcs5+rlyXoh4GysVFtjtbr+B5Cnkj7Odh8+EVGaEHBIEIu6gy
 W0hbV/l9G9EW6l8J8edKPJsPgYIqTvOh+rOMgjVowR+t2eu9AFhauhMaMDxO70ZbIOQA
 vZxoqkd6b3SPxaTYA+M5lpI3QCykiLM2+ncuOY4fl8JJqwDwk1EoWvJYRWd3ZNQI1SyW
 57mQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHPb5EhyoBBW3kyeXhkezgRzX/Cq7PJVhYaqd1hTvMeOUxVbL3ipaKJ8+dVBd+Hn2tPAfFTvKnplzg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1W9IgDQ1D59ysJXjSNx++Cefr43pFoAS3K55fMVPvYQLZl+L5
 /S6546HzwANM/f3lgN2+R78Ir/b6HkAR55Gf4NRvnSPlEaF5HcUJsABZGdzNUWR3gopLUH/f48S
 ID6GQ0Tkpn9hijHQJz3tArgjFKet3yW2qDxN10SnjdX/hO5u76U/a6t42O8JNbPBq7RLjnWA=
X-Gm-Gg: AZFdTZfdluWIirHb6ZEQ8n5GhGFmCN99TY1KQXhycZXPlN8oodjQxW+8BSAGz4GJOXY
 LObbg7zZZcxR7VQmxtTQxecBjJvT3UzM/DXHYUEMhtclzqF+K6DCKnbA8vYVErx4phZWo2rBi+Y
 l22u0XzEoTn3ugJxnN2y/YC9NbPYR3fgX72qe1qeOk7Pqa/Gw5Uutyu4nvzZcNKlEhP8bNuSzqU
 M1UPknqMy3hHYfAqTsYkVwyfthXcolSsT4l/otmJ/EYYFJ95AxfVJ3b3+nxjhGDJ5lMh+gMbZ9s
 baF4KKLKXgw9UdaeHtxzAVCZGQGWtHzOIazq9qqz9uS1SjUmyY54r7cihjyv+uc/oZvWxmQFSgJ
 m9CqG7N0K38CANeXIFZKERdfsBxsE4a1Y3Rp5cEEGYiY2mrIIERBsN8Pav5/MG2I3P8uKQv6tjw
 ==
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id
 d2e1a72fcca58-8e9ea5d5d55mr7400658b3a.49.1797341679162; 
 Tue, 15 Dec 2026 05:34:39 -0800 (PST)
X-Received: by 2002:a05:6a00:2e12:b0:8e1:9dec:a1c0 with SMTP id
 d2e1a72fcca58-8e9ea5d5d55mr7400616b3a.49.1797341678635; 
 Tue, 15 Dec 2026 05:34:38 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:34:38 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:39 +0530
Subject: [PATCH v2 14/17] arm64: dts: qcom: hawi-mtp: Enable GPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-14-25da554ab8bb@oss.qualcomm.com>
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
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=743;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=tzh3D1027NZkp4yeoEafsHS+TOZ8hHGfKIK0HPuXWSg=;
 b=bNqK/NBjRRtY3EayWWOrINTPg0Y2UNKMq7H3hrqyI2auCXj2b2R4yEE7cSm7q815RdfuMFpFj
 fHMCsHV/NI4B1Qt52qlwDhsrKON1F2GHuIeGpai2MgwWxNFocw7UQO1
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX06mvVrQrYqec
 ecPnBEZseAAGyH7MfOSH4wKtYP/BxD4CiVYE0aF7NBt48OJ36R0V/Vb8qg0hp5xCL4WpKcnjuEV
 nqTtXo6O9jNveTp+HKwmoQBGAa15BiQ=
X-Proofpoint-ORIG-GUID: JL4MYTwd-RPwmXzUi1wdAxZ9uQSwaAjn
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2141ef cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=fF9zt-HNKniO5dK11HgA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: JL4MYTwd-RPwmXzUi1wdAxZ9uQSwaAjn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7j9RaAXBIZ9M
 MOtytZMZDOSLEF6oix+tZsGroNa+AMZ6WNra8VD7nk4PpJjjn0qgITYUx8OHGdoeoJuUlMeuBt5
 ZrgBYUvUfvA3ShlKtoTbNn1kli1T1Pg4zjQtD9AiKuFM90YiMCYBIGC2CjRchBvS00yO5OG5v/p
 Y9vtMLuDkTnLah33aMR8vANhTiI1CGed72xGGh0honbYZkusrd9gHsM20oJHqPvGpjN3EU+aZ+o
 9zSsuxv+dpJxpUiF1JWlhHRNGt9C9qat1bQFJ7qc66pWula+Su31o77oNiLh4AcX7li1oFcmG7z
 eFp4RaRYpELkcX4LO8LYBu0imsLf4CXM9CL1Gt0g3NF+WG2bCnu/qXaIUufL+aFhyKSXPOLta8M
 ezSNIHAgwrp4UYy5s+WlGvYllVJweg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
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

Add the secure firmware name property and enable GPU support on
Hawi MTP device.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..26559b1f03e1 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -780,6 +780,14 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/hawi/gen81100_zap.mbn";
+};
+
 &pcie0 {
 	status = "okay";
 };

-- 
2.55.0

