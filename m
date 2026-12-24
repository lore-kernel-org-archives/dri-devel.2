Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D40B606A324
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/y+J0uz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CsRDKgan
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E5D2B10E72E;
	Thu, 24 Dec 2026 23:31:34 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B16C410E708
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:23 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKl59Z1534330
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=pyIIhrvps4fe+pn5X9cLqx
 tkojA6eGzQLZCc4gnCyWs=; b=P/y+J0uzwnfXUsltWtywC7X00BG0JnRapWkfWQ
 aIJyivRQN//+s6j7L4WAW7+NDpLTGteeAL0x+76fB75+OBg3CHqUCk54KHUzCCUC
 pSro/ZdFUAC5EGLZmOBDZaFkpdJFHwX1fb0BO7F3f9gvz18ilpCNMIgkRuQ+gL59
 xwze8m1KqnvMZE1dz+HhvfgCY+xEDSTMJ7tE/k3d3Iqa3+7AMECah7A/wwmPABin
 qZOJfRx6kpS/LQRR1B2n3bBPFCqAWCirMl6ez2MYlZr3jQg7/rf9awvtvYCRUkvt
 XtbsvGkMmdzxDuGPH00wbMDQYoBWXPpPnMdFHk7zx3Q1iU4g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00cj8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:22 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92135a58c91so74369426d6.1
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155082; x=1798759882;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
 b=CsRDKgane/LlAWegaIvVKZ5D4ofVfd7jJhIvLghdFuqeOT9Ihd1PnTHhX8GSaDnKgv
 HI4AFnB3YWDpF1MVo3Zb5lgp9g1nlnqbcELZf8WNKg3TyrMBQNMX+g+Xd5wDr6352iII
 bCKLTqpZSBQrRL9ETZdLirJTwz4BDvYHa9vqsusX5dpyPwvCBCNTnGHfeMW/493W2Dl4
 T8oh9OT9UF/AO0t+KeRVSAkVrCu1E1WiGxkn9fS7GLETfkW0NYOf4zzm83SlZ1JLi7kQ
 f+olnc59D7UyUs5iMSwU6KMRDdNAbc76qVGQsmPtO7ql/Gcysr9BiyiAzjgozVPSqreG
 dK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155082; x=1798759882;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=pyIIhrvps4fe+pn5X9cLqxtkojA6eGzQLZCc4gnCyWs=;
 b=RoF8j9A48dmf0kLD2PZFO6+/3eQYhrKVW/wch7Docn2Cj9vYyfW0QKoZYjA0NeBiCN
 ki716RqFkNzRilGI2sAXy4vd6oY76shTaQPm11O2gPWWJxKdtZayhfQbwqZ1qrmrMuHQ
 WkrfyvNTCLfRga4QADvC4IScfcvmyNye8Ic7eV5TGTkaPkrtQMchiDJgPhXf6gm90Bdx
 ozIpnbZ1+68N7ZKILsU98EmCKFlXZ73GlXVg25qxZjl/z6HlGIIN0C/6wdDqcNfKRNjx
 K0ldrC4c8gCwnpzQpD+Lqot13F6E668fPEmo/baVHYfwSLYy1nrk09SJCBSK8NHb2TgQ
 nEdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHyEAkDt9xz94OXoxN5w/3nyHyKgKVPq8chqhXE1r+AiPWm3H8tyeKvmugvcvnYlsLFrEAzYGlye+s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF3D2aTYNbKiP/9NjQjmG0d4x7AL6oW50Di65NFv4zkIB2vUU0j
 USn7iJImuuOd48aOMBkbFwc6crf69nVAU31fZ96y6xzELo9s/GScc28bRvh5Ek5ZcMJQRVqEs4x
 8o6MXfRt3W/Q0LWcL6RmkBsr3i5kWaZNdhKvHg7PxO4RNzbw6/3UZ/c7r/ZX6ZaOTs2Y7wkc=
X-Gm-Gg: AZFdTZfRi31bdDzdFaf4tL7gXNxRCWbPU5mmppyZCbIN7k/13dDAAXch6pGEMJt76uc
 rNSbcjxLQLHIXavHqStlYEEk1b0+AwNDXrv7DRE7EySp5ynZuPqm7okkOF8tcAkqa/pzGcOMgOZ
 No+BtTSIPeBKAXz2SwdbTjKid8Eb07PcINGMRjOi7sCMAg3rCl30HgRKhsFRptiRaUV6qISTz2F
 XnxgmIsbvjc4RS97laLDgUYdh4WBRkbvk+7dYtnvutyJyLsJMnsZBENqTqgxGAQoa6diXvCvMal
 doGqJTgBnKTuoDSbX0Wv23VN1QyKWOh5eq0UP04ZwXTQhgbIwpnkgZTHOtC4W50WyMPrTnDRTgx
 Njk3EHGwdLOg1efJ5JIeBr0BBV+h9UdRHX9UM+9vj5zLoWbrX2yaGb+Cbzw56gz02JKSkjw+Upp
 xmkaGsQ0xmU6jse2nnPTa4BgjIetH26upMV1xvvZo+5iNtLGYpBLkdAxE9fftFm13iYQPVPK7p
X-Received: by 2002:a05:6214:c82:b0:926:5120:a9d4 with SMTP id
 6a1803df08f44-9265120ad84mr125604716d6.28.1798155081635; 
 Thu, 24 Dec 2026 15:31:21 -0800 (PST)
X-Received: by 2002:a05:6214:c82:b0:926:5120:a9d4 with SMTP id
 6a1803df08f44-9265120ad84mr125604246d6.28.1798155081135; 
 Thu, 24 Dec 2026 15:31:21 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/6] iommu/msm: fix multi-instance masters and the
 attach paths
Date: Fri, 25 Dec 2026 01:31:03 +0200
Message-Id: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADerLWsC/33Oy07DMBAF0F+JvMaVPX62K/4DsfBjTI1I09hJB
 Kry7zgJK4TYWLrS9Zn7IBVLxkou3YMUXHLNw60F8dSRcHW3N6Q5tkyAgWYGBE35k45h6Gnt+5l
 6Zc42aBW1PZP2516wFXbv5fXIdfbvGKYN+WkUHOd2aDpqxLuKtIl9ni6dkeCD8okHDlEGZ3VEE
 aVKQQhpjOVCQIxKkk2/5joN5Wsfv/AdO3YK9mvnwimjnkNyTBvLJD4PtZ7G2X1sh0/t2cEF/kW
 gIdwiiy5BtEL/gazr+g0rhCzVVAEAAA==
X-Change-ID: 20260723-fix-qcom-smmu-b5798c65d689
To: Robin Murphy <robin.murphy@arm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Joerg Roedel <jroedel@suse.de>,
 Sricharan Ramabadhran <quic_srichara@quicinc.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4657;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BTMGrh+neUDCTxTctjJ8Lv2yLYDz/R+e2awTN8v8hzA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLas8/SeB5LrIZOTRJjwPU38fP8F9B+7t7UOrU
 XDDddr61z+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rPAAKCRCLPIo+Aiko
 1YfOB/4jjvXbJVkW/KHo+5cy1DZT270IpAogrKkSSmYsgklq2LGjKDmywlgJUho56xYbIILeMX2
 Tq73NXMlxhJHai12Ix6/GDp5tSqkbi5NY3uafEmB3HnTyxfjrheTHzR9Oq9X0TGfpJ/mI7qLXrX
 1hK6mT3s5tFmnIpFyjGEhw9qoEasXmA0uBwrL88V8GT2TTekju+dWXsUDZecAF6BV5BZ8w1W9JW
 7xxc9PhjEN5cS7ok4TiAAz9sgtzBIaujPQ+F8pg/gEewIZILVFOJdRNNNelb/Cd+fJok4bf7ZZZ
 t4bogPe46Ypfbgv0jSXH+iM6+totTYEg3x5r9Nd1ngOJQLiW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX/l/qKTocQUu3
 BEbwGN/HSaU5G78v2tLqo94g2aZSBANFb7FXW4WJ9ZcNZds/Iesg0+DPCuiUX27I192BlNQaTrE
 J/Z+7w3+/eU0BKPFd5Uy3tn8hjShnmkH/9d1yxJk715yuD6Yq5+oVybndAn33IdH5e3klzKH7SZ
 e5Zo2TO8RTmlgSAKUc7PQeiV3TEQIejRmELhPSEhU1eQXDIW5ei/F8ixCu6O4OavvxhG6/QbsgR
 uWz6FQBPo1LnNF129A31YvFCENXHJUInJXjGOueJFBbso333jhf4kzvGdlKpqQCSdElziG8U7vh
 adAd0r5zvm1H07X8R+ewehJCUCwSJ7zLaXcwS8jj/h6IGHpkzk5n9oRwaGNdTrGvd7esy4USnKi
 YEE9yOz5zdmi53S8iSfxGQvHJ5PpZMw3aZOZR2mBZVFWeWwq83JYXH0W96ClHqkmxz3tenTVbuC
 yDim1hYNYsPb2GvaClQ==
X-Proofpoint-GUID: 5ozfNuIRAZ98j23FLLw1qb_BTBD8l4VK
X-Proofpoint-ORIG-GUID: 5ozfNuIRAZ98j23FLLw1qb_BTBD8l4VK
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2dab4a cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=tA7aZXjiAAAA:8 a=VwQbUJbxAAAA:8 a=7CQSdrXTAAAA:8
 a=COk6AnOGAAAA:8 a=pGLkceISAAAA:8 a=tVI0ZWmoAAAA:8 a=e5mUnYsNAAAA:8
 a=JfrnYn6hAAAA:8 a=ZWoMqLD1WEjetSJIrmAA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=FO4_E8m0qiDe52t0p3_H:22 a=kIIFJ0VLUOy1gFZzwZHL:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=TjNXssC_j7lpFel5tvFf:22 a=-BPWgnxRz2uhmvdm1NTO:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX7BckjrEJrOgY
 d4juy8FTN6hvDNJRzR+V3hHdx1OUe/I9ub/bYHDrvMDOajBm3/WiIYAOc5XgspHrbKEl2LcABcx
 c9GT9XuV8bZerB35X2GWkqwZEKHbDFM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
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

On apq8064 (tested on the IFC6410 board) neither the GPU nor the display
controller comes up on current linux-next: the kernel takes a NULL
pointer dereference in insert_iommu_master() while the IOMMU core probes
the display controller, and once that is papered over it crashes freeing
the page tables from msm_iommu_identity_attach().

The MSM IOMMU driver does not handle a device that is attached to several
IOMMU instances, which is exactly how apq8064 describes both the GPU
(&gfx3d and &gfx3d1) and the display controller (&mdp_port0 and
&mdp_port1). It keyed the per-device bookkeeping off two mismatched
things, a per-IOMMU list and a per-device pointer, so only one of the
instances ever got programmed with the stream IDs. That had been merely
wrong for years, but it turned into a NULL dereference once the IOMMU
core started deferring probe per instance.

The page tables were also allocated through the client device on every
attach and freed on the first detach. On ARM32 the client's DMA ops may
map them through the very IOMMU they describe, and the arch code tears
those ops down in the opposite order from the one it set them up in, so
the free runs with the wrong ops installed.

Reviewing these turned up a handful of neighbouring defects in the same
paths: the master lookup reads past the end of an IOMMU that has no
client yet, a failed attach leaves the IOMMU clocks enabled, and probe
programs the IOMMU with its clocks only prepared. They are fixed here as
well, the lookup one ahead of the rest because the multi-instance
support depends on it.

The drm/msm half of the original series has landed as 140b13475302
("drm/msm: detach the ARM DMA mapping before attaching our own domain"),
and commit 9b35eaac1f08 ("iommu/msm: Use identity domain for GPU and
display") now starts both devices in the identity domain; neither makes
these fixes unnecessary.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- rebased on next-20261221, dropped the drm/msm patch, merged as
  140b13475302, and the msm-fix-crash prerequisite, merged as
  78f50aaf3d28
- new patch enabling the clocks around the probe-time register
  setup (Sashiko bot)
- dropped the Assisted-by trailers
- look the context master up by walking the IOMMU's ctx_list instead of
  taking the first entry, which read past the end of an IOMMU with no
  master and could only ever match one device per IOMMU (Sashiko bot)
- allocate the page tables once per domain and free them when the domain
  is freed, instead of on every attach and on the first detach (Sashiko
  bot)
- disable the IOMMU clocks and leave master->num alone when attaching a
  context bank fails (Sashiko bot)
- Link to v2: https://patch.msgid.link/20260730-fix-qcom-smmu-v2-0-18e0daf2d836@oss.qualcomm.com

Changes in v2:
- dropped dev_warn -> dev_dbg chunk (Konrad)
- rewrote second patch to use correct device inside msm_iommu unmapping
  (Robin)
- Link to v1: https://patch.msgid.link/20260730-fix-qcom-smmu-v1-0-b12fa067804e@oss.qualcomm.com

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: Joerg Roedel <jroedel@suse.de>
To: Sricharan Ramabadhran <quic_srichara@quicinc.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rockchip@lists.infradead.org

---
Dmitry Baryshkov (6):
      iommu/msm: look up the context master that belongs to the device
      iommu/msm: track a context master per device and IOMMU
      iommu/msm: use the IOMMU device for page table allocation
      iommu/msm: tie the page table lifetime to the domain
      iommu/msm: unwind the attach path when programming a context fails
      iommu/msm: enable the clocks while probe programs the IOMMU

 drivers/iommu/msm_iommu.c | 181 ++++++++++++++++++++++++++++++----------------
 1 file changed, 119 insertions(+), 62 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20260723-fix-qcom-smmu-b5798c65d689

Best regards,
--  
With best wishes
Dmitry

