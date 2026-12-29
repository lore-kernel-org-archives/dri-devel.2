Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13245606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbOAwq4s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jhr2PQyI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 732A410F772;
	Tue, 29 Dec 2026 15:49:52 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6A4410F772
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:40 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTFVOME3691613
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=fiyyy6A6rq1lugRYPPaeUz
 dC3n8u1tbUWKoiR9KOyrw=; b=XbOAwq4s3Uk3AQj34WWIIbIqSt2nUFeE69QHqP
 y+sOk3LI4KUJMIfPad9Y+eOvBXe91s5x4B1i0fBbSzszW+LdHISCDNayJQ2Vpb7T
 vysPdZ/n+Y7cRrrs/pD+Tg7c7flCJGop6GDWEh/uSRLCw+brkrsd8ApqIO0ltqS8
 26YzO3yugTWa22nfkicRQJYy1X0T1VFNyBWkcTXqt4t47+h0hZeYl1X4F0PfDfUx
 eQUBYrvgIa1gO3klEzDgMMVOEFJR1MFB85rCu2c9VfY+8C3t0JDVZVw/VHZJCWIr
 yj59WE94JzLUcg1fnWxrQHhgi0R2v2d/bQq8bv40ONVABpfg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7kfss-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:49:39 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3bbfd324fd9so4408162a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798559378; x=1799164178;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=fiyyy6A6rq1lugRYPPaeUzdC3n8u1tbUWKoiR9KOyrw=;
 b=Jhr2PQyIr+bHMfB1+SyoiI6emw8J1iyiuj4M1doxpPT4msg51nQ5rh+6r6W2AUdl//
 xA9f5v7osKBO47lyKATk6qjZQkWKJpNAnfFwmQX51+y05oqCjRd5rLueADu3yTnLimZe
 O/DqArYddioZEfBK58CPwEIab5sbbOv/qE0n6H2FuZ8cUicf+9VutQIZP+1irOHAvEPT
 CrbmugVOly+Kh76Zs5KvGerr/QKzoaWOxT7hnUH32c8JHufwWEaeF1SXggz1WeQbHq6K
 V4uACXQjVN1XFCyNFXa2X0MFjKjViaS5p3p/g+0T3MxGuGVTfkllOwj9X8u4l32QzSCb
 vqng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798559378; x=1799164178;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fiyyy6A6rq1lugRYPPaeUzdC3n8u1tbUWKoiR9KOyrw=;
 b=QaC0pLzCTDxfl+czaNJNDlQg+jZ/7079TqukHrrT8BSjlLFIU2HLSrO/VOrObQUYVw
 5mPCPo4jJgK0lTcPzgr5Oy9qsyux3S5AdLrk1ncGV4P2olAQmsgX12b6bFLqetE1jias
 HXBSBettm2iWD7ywJ4sQ9yCgUAo1oMD7ZkFit+TxU4akAD+4QZAt9eRLSqE/Xm2070KR
 aUC3lZjgzjgfOHyJcpn5kRzF6DMI5cFOeNbr+BGYxG0OEnUleP9V+W6c38SwR3SrQS1e
 NoaxpVmReDyFOG4JcmXAmp8A36ccSMV21KlCvNSTe0GO/CJxft2KMGImkx9U2LCCZ7zU
 k5+g==
X-Forwarded-Encrypted: i=1;
 AL+hErHuyyXztgkrZluOMzzEbzWZGiqkahxLnMA6Eo10rOHLTkXSi8idnkkV3D+We37sQDybgJboY6cVllY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGTvq57KGNVYR40ypC858aI5U7Bwv9ahqtDMBMvYqpRArPPbbNc
 eVfenuGrtBzw8vVXchCxVPIN+4fsoYUy956RlyDOUHV9p/Z6WMwyuzZbNPtTanMmvxAI/3tH5WB
 WVjHQ4gzxPtkbhMGnxCYfYQ37RtwR2B0vE9s0/ZVcg7pRFSk6SjTklMLyT/q7J3VVGwGiE6U=
X-Gm-Gg: AZFdTZfioeA2HRMl0LN5vjEb0YrLOUU45Oj/aF0jhU00Z4xKjhvQRLT3u/rfLoYlYJ1
 OZtXuzhos2PpTNp7omdxalJ9ZLUYi92zMGsqOCqneYX4vrJKrgbNL8RkCTYHU7QxVtNlHYrGIob
 k4TFRJff8x00aN6XC0RUvd1oiBC/lafwhovJrUDyds9SpgYhXW8egkLklq1ib0B3BHYhjvwFGRS
 nTDo67dzOJdCfrOZWgLLu3uwGWgP1ZaOy3gBpnSlu7JPc90tP2udZHHt54nSJ/UNMHNjkszmQ+N
 i+UG7zbG4qEli5j4tqz/o15tv8uBgGDH3/lwlFoQLzFC4adRHIag+ewRJOqBw068REQ/XHGPN3N
 fr/hFHg+ZpiIZq6c2z8Mn2Nf+DzePIKbylfe0+EkQpzsWmLBAo5PBaXm8lYRA+YmX5+jyr9JLQO
 QHPhrrIABmhA==
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id
 98e67ed59e1d1-3bbbb7c6b85mr17605377a91.63.1798559378277; 
 Tue, 29 Dec 2026 07:49:38 -0800 (PST)
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id
 98e67ed59e1d1-3bbbb7c6b85mr17605354a91.63.1798559377783; 
 Tue, 29 Dec 2026 07:49:37 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:49:37 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Subject: [PATCH v5 0/6] drm/msm/dpu: rework layer mixer allocation and mode
 limits
Date: Tue, 29 Dec 2026 21:19:19 +0530
Message-Id: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIDWM2sC/22Oyw6CMBBFf4V07ZA+AFtX/ocxprZFmlCqLVYM4
 d8tLFyxucmZmXsyM4omWBPRqZhRMMlG64cM9aFAqpPDw4DVmRHFtCEYc+jdrbWTiTkH2YO4C8k
 11oKzGuXSM5htnTuXa+bOxtGH7+ZPbJ1uKkwIBScncPk4wMfqsYPEAEMrOG6YkZS09dnHWL7es
 lfeuTIHWpWp+mv2PkrVapGCN/hIFFNkx7Isyw9pFffs+gAAAA==
X-Change-ID: 20261008-lm_fixes_final-9b9a8d0d9835
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>,
 Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=5149;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=UkwgTwObrwovSzrR2B7kL3pvvsRwbBmJtP6gwvdDa3M=;
 b=9TAHRZuksNz3izPCKYCnCFj8gHjzIl4iC84Vw25VwVYNPty0CgmHAQMt+e1FwLS/vkoBvdkCa
 m6pqT0Wy8OFBeIY90ViPgaZlo7XVxv8m9ZmDQLMf3RfZRG8GHxH5bGc
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX7wgOYZIG7I7J
 OBzen3Db/PdMIejZsHS750iAnPurRFWJkE926HCj5QaEAhp+QUdcS02vEEvsoRe6ofvpvlHsqMo
 DT9hK8i/j4iO2FU98njnlwmSu9z0/ao=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33d693 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=EPWHmCs9L0cBIwG9as8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: hFNjdZ8FZrTpUH3hkX_w2pJufEZhGlEq
X-Proofpoint-GUID: hFNjdZ8FZrTpUH3hkX_w2pJufEZhGlEq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXyyBPRnnBe+Gu
 OxmkzLoF8ZVv6syRSNrXSadQyxOsheSi78ovyfiuE4u48JNuNql/txPp/9Az9VcLiNEaD6aZNzz
 kbphdSQMS3cfnpylLcBARhtZXreBhhNlzLx0e33a0x5LaisyEaPUUKUvHDVU5XHa8P1htWu9Eyq
 2R0M+QVeSmStxDDa/n3sevnLvqyx9IyqfLnk1DtmeMpPCd8bTX0wfN6aicWjGOP9mJ/wNcgt7y6
 /TpEfKJOuvPvL4yIncGdSwrXFn3NlfGQPIJ73OKysF1YUUlYi5V4YYzLiMhtDnhO8na6HqBlFbh
 KLc2SCu53GyDzvaxvXkuAhv7n8QqxEVXIgp5ZxMn56XrMjksPmg0/6ZmbcHxHrrs5LCI/mf9BKQ
 LoFtgcrKHz8IBxPYSlxQmVv2I7YYjqnLA3m+7u7g+EUc63/E2w74V3zhdY1j27x3Tzdpnzzt9Jl
 njoVujKh/UHJuQF8XLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062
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

Currently, the DPU driver bases LM reservation off of the maximum
supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
However, these limits are not hardware limits meaning that a single LM
can support higher resolutions.

Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
limits.

This revision also adds clock-based mixer selection and a source-pipe
width guard for mixers without source split.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
Changes in v5:
- Drop Xilin Wu's Tested-by from the reworked PINGPONG/DSC width patch;
- Use div_u64() for the mode clock division by the mixer count to
  avoid unsupported 64-bit division helpers on ARM32 (Sashiko, Dmitry).
- Reorder the source-pipe width guard from v4 patch 6 to v5 patch 3,
  before the PINGPONG/DSC width-limit changes (Dmitry).
- Check the width per selected DSC encoder before resource reservation
  and remove the unused DSC split threshold (Sashiko, Dmitry).
- Rename the non-DSC threshold to single_lm_width and name the 2560-pixel
  DSC limit for DPU 6.x, matching the hardware generation it covers.
- Remove max_mixer_width from the newly added SM7250 catalog as well.
- Link to v4: https://lore.kernel.org/r/20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com

Changes in v4:
- Rebased on msm-next, resolving conflicts.
- Added clock-based mixer selection and reused the helper in mode
  validation.
- Added a source-pipe width guard for mixers without source split.
- Extended the catalog cleanup to newer platforms.
- Link to v3: https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com

Changes in v3:
- Rebased on msm-next, fixing conflicts
- Updated commit messages to describe the actual issue.
- Link to v2: https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com

Changes in v2:
- Dropped PP and DSC encoder width drop the catalog, they are now
  determined in the code by using the DPU programming
- Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
- Link to v1: https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com

---
Jessica Zhang (3):
      drm/msm/dpu: check mode against PINGPONG or DSC max width
      drm/msm/dpu: filter writeback modes using writeback maxlinewidth
      drm/msm/dpu: remove max_mixer_width from catalog

Mahadevan P (3):
      drm/msm/dpu: split modes a single layer mixer cannot clock
      drm/msm/dpu: do not assume a merged datapath when validating mode clock
      drm/msm/dpu: limit the mode width to a pipe if the LM has no source split

 .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_1_sm7250.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
 .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 98 +++++++++++++++++++---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 +-
 drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +-
 37 files changed, 95 insertions(+), 55 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261008-lm_fixes_final-9b9a8d0d9835

Best regards,
-- 
Mahadevan P <mahadevan.p@oss.qualcomm.com>

