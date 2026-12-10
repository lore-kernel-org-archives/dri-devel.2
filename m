Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938DB606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejfKeSyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0q2djCN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1120D10E02A;
	Thu, 10 Dec 2026 15:30:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9123E10E02A
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:30:23 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAAJIld2667644
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:30:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=8VoAyRmtkekdUB9LJ6n+73
 jQB/GMbC+oACTu2hgGm/w=; b=ejfKeSyqBznu3v38y9EHAogWuXGWISq9kAoIQB
 E3cVm5EQfDWEPV3I5BHzgrVn2x6BG8xrzAT7dCGW7vwiu9qZMufUkirwR+Y5fyTT
 H8DqsTULAvbfDOGPudFTfp0X+SV+VgW7kAlrnVOKdZOsHqdC61vfGwVcGqFKlHbu
 Zq2z0ExqV/b0vBkHAu1UOHgcPpiIa0ngJKUN138JX4VjwOsG+fhrE9GDSstlHVyY
 9IniVteZ4fCEOcQg6p/+rZYD5+ka+jF3DdEzyumN7Gv0zLQ5VbFJjKpyzC7cEK5N
 oMSjbQRuFI0GGHfjZeQRbiLP6HXlx5S+XqaI62nrIDfeyBpA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s165d-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:30:22 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d2d5cc693fso391869137.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796916622; x=1797521422;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
 b=i0q2djCNeuvcIRe6ZkgvDz1IpgTUa/wAvk+N38Sth8kFiIy94sHELfqiufjQKcWp1B
 tIe4JYHBWF8hL1fnm8gslu1LzxkSH/Y7O3cDPJOJHQfmB6oIeb0C+NSLS/nR+Hqin86Q
 EROAm35QqQek0FUyRYPk1FB/yVdjudTh1TAODI8EkrLT6/PxywnaODBAQorTQmDuD96W
 VEU0p3r9bTQBVYLb44koJqHf0Jdj20auWTPjsazFRz7W6FOrHgrgoggpRoT6FwGPEW1V
 RnbGF0dfR0jjzs9K3kCH/3zaEYX9QTf64Du0e6E/+Cb9Ke4KgC7bjUznqItINOOBBH8R
 yNAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796916622; x=1797521422;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
 b=Ooze0G4cqH5TsdHvbbtx7wgKyCp9nnX9eVFTXrky0xdul9CYyF8txnhLKrn29ShWj4
 cIt/cMAo0w8Yhc/txOuqaV+7rP/r0uFduQ7pWA/mTqoxmGXtyLRw2n5ZPnawdMFG/AWx
 +/m4tn7wJjVZyI/SYs53t1453O6aGTmmma/6tUL86it5B25MQPt3q5INpOyt4Gv5Ceoy
 g1g6cuH8JnIt4fRfrVGEM8Tn6BLVMgzRs8cpBwiLWARCfHZUv7ljOnkVkJ96NEdGUM81
 1kdYFo2sj8zt6j/ikt6srqIpBXHvOwBmW324/hBWSXxda9SJktAcXG/d3xH4VuSaJ5FY
 H9kg==
X-Forwarded-Encrypted: i=1;
 AL+hErGB5PHWNW+8FTlyY+mFzgtQGkrBtpWEH2HH4nJFzcut02zmXCDODp8/gUxJxXonNsSAQ/XAOBFWPOo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGDRbiTvqv9dkd8tUJdaP6NEIBbVK0RsjBLu5/65ZGgh2x6Daqp
 ORPzwpl5BTaNpN5JItVJg5YHkYtThzq0IRORWXmD5LmUJt7vB6yjxJfTprEYY80JRM8is3HZNLC
 jWdmraaCvnUOtCY/JMnga0giWHThKNNRafMt9ymA4WGrimNRiOLWp0qzxTUduP7usN7DFhk0=
X-Gm-Gg: AZFdTZeIUptwZu6K8taq4/0Jl5PLcj1rwAqqEcAQrZX/J9WAtzb3VZhQbC7PvzIj7Io
 UbFcG7LMeOZ43Kfxjliyf6iYdpvgusvocpHg/YCW4FzR+x4LAzfaeCSr9gb/qGVKRCysLIAK+BB
 WPoYvoxGh8Spr+mEAUY3Tva1AkAYX0eM1RpRWkWyiYnl3eVk/XN4jf+THT3LhG6wvqR7TwRKiX1
 3U8K5a73pXErbkeEnCPF/BQbMOroS++WfBroTA7jGl+vWOYdrKwwiS5TtOE3/4emNEpsHNNdVNn
 4Pue2UShPQFttiNL/eRWY28xADrwfT/vuiCE47bpzd1/SyUF37DzgjTABlH/G3BTJFdealr6Tmv
 pXBzYgpTU1G3tKTHRwjjI4ihuNU+Ozhyb3kS8+su2XWwDA9lCSHf9p+lB
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id
 ada2fe7eead31-7db488787f6mr3790442137.0.1796916621696; 
 Thu, 10 Dec 2026 07:30:21 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id
 ada2fe7eead31-7db488787f6mr3790385137.0.1796916620990; 
 Thu, 10 Dec 2026 07:30:20 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:30:20 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v2 0/2] drm/msm/a6xx: Set the GPU up again after
 hibernation
Date: Thu, 10 Dec 2026 17:30:09 +0200
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OWwrCMBBFtyL5dkqSan18uQ/pRx5TGzGNZtpSK
 d27SbsBYbhw4XLOzIwwOiR23c0s4ujIhS4Vud8x06rugeBs6kxyWQkuS9AHsNGDJw+qmiaIZCA
 i9SEitE5j7FSfGHAR8lRylDYdS7R3xMZNq+leb50G/UTTZ3xetC5Tvusro8i7zSr4/9ZRgIBSH
 nljz4iNrm6BqPgM6mWC90UKVi/L8gNAe7he9wAAAA==
X-Change-ID: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Yalkq15dXK+7n9xL6j1NXquJj9jFkNJ4x5Pnnk8aJ7o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWIleYmAdZD8KRLcBgiplg/9nM72cDu5PceA
 glutCicFguJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiAAKCRAbX0TJAJUV
 VjGKD/0X+On3TuXq+976NYC7iQYQcyrhVSLfk0VDAWPEHtI0wwHECSYeSDsh47NIKj5ASGe+4Eh
 FAcLseeGYP04Ask1uk6Lk7o08qO6alWakrkJbgdrnZB2WENYP0549ez3oSCYaGPT3UyUjpstBaH
 ELYWIrmkD929RZ4nOB9AegQqmNMTyqiqVGQr9iuB5mW9HBMAMyHYh++Su8/xxOzY3utwyO0+ZkA
 PvgDsXPgekM8Fij4W7QzLkeHBqN/cv51gkql7HAP/uBcviRzrXL7j3eyBxdm6TQgNuhJC70m2uy
 p3xUOxRi3j0c0gKAIKD1cTkraF8o0fp00oUkdNOWV3hwX5/1XjrpOptpEL5TQkMUKj2z/zzlgt1
 X9vq9+bgUPMzf9pwlldJRb5Z97d5C0Ih3mb75b6Uzy60H+M20TFlo0DngvpADJzcXA2GUfiUtoo
 mjJKhmwB4JqZJXy08sHL0Coe+Ndx3ca/HzTSkupQFmlK627puzmqPcjUa/z9+cKS7auoDL341Rp
 Ym5OLcVlFcvb2c6OgknxL1I2oazk6njbkqkocGjpurnlWO34CM3GHvtr4Lk8MpIxgiS2l+WMkEE
 cR80w527Pu6BlMuZYo//DoPT8qDuP1QHGhGO9hvW1isnVoGi7B2S8+J1Qs6yo3AiAwLKR+BYSu2
 WBUbKK/2pjHzeBg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX4I7jk7RnYt23
 7t6sIJ+D9Td/J1x1mslEkRuoJCHfvA6zIz8syonAADtYhAhY9/Lck/K80MjaopNwJeUYpnZOTfV
 ZbibY3M/2RJ63oZ/EnPgf8wIjGQt2cX8/KpurGYmQnLNSRIkRa6lRLOezJBBJTuSWpmj7nRsMiZ
 89vDb4EFmI5PcAzvz+S3hM36hEudq27pjJJTOt7BTmGxsAw4j2/qKqnpymlPPa4YuU0I57x262H
 VMhV1cfyoD5WW5fI7Klhaia5cATd92NQtNG4f14Grcv2Kf6ON59WxnqEr7hpYiOcerIvhxLz/jk
 7fdsG4wnnlC+lO2LSX74PCrftBYqSkXgMniA12UKun6BYlbWl5fUHzXvGu4XBGXM5EutW7+x7K8
 aPjwC9tRUV/K8fwFXw5c4KDAzC62elhmGFyBadlDyVEUR4CD8rLiiQfj1ukCxe3MbEKAp1CCrCd
 IU+Dj9ZlD1QZZ3IjhOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX0eZ6FKs9ZPrV
 EVPEW+17zAvBf1A+glzCVkOxYtIU5jJn7XcrHg9tzvhCCmqlkjLovCA9gjIZV+C3r0EOe1vjKvb
 02Wvxg2sCi3LohGFZ0C5bqMMGrYj/eA=
X-Proofpoint-ORIG-GUID: lg6D5QehL21T8h45Nq5YHc8ibquZyCvd
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ac58e cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=EZk6o64K8Jy0OVsj7LkA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: lg6D5QehL21T8h45Nq5YHc8ibquZyCvd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061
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

A hibernation image is restored after a power cycle, by a kernel that
may or may not have used the GPU. The restored kernel then resumes the
GMU as if nothing happened: it requests a wakeup from an RSC that was
never put to sleep, and relies on the secure init, the RSCC/PDC
sequences, the ACD state in the AOSS, the zap shader and the SMMU PRR
configuration still being there. The first GPU job then hangs.

The first patch programs the GPU PRR configuration again whenever the
SMMU is reset. The second one sets the GMU up again on restore. Since
the restore callbacks also run when hibernation is aborted, without a
power cycle, it decides on the RSC from its state in the hardware, and
only redoes what is harmless to redo otherwise.

Tested on the Glymur CRD (A8xx): hibernation with a power cycle,
chained hibernation, and hibernation aborted with pm_test=devices. The
GPU renders with vkcube after each of them, with no RSC, OOB or
hangcheck errors. The RSCC/PDC programming and the zap shader paths
are not exercised there, as the AOP sets the RSC up on A8xx and the
Glymur CRD does not use a zap shader.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Changes in v2:
- Add a patch programming the GPU PRR configuration again after an SMMU
  reset (Akhil).
- Skip GPUs with a GMU wrapper and drop the a6xx_gpu_power_cycled()
  wrapper (Akhil).
- Decide whether the RSC needs a wakeup from its state in the hardware,
  as the restore callbacks also run for an aborted hibernation, without a
  power cycle (sashiko).
- Program the RSCC/PDC sequences again on A6xx/A7xx and send the ACD state
  to the AOSS again (sashiko).
- Keep the zap shader state per GPU and load the zap shader again after
  a restore (Akhil, sashiko).
- Drop the RFC prefix.
- Link to v1: https://patch.msgid.link/20261103-b4-drm-msm-a6xx-rsc-restore-hibernation-v1-1-3250fd8eefb6@oss.qualcomm.com

---
Abel Vesa (2):
      iommu/arm-smmu-qcom: Program the GPU PRR again after a reset
      drm/msm/a6xx: Set the GMU up again when restoring from hibernation

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      | 167 ++++++++++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h      |   5 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      |  23 +++-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h      |   5 +
 drivers/gpu/drm/msm/adreno/adreno_device.c |  22 +++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h    |   2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c |  93 +++++++++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |   3 +
 8 files changed, 249 insertions(+), 71 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d

Best regards,
-- 

Abel

