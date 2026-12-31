Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFAD606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 04:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1cdykfZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNwSVzp8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38A0B10E0E3;
	Thu, 31 Dec 2026 04:56:50 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B9D3310E0E3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:39 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BV26MlG2874380
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=wiQu0oFYhoKG63QjNA3Xxc
 Bj85CdWToKy6rOhPjhqnE=; b=P1cdykfZJ2qXYI/E/F9kbkjJzZVMrSHWCYP8cq
 A+zjhr2wn/bzhNEqPijMuryNq+J4nEoOsYEuxySS1sqVqUEcJW8h5PDXLBD3Ta9+
 PjA4UN4xCssGmf4Of08vqADVNFVxy74u3hnksU4Wy5/dF4BYVVfcO8Zfdb3qwOMT
 KuzcqBRQj0+cI+S2GWj876P7npPCZxmPuSX8FM3PYSslcFI3cp6wIqAGaQ62SuyY
 cVdwDN3rFzZfH9gnGoZVamTHmqJacVAvIHg/dJOZyRECEhErD92IcFeDELO+Am9C
 n8d473l/Z/Vyco9hacu9x3a+lbKEHVv9RjEDBsyGSwb0zaKQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40aw2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 04:56:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3bc6cd56a05so4604867a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798692998; x=1799297798;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
 b=TNwSVzp8hUAq77vq8aNrdESXiwnx3n4AqFr2Ji/yAb3Hk61zlAuBaybw9n3VkXn8Db
 Mvj3QBKDKYLTZE1EQSWwfP+zwH2oBNZiKX84+lk88dQPIH6hLSjjLLT5I2Bsa//kS8bT
 B5aDCkEbTxNhqHlETa562r4rYt+lvZ4JPUX8+N5yfqYljNKcgaLqLsFBePrtD7eYSvWb
 TIDuAS/04Pz3iZ5Ew7Z/5viN+KTlBl43shbOFhAodPWl42uwwN6jWK2a2B95bYK1cAMm
 p1vx/SCj69mktEelcjQsDTbLdU26RlxM/FquZIszXAui01CanGCnZGGgP8sY+8oliBui
 PIaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798692998; x=1799297798;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
 b=wOEo/HqjiELytRZoDnL4kcmQJSgjF6CyYhspD5JkZR9VfY3tJaZ9RQv9hPklSvANzT
 e90cbKC/XsdWQhPf94we5r5T77OvNdtAxylUVLARXZamlFWnmQpmhY7R9lngIvkp2KZj
 wpcFi9JCs6mk3mdkPCcDxKIyBUJAPDiIZipBGCfy50zZHPZCldrOlJTnGO89epuOdQaE
 aCMD3VvvHaonnklZMR6JAIRKQoaBdyLGcd/U+lw0C9seSaJOoy9eJnMuCjDNDru45FUo
 IJw/+m0yxaZ6cCuQzzc9d2N8tQJFN5IMLWTuFy6KF0l7kJekd1Xq0KBE186T16inDoTo
 AG6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHrDYxcaUjb04ttLT3ydWn4Q4sWhJOTlaHceMOXA5ckyyz8TJNGCytCkEHxH4m1Pnvlm15cafVVzdM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElw1F3vG5SsIao/qH/lld4b8+Xz8FVvR+zF4FQj3sy/XFh/fIt
 PpEAceFsJHUdrkaL2KbotoaRyTrYZ++izVSu+i6PriGkqUi62LTCNdjJVp62otsOMNLW99aX2Wg
 Ck3lGUn7tjPbWsA84Xabi0iW2nzyRRV05Mc2ZX1B3bZbIjJMSHovgYSTGBSiOaoM6YiNyJhk=
X-Gm-Gg: AZFdTZfrUdaVzLbG1KHDat8W3HAuYy4yv61AL3XdC/yz7Rn9BKbo4TIMZ2UH8tJJPue
 J8C5kNOEiDktuDRfQkC5axPuoouIwyJny48XGf8ZNFkfebmU/JqQyryg0+hgNmY9I5CH22JkaUw
 dfuCKZ5eKWW7r/wWLJAHm/77LSm/TnsDcAJfgiRV0+/0b2lJx4h9/yUbI8Tfp2OUeII6bMbHyA7
 cCzhbqll+9XuBdMfsCd/d1Qd85pfX25Kq0QvU7HHK/hlP2bee+yTVKU0Vx55qZNRuMRTPhO2rMI
 HFrsUws9YZkLL//I9HJuufnH2km6CTC/FNXrb/i2JkJkwbfW+0elze3RtCBb61jV9jNTshHWj77
 b1OTUjyDkLOf+m15xRN+NA+f00ykXXQBA0aAC4ergQs/KR9jv5xNIyx0V1RRKAdg92N8XS+aaco
 nzFD8FVfln
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id
 98e67ed59e1d1-3bcd1a148e4mr4831381a91.29.1798692998404; 
 Wed, 30 Dec 2026 20:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id
 98e67ed59e1d1-3bcd1a148e4mr4831369a91.29.1798692997935; 
 Wed, 30 Dec 2026 20:56:37 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 20:56:37 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH 00/10] drm/msm: Support for secondary GPU (A735) in Nord
Date: Thu, 31 Dec 2026 10:26:22 +0530
Message-Id: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHbgNWsC/2WNzQqDMBCEX0X23BUT60+llL5H8ZCatQ3URLMqg
 vjuTfXYy8A3MN+swOQNMVTRCp5mw8bZAOIUQfNW9kVodGCQicyFTAVa5zW++gklKpEVZSaaQrc
 XCIPeU2uWXfaoD/Y0TME5HiU8FRM2ruvMWEWWlhEPr9z3HTGr/bGKrn+HAucUEywzLUVZSH3O8
 7tjjodJfX7KOMQN6m37AsD5pzPUAAAA
X-Change-ID: 20261231-nord-gpu-2-a157851c7df9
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
 Shivam Rawat <shivrawa@qti.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=2847;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0tQw7NFpX3xZmCThBXvDfYw7edVgEFBnvlfDHxpeWEk=;
 b=XCnF3WXANbSjmjGDlWt0rqh7LjP2jGhMsCKTnU/+w0j6eoj+q0cCsgmv3lfbKEQr8EGzQncCN
 WO9XRtSCaH8DUoLzwdYW3PYLCH0H0sSxNfvCeS30Wx0TWRoD2cti/o5
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX1TzAF3/69p0l
 0YbY/wbke08O91pKmSzj8h/yPkhs7DEmKOMvoSVdbN7aOQVf4W/peuIaHMk9uAp4Ce4oxEEW0sT
 hs9eDqq86pEQwWLHbx1+8gKsDRn7WdE=
X-Proofpoint-GUID: Z2Eu7yMJAAaUCITs8vwKv6DWH66jww3W
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b35e087 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=NwvUsi6rDWV3Nzbu66wA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX/SI9vlYDRTAg
 avkCbZW8qVspfXJFu4re0EkncxUxkzdA0tZ3fIpK+VXX/zOjMzeiA3gBM59h+HaC+HV3uBUmaOu
 h7qHypI5ywE/cuCsXgFpn4xv3IxxmzLrt+35KvBeznLZad7FVDgLANGyPMB+dPi7Tnx0N0bB9fo
 +tEPEnyR41X9Xs1A59IiRbBaN7lIwa6fCSK7lYl2KCHPcDrBYR90nYLfLgfdhOdxnr25ePIXfY9
 BHLWAQ39df9777Y9/U0DwMboFh72sBhhxMCi4PjpwGszRPoJP0MYMbNA/URxulW3xzve6BxqgDN
 SZl2Dj6Qt7mszeNj6Jo3HwVvXFsw4AS4Y/HuAobQqLWcixAkHGFkFxEmS7hyiOVagv0SwQC63k1
 5E+2mtxJN+1d9ii4ZLI0mFVxr0z5o5YBDwKL/AIB7J8W/RC8ABhQFmClmCNQBDvP2f+gNOYaeMr
 d6gxzVmimcJFC+m1ztg==
X-Proofpoint-ORIG-GUID: Z2Eu7yMJAAaUCITs8vwKv6DWH66jww3W
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310019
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

This series adds support for the 2nd GPU present in the Nord Chipset.
Adreno 735 is very similar to the GPU present in Purwa (X1-45). Some of
the external resources like GX rail, PAS ID etc are different compared to
the primary GPU (A753). So, introduce a new ADRENO_QUIRK to detect and use
the alternate resources for this GPU.

Initial patches in this series are a few fixes to move static variables to
per-device GPU states. The remaining patches adds driver and devicetree
support for the A735 GPU.

Mesa & linux firmware support will be upstreamed soon.

The driver and dt-binding doc patches are for Rob Clark and the
remaining DT patches are for Bjorn to pick up.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Haritha S K (1):
      arm64: dts: qcom: nord: Add Adreno a735 GPU cooling

Shivam Rawat (9):
      drm/msm/adreno: Track zap shader state per GPU
      drm/msm/adreno: Add a quirk to identify the secondary GPU
      drm/msm/adreno: Use a different zap shader PAS ID for the secondary GPU
      drm/msm/adreno: Use a separate Gx rail for the secondary GPU
      drm/msm/adreno: Add support for Adreno a735 GPU
      dt-bindings: display/msm: Document Adreno a735 GPU and GMU
      arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU nodes
      arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
      arm64: dts: qcom: nord-ride-embedded: Enable GPUs

 .../devicetree/bindings/display/msm/gmu.yaml       |   5 +-
 .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 103 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  24 +++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 +++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  87 +++++++++++++++--
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |   4 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  21 +++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |  11 +--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   1 +
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  95 +++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |   2 -
 drivers/gpu/drm/msm/adreno/adreno_gpu.c            |  22 +++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            |  15 ++-
 14 files changed, 367 insertions(+), 36 deletions(-)
---
base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
change-id: 20261231-nord-gpu-2-a157851c7df9
prerequisite-message-id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
prerequisite-patch-id: 19eae4ebba9eb7c93da0e670d079d6bfe2f7abe5
prerequisite-patch-id: c5132007b9278401875f21851fb16c96c6b079f1
prerequisite-patch-id: 01f6f94a2887d2217b5e27b84638f8ee375070ee

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

