Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03842606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMa9aBhu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MwCS/RY7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7040C10E175;
	Mon, 21 Dec 2026 09:14:21 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C858D10E7B8
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:09 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL7pj5u1847304
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=K5SVYt9lrt5slVRuWL/YgV
 yKlBMXJwCPvo5FouOjtaU=; b=cMa9aBhusNk8IOPHjnqeOgr740G/4MEyXjrnPJ
 VRaGeFD6w3WIOe2dcvqIP8zKZ1l+c27P7jy/ecM6rQ/ChZW6d+1HazY9SwLvbMcV
 DV2IUmHdWT/z/6VxWLblnWu7Tsc+Iw8xX2mWh/FFr+kk3CZgyJlQQBkV3UX8jh3Y
 zkgUtH4Cx9qeBv323SBZiEoolEzDeCMSAPUvn/6m802Rw0undkIoFyd4OMX+Btng
 +U7/q7/1BmVYaDbMWYfhVNgZyD7A4OMwCQ/7g/E0hVbXcoXgr7DbGDjuIvQLKzTJ
 7truidQ26Q8ZkEujD3xzGj1K3+ikn/4Oy1Yu4NdmVM2GdrYA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8hf1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:09 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e0d2faaa4fso2808350b3a.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797844449; x=1798449249;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=K5SVYt9lrt5slVRuWL/YgVyKlBMXJwCPvo5FouOjtaU=;
 b=MwCS/RY72jL5S1Y+6fURLz6Nu9CXEkLZYOVi59/Q/ZM8kwomkysCX5AojAGJ/Kxu5q
 XXoVgT6gscFg0cx+u2s/2D9eNjReYtiP1S8zAbVQfWgmHMQECeWtcJkQ5aRf4o3d40bF
 Cm8VYN29tzM4h0QZa4NzupEST0ffKZ28PreXThdJAP7V4in7OSMIS4KhE3paKQDGUyTX
 8CfzWG+ILlsTpz7ryPHydmsmqjwQdablzI75tZQ2dUcLNXMItORozd++NiVlq9uuJRAz
 33NIEpWwQHBWYeNG6o4EPEddVNhHjqTO6dDVw4aJJjeQtZOJkrmdO2NrKnHQrCMfk6F1
 ed1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844449; x=1798449249;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K5SVYt9lrt5slVRuWL/YgVyKlBMXJwCPvo5FouOjtaU=;
 b=aDhXmUZkPnA6S/Op4xehp1ogynae+66RyO4t7F3q5zM+YQXu1PLlbzLIkUYIYA0C0r
 2s/FM8W7a7cGox2AcEspHtvSwspunNUyD/sPbn/rQWRHiy66aqVzvvyLXj9QuyqbEJXu
 7g615l7wsMNn0vECiRegmAt5igXMSxpnqCwsouKvLb18hKJlzeJd1AEkQLlm8tt7vr+6
 zOfwwqy4GOZ3rdkdOqrAV94QBn8OwBLm5eaW7dsesupGC68xRNqIwR53ihiZLpzjN/FQ
 TNpa08GuOAP3MMGAJL1zv5E5E3sX77hQJ4i5GWMn2R0QAmVP6cJn4STpLmL8/p1fsl2A
 g2Vg==
X-Forwarded-Encrypted: i=1;
 AL+hErHaPUFmy9qlc2jZ3IBYAzYzEsltVKWwHMPuN/1Ol8FH+LKgTaIWFqGUIC+SMsQlJP32rdL4ih2Q+O4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGnyxZ76EgkGbGLXAluIfVY05oozKIco56hTBAyeJvgyv865FeL
 eD3p5s3P6IlGfxwAgU2MG46ZQysB88wF1wYhfwCpHEIhl27CLX1WaLuyBi1WqAu18jBqXpXNFuk
 TXHnbtVOHEfryNvgFIhUEBxU1/O0XpPBk9I/ZEaSlZHCajLo6lGluHVgg6G/9DZ3R7wmUqTM=
X-Gm-Gg: AZFdTZcYj8L80THKmI5si/ToZgwKYEnkiGw3NubMbUPhnnq8qFThk/HhPzYcVqFYxYH
 IM4KFFMO58yIIgI4sSJf3gmcGEu7aZBgz9QOjSTmjyyY6G7hP65K3UD7DfxLjit2GU1BZLHYRdY
 Ikm7vUXfywFA9N94hwNoJ55tyM7lONk6QPrVWOwVZmsubCF3OYfInaitQOGzdTGNLRXWgF8XGOl
 kx+7zU/TmhBalGPidEw+6LSXnASGvhbQchGA6qmmwd2P6r+632hbvnlasfPyVmVoXGjFKABFxVN
 Y5oOZsyPIRfy+ICkw/qkeqbe/DzLYNozcpS3oRljXktQiZSyapUl6Y2m4hN+VPaDzvVutO2RvtQ
 re/Vf3y6VWMt7Elj9RC60BHBeN08oz1iUtP0QAtix1BWREV1oIDPoma6ACQZqgub0bAx4N7Vd66
 cOhDPrH1ip+21YoM/MLj5tK7CNTCAG4Tt3qygj
X-Received: by 2002:a17:90b:2782:b0:3b9:7d35:41fc with SMTP id
 98e67ed59e1d1-3b9b69654abmr4611691a91.48.1797844448503; 
 Mon, 21 Dec 2026 01:14:08 -0800 (PST)
X-Received: by 2002:a17:90b:2782:b0:3b9:7d35:41fc with SMTP id
 98e67ed59e1d1-3b9b69654abmr4611661a91.48.1797844447863; 
 Mon, 21 Dec 2026 01:14:07 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626cba8sm5099115b3a.35.2026.12.21.01.14.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:14:07 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net, antomani103@gmail.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
 tingwei.zhang@oss.qualcomm.com
Subject: [PATCH v3 0/9] drm/msm: fix unbind/rebind of the msm_dpu
Date: Mon, 21 Dec 2026 17:11:28 +0800
Message-ID: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261126-dpu_unbind_rebind_display-db9931c173dc
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX3rY+1qhQ+cWH
 t8D0A3xd8AIN0bfuhn4GUWrzs1ZtTM22HeL3bJcEYk2nJ5Wb/WJqSvK+jy5IzoNuLDz2nUNpEBb
 idja+xVZDmH5v66E37kXr548Y5RrrY0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNSBTYWx0ZWRfX788Gi42hz7bo
 sFyNF54+xChP8eBWmH1Rw14+Jr7ZMTMJ1VjcN0bsL+r0Pi8JY/BYOjlc5H/MKEREgrLWhxmn3up
 36Gv1MzeLAP1VCMGfqw0GOGBaPzxrSaV5ns837Ik8oHPS0p2wvWf9sxUmH79lzwOo2gE6aJDmkN
 LWJIrkxQDH76FXFyvRyXa4pqF1mJlphMdmC+d9gCBTBGzrnXPcTpr7YXhPVohaYnv7qR1/Bwi2L
 OXBjtE6PixdUrx+7pa0gPvr5+TyqxOpB/XNtcoqBwiBpkdCfkM6KXiIh03xgSQJP845V044diAL
 beW9Ar7iRFSU43zj5PP7C3pak/H7JhYvbDyagym1TZyTn3iZhsKKFXbQ91OYY4Jsvg8T9W6IUMA
 R98He7R7l21AJuk7uHloKg/HX8M9qqll7cQTm1r47zYF9zA3UArTYOgq/+zSLy1uIE8l0c3xRRo
 BfrDTpw1EpJNhIYtg+g==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b28ede1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vReOrW7uIWGxiYuaIQAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: RDnaVb_WhCVs4qlSudHF3cSxf5X4CJYB
X-Proofpoint-GUID: RDnaVb_WhCVs4qlSudHF3cSxf5X4CJYB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210025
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

Unbinding the msm_dpu component master and binding it again fails in
several places on X1E80100. With the GPU firmware installed:

  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/unbind
  echo ae01000.display-controller > /sys/bus/platform/drivers/msm_dpu/bind

By where the failure shows up:

 - unbind: the SQE and shadow BOs are freed while still vmapped
   (patches 3-4)
 - bind: the eDP panel was freed on unbind (patch 1), and the GPU fails
   to bind because leaked BOs keep its VM and SMMU context bank alive
   (patches 6-7, patch 5 prepares for patch 6)
 - first GPU power-up after bind: the GMU is warm booted without its
   firmware (patch 8), and the PDC left asleep by the previous GPU
   instance is never woken up (patch 9)

Patch 2 builds on patch 1 and patches 6-7 on patch 5, the others can be
applied on their own.

Changes in v3:
- Rebased on next-20261218.
- Patch 1: also fix rmmod msm. Let devres free the AUX structure and its
  mutex instead of msm_dp_aux_put(), and stop clearing drvdata in
  .remove, both are still used when devres removes the panel.
- New patch 2: let devres free the audio structure.
- Split v2 patch 4 into patches 6 (pwrup_reglist_bo) and 7 (preemption
  buffers).
- New patch 5: free everything a6xx_ucode_load() allocated when it or
  anything after it in adreno_load_gpu() fails, through a new
  ucode_unload hook, so that patch 6 frees pwrup_reglist_bo there
  instead of only allocating it once.
- Patch 8: also clear GMU_GENERAL_7 on legacy a6xx and skip the GMU
  wrapper and RGMU.
- Picked up Konrad's Reviewed-by on patch 9.
- Link to v2: https://lore.kernel.org/r/20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com

Tested on hamoa-iot-evk.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
Yuanjie Yang (9):
      drm/msm/dp: don't depopulate the eDP AUX bus on component unbind
      drm/msm/dp: free the audio structure with devres only
      drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
      drm/msm/a6xx: drop the shadow BO vmap on destroy
      drm/msm/a6xx: free the ucode BOs when loading the GPU fails
      drm/msm/a6xx: don't leak pwrup_reglist_bo
      drm/msm/a6xx: free the preemption buffers on destroy
      drm/msm/a6xx: clear the GMU TCM retention on destroy
      drm/msm/a6xx: wake up a PDC left asleep by a previous GPU instance

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      |  51 +++++++++++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      | 110 ++++++++++++++++++-----------
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c  |   9 ++-
 drivers/gpu/drm/msm/adreno/adreno_device.c |   2 +
 drivers/gpu/drm/msm/dp/dp_audio.c          |  12 ----
 drivers/gpu/drm/msm/dp/dp_audio.h          |   9 ---
 drivers/gpu/drm/msm/dp/dp_aux.c            |  20 ++----
 drivers/gpu/drm/msm/dp/dp_aux.h            |   1 -
 drivers/gpu/drm/msm/dp/dp_display.c        |  41 +++--------
 drivers/gpu/drm/msm/msm_gpu.h              |   2 +
 10 files changed, 141 insertions(+), 116 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261126-dpu_unbind_rebind_display-db9931c173dc

Best regards,
--  
Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
