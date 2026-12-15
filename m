Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7F5606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eGdYfNPb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPI+wenc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0B6310FEC6;
	Tue, 15 Dec 2026 13:32:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3C5910E058
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:34 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1YHf1263462
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=1+62pNl3AFDLrrXJO2ZZwc
 CkTv3La8hkk1eyVZbL4vY=; b=eGdYfNPbuu4rkpcnrQdr23yV9U+c6paptv0jOQ
 qfnjmzdtiV2zGEQo3dCxJnxwgpb+hutGGppmsUjnjbpq0Hf3xfp6z0PjGK1Xxo9C
 GODQSkUxQViEO1t2N/SAvWEUbeWVM+9nOJ47kSqy1UfSV4RpLnH+ZUlKZbCuICI1
 crARQGsTDxNePfck0RPFzYMpHuGA5seiGjqFl0mt8Vj4KZ4gzrWcgkERiwFqI/Zn
 m6H5DIHoSVtX+OysOSOtJsxOHHsOH6KfW6HyFIHk541iDRIvaEsY5YhoTJbap0G0
 77VVckIvZ6yC3dKjbTPenLTAwB0xhfRTBFBJ26vUCx8xWHsA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31e0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:34 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id
 41be03b00d2f7-cdb91e288d7so595573a12.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341553; x=1797946353;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
 b=fPI+wenc71gUS/0hf024qtPEvUzAzFTnwyt9mQZlZvodzBrqsmMYGFbuhI0z3/c/iD
 ++dSwcXw3a3cyYCjk63gfcPi455BBCl5LipgIn+oTZb+sYDd9YF0x1FR49+FSbAaXR4u
 wCB2cVWsDpIFxTw3L5hy5y5s4JF/H4CZi/8ujeawU8n0/PWEO/ogs+dRcWkhZLpfRMS4
 8Zjw7kv9bZJlHLRB7v0T0d0yDM+mT7BAht4qn5j4hEWU/bz0gOEOYeHpNrAr961E0EXh
 VktL6nwTyoa1rdM3/VbRc72md1xxU7WINliRAFSK8gZUCBtQndJZ4NrJVmbSGHCy6Nbj
 kHKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341553; x=1797946353;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1+62pNl3AFDLrrXJO2ZZwcCkTv3La8hkk1eyVZbL4vY=;
 b=ho1QqJR3teylGHLHgpDiyKMMGwjL5/ETsBVztGfhdTOxhTL5HKl+aXU4ajuSn3fBCk
 vF7kLG1TrGmZrrNZ/bCgXtThytELQpS7Hl3grLBLRzXixAnclNUyaEOPPuN0y+RNJw2R
 J8eVTP00bvu6cdlKZvjvJKPi+6vhvFLn7HIfUEVIwpUvgrX+1TTtIZPeWQQYfqKTHqf+
 g/duR1baRV1+Xjrx1lWwLqE0Lb1PoB6Em6ehh07E9hxQD+C6s1UsC3c4YICjm/n1gfjk
 VejlbPSDqY/J2XsWI+de5e9BKd/WYN58NIobTD8sM7lTDKeQClT5o5wjTETwqYoUHnig
 4G9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFNWSJ4ShZBQyPqXqtDLl3a5Up6jvkFdmRslySZe7dsZQBs6vxMts32HaDP038DNXJLdwNvGeie174=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFlqnUw57fzR79l2gtYK9BZX97xS1+UMmLcG55EiefvMBPBwxfU
 9Db9Zit1KhBpuuLRl9WGJy8moNgvgAYhJeYDO2QEb/Yc5RNLf9MvvhQl8j/iuW0iFjya8LxBr6t
 Fe+HyUxrgfQQ5yL9UcevdLe+ML/uxKETcihffpHjKpqlOX2TjvlX/A1/mN1VeSuuuLsBPrt8=
X-Gm-Gg: AZFdTZexf5PGFSvnbGfuLL9Fqc6viY8+n48z6xMVe2QCMrPtYpPijgVxgBeZO1SqUBQ
 9FQt65MN7UEO8yJUy84b4gZUAJB/uHNtXLaDAjU4eHquWtJZEPW3YbQ2aSQvfjrQobYwQU6Dp5I
 8ACpfSQe5ffaQjagNfy8DGAAEb4dFFKgk9fjlxla0fvAp9rwA69EPa9eYbsOsVxD2cZl7OR7dnU
 tmjAh+9kpDKP4L04Csvrsm+Ag/Quateh/3w5kBjE1wnkU+J9ZcnBiJwjZWZi5zSYTaXRl0WX0JF
 6g6NTKmXuZvXZouJzoKXILtVgDXiM2gnNw9hf4m82d7MQppkb/deaHWi87ToqI0GEaPTwtgY4Tk
 ywHV98LLyrh/2T2ntI65pOKhLSbh9BFTcM42ibveN5DI7BSeUco9ZnSAAGlAfE4KJmJVk6Vt1gQ
 ==
X-Received: by 2002:a05:6a00:23c3:b0:89d:eb23:4e83 with SMTP id
 d2e1a72fcca58-8e9e9bf9a15mr8038086b3a.30.1797341553047; 
 Tue, 15 Dec 2026 05:32:33 -0800 (PST)
X-Received: by 2002:a05:6a00:23c3:b0:89d:eb23:4e83 with SMTP id
 d2e1a72fcca58-8e9e9bf9a15mr8038032b3a.30.1797341552343; 
 Tue, 15 Dec 2026 05:32:32 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:32:31 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH v2 00/17] drm/msm: Support for Hawi & Maili GPU
Date: Tue, 15 Dec 2026 19:00:25 +0530
Message-Id: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAPFAIWsC/22OQQ7CIBBFr9KwFsNQSsWV9zAuAKeWRFuFtmqa3
 l2oJhp1Q/LJvP/fSAJ6h4Gss5F4HFxwbRMDX2TE1ro5IHX7mAlnXLIVAK311dHDuaesMAJtZXM
 rLInnZ4+Vu81V290ze7z0sbF7fhKjA1Lbnk6uW2cN3jqaWoGDIAmoXehaf59VBpiJ1yp/rw5AG
 S0MWiX2pjJGbtoQlpdeH1PxMj7JZeYUz784FmVLpUGLkv1yyWHg710F5QfPEy9B5AqUldL84ad
 pegB/qvIAUAEAAA==
X-Change-ID: 20260811-hawi-gpu-05b4ecfc3c4c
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
 Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>,
 Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=4046;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6ItCMxs24Qeu1hvBTgouyqfFdc5p+I0FoKjpka8MIrI=;
 b=LhHc1cok51kDP8U/Dj3zHrxGWkKcfag6BLUmzIriYiOwFOFy78V0cXoENTC1Z/y3vWYoqSVIJ
 uxCqBu1MSnpDnbwIZqc55K+Bb44iIGn5KbYVJT0Dschj8UDQGrrYkXs
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214172 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=e5mUnYsNAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wI_w4vvK_Hr1TrU8kOAA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-GUID: Av68uiCYhXY--KHcaYQcT93pgF515in6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX+5CmA5dXyh/o
 tQSn44itGW6f3aygiEKDXkgnvh+MZ6ek2VdlyLmUyYxLi2ShOe/VCSbJM2oUSNhDbZ4+v2QPF3R
 jmmJ4UuSQdp6HiERHXa/tCZ+7fIKRS5uEWuD3fS73d/zmegmAfmvVAErQY8iTDt9SlyMS67fjXO
 XcUO2OqjqCs6XXVIOHohkTRSn0GZd+kcvDJzNv3Oxbmxq71U3LyB6AiT3Oi10dacJM2o8K23isP
 AGiFoic339ogbWS83eoy3a76Ug2gpIH7tYWoNQK3HXaRVc0auB4XsCj1LDuWDHH1d/bq3qI9IpD
 67KEr8PCWQqgB5AXyX75vb7YV731D7EOWvSYbbiybHfxTTvab4TcdVPeQJ5QpZr7qTq+gcQYmNp
 JnRzbp6MasAE2BQvbvAIZ0rtlibqnxLwsaunbQLl6Q0WvvEMP30Kx3kMeKHG2DoiCYRyNdIxKvk
 vzkpVzLYuY73e4gMRbA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX2CR+D8L5PNxR
 UPE/9uWcZ/D3zqPSm+BauDhgac9okaZtp3HzAN+niFjsvKWimdEAuC8XJuvCmsjaIRh81zAm5Va
 zbWEbz+3cWkWy3QcpM1TYx4T7WG0n4I=
X-Proofpoint-ORIG-GUID: Av68uiCYhXY--KHcaYQcT93pgF515in6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053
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

Adreno 850 is the next generation of A8x GPU present in Hawi SoC. It shares
the ADRENO_8XX_GEN2 family and slice architecture with A840, but has many
architectural improvements. There is a new block Matrix core (MALU) which
helps to accelerate certain compute workloads. Also, there is a new Bx rail
that powes a part of the GPU IP. GMU is now powered by a dedicated GDSC
powered by MxG rail.

Maili GPU (Adreno 845) is very similar to A850, except that it doesn't
have the MALU block.

Mesa MR: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/45384
GPU firmwares necessary to boot the MTP boards are available in linux-firmware.

Rev v2 introduces support for MALU GDSC for the completeness of DT
description of A850 GPU. It is not yet wired in the driver since MALU
support is not present currently.

The GPU and GMU driver/dt-binding patches are for Rob to pickup and the
remaining patches are for Bjorn.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Changes in v2:
- Rebase onto next-20261214
- Drop integrated drm-msm and UBWC patches
- Rename the GMU power domain from "gmu_mx" to "mxg"
- Update acd values in DT as per the latest recommendations
- Correct the A850 GMU compatible to qcom,adreno-gmu-850.1
- Keep the existing GMU clock order (ahb first), use minItems to constrain
  the MXG/MALU power domains and restrict the power domains to cx and gx
  for all other GMU variants (Krzysztof)
- Replace the "memnoc" GMU clock with "smmu_vote" as per the latest HW
  recommendation, in both Hawi DT and bindings doc
- Few fixes for Hawi devcoredump crash, GBX RPMH table error handling and
  clarify dependency-vote variable names
- Support for CLX feature
- Include new patches for thermal cooling support
- Include new patches for MALU GDSC support. Update GMU DT binding doc and Hawi DT
- Collect trailers
- Link to v1: https://lore.kernel.org/r/20260923-hawi-gpu-v1-0-0c3c79a1a470@oss.qualcomm.com

---
Akhil P Oommen (9):
      drm/msm/a8xx: Fix crash with devcoredump on Hawi
      drm/msm/a6xx: Reject malformed GBX RPMH tables
      drm/msm/a6xx: Clarify RPMH dependency vote variable names
      drm/msm/a6xx: Rename "gmu_mx" power domain to "mxg"
      drm/msm/a8xx: Enable CLX feature on A850
      drm/msm/a8xx: Enable CLX feature on A845
      dt-bindings: display/msm: Document A850 GPU and GMU
      arm64: dts: qcom: hawi: Add GPU support
      arm64: dts: qcom: hawi-mtp: Enable GPU

Bhaskar Reddy Valluru (3):
      dt-bindings: display/msm: Document A845 GPU and GMU
      arm64: dts: qcom: maili: Add GPU support
      arm64: dts: qcom: maili-mtp: Enable GPU

Haritha S K (2):
      arm64: dts: qcom: hawi: Add GPU cooling
      arm64: dts: qcom: maili: Add GPU cooling

Taniya Das (3):
      dt-bindings: clock: qcom: Update Hawi GXCLKCTL compatible
      clk: qcom: Add Hawi GXCLKCTL support
      arm64: dts: qcom: hawi: Drop invalid GXCLKCTL fallback

 .../bindings/clock/qcom,kaanapali-gxclkctl.yaml    |   5 +-
 .../devicetree/bindings/display/msm/gmu.yaml       |  91 ++++
 .../devicetree/bindings/display/msm/gpu.yaml       |   4 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |   8 +
 arch/arm64/boot/dts/qcom/hawi.dtsi                 | 506 ++++++++++++++++++++-
 arch/arm64/boot/dts/qcom/maili-mtp.dts             |   8 +
 arch/arm64/boot/dts/qcom/maili.dtsi                | 475 +++++++++++++++++++
 drivers/clk/qcom/gxclkctl-kaanapali.c              |  47 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  64 +--
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h              |   2 +-
 drivers/gpu/drm/msm/adreno/a8xx_catalog.c          | 173 +++++++
 drivers/gpu/drm/msm/adreno/catalog/adreno_hawi.h   |   4 +-
 .../dt-bindings/clock/qcom,kaanapali-gxclkctl.h    |   1 +
 13 files changed, 1345 insertions(+), 43 deletions(-)
---
base-commit: 5fa7aeef795f0a0e9803b0413b57983709ceff5b
change-id: 20260811-hawi-gpu-05b4ecfc3c4c

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

