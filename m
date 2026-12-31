Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A15606A691
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SbBdploC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bsdvgir6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A7C210E833;
	Thu, 31 Dec 2026 00:17:29 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CE7910E778
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:17 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BUIv3LM1443509
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=+LPMmEgVO3s99FW6PrycgC
 0pRUW/ytWrcnFi4AwURsY=; b=SbBdploCLFULcOm9sr1e96gDuDVfK8LNW4RHRy
 QJSNl2UVm1mEElXjaBifNSKP65qs4yZjs8RQXw8e8Ru/aZ3pbD6/+2lBAHEYdzB5
 4mNcLCgud8fYYKpA4hXs+jmO4YnGaarQAkTG7fenPvSBpGxbWNC1C4nLgVsvjqiw
 2Xw91Jx8KC+FJKY2v8a9WX7V3ZYA5q67RI9IrikahwpTFUu5xZ4mIlnnUxKScxfM
 insPdWiZRf4IPP9B8l8qYjKPX0lXX5hfxHjuDGRahfYQt7YQJDKDJ42kU5evhY+V
 nSg8Gp4Iz7UB6h6iQE60y5TCWK5froPowI8f/UmhXNOfPTeA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawkxvw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:17:16 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cd66551e02cso8853941a12.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798676235; x=1799281035;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+LPMmEgVO3s99FW6PrycgC0pRUW/ytWrcnFi4AwURsY=;
 b=Bsdvgir69Y05TGa4lUBMlXbbIzt5FA/Ix/sRVBZ+56T+ZVVwhJTYA0jqpCK6leOy0v
 8JUqQcDIrj9fhsN0eti+///bZ2l1e5kj5t93zaUeT4ilpctSyS3UQpokXrSAyfBZEMRt
 fMuY8YKlA4QAKhIe0Lr8k7rUwS7Eix/1NIuQF/S/I+zA+PZ6H7LlhUIr8zqsxaK/OuVU
 Hbkk99OeHkRneOpFbU21UIVuz9RrKi77Qi7/pwX2uMbEN49wAR2eOe+vfWutqTQFlyrx
 e2u8Nk9et1+Vldy6IArEEd/90qFFM4x3T0UsultJ+GNcAF39WFawCF4+GvZ5+1bSR2C3
 HIcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798676235; x=1799281035;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+LPMmEgVO3s99FW6PrycgC0pRUW/ytWrcnFi4AwURsY=;
 b=Z5wq3zOYQ3pGkf7plZ9ZYtvPKyVSH7vyemEqQN2R4ul5UrsoCdEFpIsfAuo+dXx6yD
 QZ2FOFTEJp/bb0iPwtUfy7i8SJL8xV5BDYIZGUmxBNYAQWyQ+fArTt9tfBLhbUhf3nvU
 dTymTpsMGkdbffDPRnxxyuuZLEADjGhILHIqPrrJpLadvlb1/3BF7/b42bG5ktUOX+YX
 hSqbLD4qBRzavbIQgyfRQ6eMkn2qiPFyleAWW4BY9yhC2j2XElceXByl2xmRkN147mRF
 iocq/VtrjKh7Wb6WAHdgclUOadfVqgIfWn1MwEWIfbypoxSoIflEUIL5LZ0cjjd1h3UZ
 zzMA==
X-Forwarded-Encrypted: i=1;
 AL+hErFan//uAMXxvG5EPIBCtmCHBuKFmGfnwDbtrWXKfa1GjwS6Br4uREzTl2SB1egVOimHJc+7jPNrUMM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE52GvctSMRmbslv4tjl2abfd52VbB+sargp5NaAEym5b/bUHxH
 6hT3o0jaeA8zlXs0bnR5JB8XGDSv5YwS4stlmDZflWt7MirR2Ii5hgFRsWgBFV2qEeWxMFZC7W6
 E/po+/u/EMd0y/Odeyoey1MHq5s2WMm7wKePCpKqjRNRnE+rdmNc9M+E2drSPfdQ3zsz0r7w=
X-Gm-Gg: AZFdTZd2nyjBBJ1DGTIBRW5Cz9cRrbAbeeCe986Gv3t4Z4EQe9pukaqIjIaiDyJqyzp
 xdSi+SChPhv/eDfpr05ymXfp3RRoLoLvz6T+9wXG6ML6y3OXXqnHl44l/654ByhREVryGm6MLKo
 uoJ6HvB9JrIrqZsdYBxqOFz87p0FRWcEdPj/R/Xto/x6CiaaIRvd5luMwQrSLOGu8JXN7eygwQV
 GNtZ2yplGefeCWZTPOP8xeA44mI96pfTkbLBvT2GvB6B2rbXEIJowsK97UrVh3TMxGBJ9z4rPy6
 AnbHJYTSwDXzgRo1xdHekTXVJpU/8aAvoATFe20UgG5ValiH1K9jG/QT1RI8f96BkRYUVtGPQMN
 UPp8zkuo5PbvRB+XXsiB8H/CynzmgplgrQYf5DugRvi7L8l9SDhAWVLzevTAxQC/lhFRC5PyHuF
 lSuDUnXHwI
X-Received: by 2002:a05:6a21:3b8d:b0:42f:d44d:dd34 with SMTP id
 adf61e73a8af0-430dcc3faa8mr24620253637.18.1798676235193; 
 Wed, 30 Dec 2026 16:17:15 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42f:d44d:dd34 with SMTP id
 adf61e73a8af0-430dcc3faa8mr24620229637.18.1798676234741; 
 Wed, 30 Dec 2026 16:17:14 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 16:17:14 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH v3 0/3] drm/msm: Support for GPU in Nord
Date: Thu, 31 Dec 2026 05:46:58 +0530
Message-Id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPqeNWsC/23OwQ7CIAwG4FdZOMsCLIPhyfcwHhhUJVFQ2MjMs
 neXMRM9eGnyN+3XzihCsBDRvppRgGSj9S6HZlchfVXuAtianBEjjFNCOux8MPjyGCkWIKiSVAF
 vG5TnHwHOdirW8bTlAM8xk8PWRL2KgLW/3+2wrxxMAy4sYxKtC1cbBx9e5ZdEy8bnrPw5mygmW
 BGuuG5Fb0AcfIz1c1S3Va5zKVhiX4DS378Ty0BnuJGSdL3Q7R9gWZY3Bm6qFhsBAAA=
X-Change-ID: 20261008-nord-gpu1-7e71a91ae653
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
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Shivam Rawat <shivrawa@qti.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Aastha Pandey <aastha.pandey@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=1736;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=K0ONkeRcNMIvxZ5XZyaMifw+V+N7jJvFlKIbM7PdyuU=;
 b=OcyNvzD2hQrrjBh40at0UHKLj0Bo+R39g1vdIiRsDzHtWYS+HiMblGxp5PqNRhMcsF515ceIl
 99SLKuxQf49B65syZUSqiiZEcM/wN7WBvw2GOYFwZGA8BAnBhni3TlH
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: TwehE37-qP5Uqj_8Pc_FxETpfWLQn13T
X-Proofpoint-ORIG-GUID: TwehE37-qP5Uqj_8Pc_FxETpfWLQn13T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX564QdHZTpXNr
 /wGosMImDDJJiv23+f1fI+zmFmpCprnTZdM6e3VqQ1lzVn8FUMzGnftgh+tQj/PTjrNb9pon1dx
 MI4V/RxrIgflA93FLvzl/RdmSb3ooC4=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b359f0c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=HjK-Ptuau1OWnqH45uEA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX5OM6fN1GMlMZ
 5LTfyXXewrFHNTKIIPpATklNIXWGuHWMiIpaPswFnqKLPVkvg21YgZl1LR+nAH+3DfhEWB9Y9E6
 H2cKg7Y43TTpXyess1kGY1MuG+ULPyPIXAK0Hhe6JYoJr9gcYfUqqXkGaKpjlOwUjrLpTRBnGu8
 SiniroZo66tMY4qvlSfShEtJ15bMX2EgWg9qoaQQYJgKrSvfzunewxUZ6IoGCcOARzzQfFpoCNo
 tG3jbaq4VPojeRxcH3aeLTepqgk5LI8w2APZvcBkEjW2gcHCEOXROA9yHyISJFkGO1zPwP1ltft
 uwpkAymfcd4+QQd7tYJi9gr3+TJ7VOBc7WJ81jxvv77fcWnMiYT4E5Rt9acP9ajyoLqO2Jjvnn0
 HnuL8kbwCNpWiMKmGvDyLOLKo6pO2J11g9yEs/pCxonNUVLEBil7iQGI0/Hm+VFT/URPOfcVC7R
 22U53TJ1bnoL2hDy1Lg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310000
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

Nord is the first Snapdragon chipset with 2 integrated GPUs. It has
an Adreno 753 GPU which is very similar to the existing A750 (SM8650
chipset) and an Adreno A735 which is similar to the Adreno X1-45 GPU.
This series adds support for the A753 GPU. A735 support will come later
in a separate series.

Bjorn, the remaining the devicetree patches in this series are ready get
picked up.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Changes in v3:
- Rebased on top of next-20261229 tag
- Dropped the merged drm-msm and dt-binding doc patches
- Picked up trailers
- Link to v2: https://lore.kernel.org/r/20261118-nord-gpu1-v2-0-8d6d9908b7c5@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261116
- Collect trailers
- Split the GPU and GMU nodes between nord.dtsi and nord-embedded.dtsi to
  match the existing Nord layout (Shawn)
- Moved the GPU cooling maps into nord.dtsi alongside the thermal zones (Shawn)
- Fixed the GMU OPP table to match the clock plan (Konrad)
- Link to v1: https://lore.kernel.org/r/20261009-nord-gpu1-v1-0-a06a6c57bde7@oss.qualcomm.com

---
Aastha Pandey (1):
      arm64: dts: qcom: nord: Add GPU cooling

Shivam Rawat (2):
      arm64: dts: qcom: nord: Add GPU and GMU nodes
      arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  79 ++++++++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts       |  12 ++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++++++----
 3 files changed, 279 insertions(+), 32 deletions(-)
---
base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
change-id: 20261008-nord-gpu1-7e71a91ae653

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

