Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF81606A692
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FS4sU/uA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TGQHTKm3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D02DF10E0CF;
	Wed, 30 Dec 2026 06:13:06 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A244910E0CF
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:12:55 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU2Z4O2925878
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:12:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=Kms+bAI8koXsmOz3G2vkPF
 0Lkn5LJBgScDToK9BVsHI=; b=FS4sU/uAD4rDAaLd5DqgwSodhZSjQxSM2VjNVV
 MaUs7Jl8XQ0ZI/JmVix179EvgW5XIYYb91P50nJqY8Pwqxe1h5ogPonqSvrffivQ
 ryXvnLLLjGPg72Lj2Sqypu+nmm0kuzIaJMSQAZVdWZhMw3yzVRfeS8dYQMCnMhw0
 zOKCdAqG5f7HPYukyKRb5CHhwg6SVhljdRRSbRk0GF9N2XJvsIYCoLXWMn8yXMsd
 lHW74fYoVaaaxlLAWJXv7f2nq7pZjebNCHO7ApGYYmFIlivfiP4fIiCBLPxAhe39
 YNvJln6QemM8Wvm/qaFTP/xzNZQt96Enb2r/+hEh0wxGdXZg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kbp-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:12:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3bc7656575bso3250263a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611173; x=1799215973;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Kms+bAI8koXsmOz3G2vkPF0Lkn5LJBgScDToK9BVsHI=;
 b=TGQHTKm31K/Sxans9swSe+GNAO4xDGDyE3BQjrb5QQu8UfanaRmtFuAwddyACffhTo
 gBD18pVjQcIGjSL8XHxeDW+Y9QCgakmGG/ymUFruecW6M2o/rLGcsCs01YbHGVt11aIn
 T5DBZ3ho0+QRYIHUKlCwztF7kNpxO+X/fVpjFltzKoH3THkkDG46xMsb2wgd6Q4Xgksj
 +8h4fciaeu7mbAdN0jPILEy54dTaV50+2mu/ASM0R8Q2GjwOm4bEZj/3AW2AKaeF7QuX
 0Zmz0uN8eep2YEem7OLJj5SIFKZNRHZVaLwDR1ybiA4k8cf+H9UJVVxii6L56VxssqOE
 ei0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611173; x=1799215973;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Kms+bAI8koXsmOz3G2vkPF0Lkn5LJBgScDToK9BVsHI=;
 b=Pw+qR65hq9pibk+j7V78HJCdRcyL5Q5iML4evAh53ZiKjlwTgRCf7AWmg2AWHL0Tr2
 9tmDGdiYuKdRqnvJn5GlavJA2FLp/R8w9co+mEGBdBtnid/WYBqd84f4yRwJpPbsr3HB
 iNbYClgV4FZ8Pg3smwrH80HNFLpxEXYH7zdNlI2utnu41jiTG2jXisR00GoXe0Zq7PCu
 EbwLb1jqAgVnTu77yPTAspHhYC3auqsuaXBiR2SDDkO3289o2iAGTocPGFH3/C/67scz
 FjCC7lNDzCdQp19m5S90JbMPNqwXrLtLwkJcTD1bWan38O1qejVNfPec1vm4s6uGMqe6
 FjGg==
X-Forwarded-Encrypted: i=1;
 AL+hErFwPu9DX94MDdoAKCVo3v7leRfoEDzpMi02AIoBWaHpL0jj4CEHLJXNd8CgGzTgd1T/Du3cUUo67yk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH5jxLqSCZ95h0l4TVqJ3SA9QoQkkFZgOGxaNds9XA5TEZnLkaV
 VdKe+kYqvVDzllJJJ29pO0YL5jAZaRVw4g54FueZMJEA+UOyv03Gv1WMD71vv1WzZD3Y9g+6VsE
 NoKUjm2kv1rjL2IlXz8iIhjRd0+bSmda+Y5papz8CUGK9vkMxwFy8nH48395WsaCeFUvXT3A=
X-Gm-Gg: AZFdTZc9o3TwXKpUnhnPhJLgOd+QGmDizQk17xhRqhYFHWVBl9CKqvro78Q94QUwSLl
 ozr5hgjPqrC2Dh03tXmaou4FZNownQIG1IMfCnpWLZFvJYKMIK32fwB2tsB4eNUsvjV0GDkuimD
 SFcnyyyUQLuUFbg8ri8gmfoPsc1VZppI9y4/3gory1/WIt4UBFA/8FoJ6q+XoQrhC0aAIDYwY1o
 3LWlnHtZvNsqmQRvzK3/opClH0fI6GTSy8STXlHrq6ix/tQRSXUPVXHek9jJjri6JUwSc/AAV44
 hvk2p9c6C0N3wcig4h0kOc8dbV/iYuMBKBukLXfAMa2e6n1x3IroxqQH6JHtqz5UhtX0rrHT1eJ
 PlvsvSt8XVntb+0VC2ga622uMrs3wzdda2jM2RipwWFKpLlANbWI6QICxo5dxxBnaZ8mYRxlx8z
 rswty2D0ebJIADQZa1nWc=
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id
 98e67ed59e1d1-3bcce5b2106mr2305326a91.0.1798611172883; 
 Tue, 29 Dec 2026 22:12:52 -0800 (PST)
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id
 98e67ed59e1d1-3bcce5b2106mr2305270a91.0.1798611172252; 
 Tue, 29 Dec 2026 22:12:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.12.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:12:51 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v5 00/25] drm/msm/dcp: Add Qualcomm DCP display support
Date: Wed, 30 Dec 2026 11:42:34 +0530
Message-Id: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIANKgNGsC/2WPzW6DMBCEXwX5XEe28Q9wyntUOazX6+K0CcQG1
 Cri3Qukt15WGml2Zr4nK5QTFdZVT5ZpSSUN902Yt4phD/cP4ilsmimhrFRS82vp6bOHzAOOfNF
 cBDIArnbCItu+xkwxfR+J75eXLrO/Ek57zJ8j02PeqqaXjY0wYb8VdRURxmAtGOObqLzzKqILz
 oZGmgiIIHTTBiH2HA+FOA63W5q6yrdkyShtDbbWSR+FsLXUQktoYxODUc7F1ku2b+pTmYb8c0A
 v+pjw4lP/+XZEjmhVHWUgAHEeSjk9Zvjaq0/bYZd1XX8BP/OHHkkBAAA=
X-Change-ID: 20261214-jshekhar-dcp-v4-0de5aa73706c
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=12102;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=TkQ/lKIpylYwURY4JJKN38dOAieT5HXAukMTrCsXdOc=;
 b=byV6fyYWG5m3KduBjXSZAzB0xzmY1JasneD3UimY9moVmqWPRFbtlMx//5gYrTqRGD+Q2vfHz
 al+nFkUgkgpCB0e8B6Nhg9RNS4haPS91GtEU+v9dcAt5wCUMfzEE/sl
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX3bjhMVCVQsoL
 CiKdvxDI5ik0PIZyAHflt57NW+m/4EkzyAii3gGp8mfPScl1C87rNkGjRA/rG7+UYsMpFVgPQ8X
 mekUgsaZXdiFxJi1Zx3hOSZiSpvS/nxBWpUG/DUgtgwqBubhvgZP/1AAfuiAqPNbeWUHYtLM2NO
 gp7AMJ1HiaMC+wZ234piyozdM61rbg6HM4/3YqMlGZqKFc/O/BBmPB1qZyp1NgmSHlsvKkYEcf5
 De4+QHHU0ZPLaQnxZpjUPbpuZNPOSsWB4qyiO3CwwS7ANGdsCGrh7c922kcbQBN8DAwwxNrqi12
 rPvjUbkjyAPIXLGz7rJTfoqEKv/TqTLHrcy1D/UONuOQxsS50qBf2WChb/8yzdrYG8dEbq0MBSr
 Z8jabEF5iGqeC6Go3OrGN7nOPlDykHrtRNygMmzyxlxPb7VGj8cMDi8Vgg9to8So2NuVMEMUZnQ
 euT6hN5tbUsRImcApOA==
X-Proofpoint-ORIG-GUID: iPbtEYHuicJxZ1sr11leZ6Gq_YFJN_5S
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a0e6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=20KFwNOVAAAA:8
 a=pGLkceISAAAA:8 a=SRrdq9N9AAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8
 a=zd2uoN0lAAAA:8 a=tA7aZXjiAAAA:8 a=7CQSdrXTAAAA:8 a=hD80L64hAAAA:8
 a=e5mUnYsNAAAA:8 a=KKAkSRfTAAAA:8 a=MkOu3c_ptsTcjno7gIIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4SJ0NLxnPOky
 rsXfJp9rlHEeJrbGHCEdIG5AtcSLakgqizTmL6fgH9Pegr9uNgBMIBhiUO1mHbPxT1e5o7d0tyE
 SPLh8HH3HLOSI0OVlfxIA7tKHFS6zxA=
X-Proofpoint-GUID: iPbtEYHuicJxZ1sr11leZ6Gq_YFJN_5S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Qualcomm platforms using the Display Co-Processor (DCP), firmware owns
and programs the display hardware. Linux cannot directly access the display
controller, DSI controller or PHY, display clocks, or pipeline registers.

This series adds a DCP display-function driver as an MSM DRM/KMS backend.
It discovers display capabilities through HFI over VirtIO and translates
DRM atomic operations into firmware commands, while preserving the existing
MSM DRM device and userspace interfaces.

The series adds:

- HFI protocol definitions, packet helpers, command and response handling,
  capability discovery, and asynchronous display-event processing.
- DRM planes, CRTCs, an encoder, a DSI host and bridge, and KMS integration
  for firmware-owned display resources.
- HFI-based DSI mode validation, display power and session management,
  bridge configuration, and DCS transfers.
- A DCP VirtIO function driver that carries HFI traffic over VirtIO queues
  and handles the display function's DMA and IOMMU requirements.
- A DCP IPCC notification driver that wakes firmware before registering
  the VirtIO-MMIO child and coordinates notifications across suspend and
  resume.
- Device-tree bindings and Hawi device-tree support for the DCP display
  function, framebuffer IOMMU context, and DSI connections.

The series uses generic virtio-mmio instead of a separate
Qualcomm-specific host-transport series. The DCP platform driver initializes
IPCC, sends the wake notification before registering the VirtIO-MMIO child,
and coordinates notifications across suspend and resume. The DCP function
driver initializes HFI, discovers firmware resources, and registers the
display backend with MSM DRM.

DCP is integrated as an MSM KMS backend rather than a separate DRM device.
Firmware reports the available display resources and owns the display
pipeline. Linux retains standard DRM/KMS atomic, framebuffer, bridge, and
event handling. Firmware delivers display events over HFI, so the display
backend does not require a host-visible display IRQ.

The initial implementation supports the DSI output described below.
Split-pipe, multirect, cursor-pipe, partial-update, DisplayPort, and
writeback support are deferred.

Testing/Validation:
 - Platform: Qualcomm Hawi MTP with an NT37801 DSC command-mode panel:
 - Display console screen comes up after kernel boots.
 - Panel initialization and DCS transfers complete successfully.
 - Suspend/resume works.
 - modetest -M msm-kms -s 36:#0 -v runs at 120 fps.

Device-tree topology
====================

qcom,dcp-power (IPCC mailbox and notification IRQ)
  └── virtio@N (virtio,mmio)
        └── display-subsystem (virtio,device34)
              ├── framebuffer IOMMU context
              ├── port@N ──────────────────> downstream display endpoint
              └── dsi@N ───────────────────> DSI peripheral

The INTF graph endpoint connects directly to the downstream display
endpoint. Firmware-internal paths, including the INTF-to-DSI connection,
are discovered and managed by firmware rather than described in DT.

Runtime architecture
====================

Linux DRM/KMS
  └── MSM DCP KMS backend
        ├── planes, CRTCs, encoder, and DSI bridge
        └── HFI command and event handling
              │
              │ VirtIO queues
              ▼
        VirtIO core / DCP function driver
              │
              ▼
        generic virtio-mmio device
              │
              ▼
        DCP firmware
          ├── display pipeline and resources
          ├── DSI controller and PHY
          └── display clocks

Probe and initialization
========================

DCP IPCC driver initializes the mailbox and notification IRQ
  │
  ▼
Send the wake notification and wait for its acknowledgment
  │
  ▼
Register the VirtIO-MMIO child
  │
  ▼
VirtIO core binds the DCP function driver
  │
  ▼
Initialize HFI queues, send DEVICE_INIT, and query capabilities
  │
  ▼
Register the MSM DRM/KMS backend

The VPU IOMMU series provides IOVA handling required for firmware-visible
DMA mappings:
https://lore.kernel.org/all/20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com/

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v5:
- Removed the DCP genpd provider. (Krzysztof)
- Updated DCP mailbox/IRQ routing and drop interrupt-names. (Krzysztof)
- Described iommu-ranges as a uint32-matrix in the VirtIO-MMIO binding. (Krzysztof)
- Fix Sashiko comments

Link to v4:
https://patch.msgid.link/20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com/

Link to v3:
https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

Link to v2:
https://lore.kernel.org/dri-devel/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com/

Link to v1:
https://patch.msgid.link/20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com/

To: "Michael S. Tsirkin" <mst@redhat.com>
To: Jason Wang <jasowangio@gmail.com>
To: Eugenio Pérez <eperezma@redhat.com>
To: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
To: Abhinav Kumar <abhinav.kumar@linux.dev>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Sean Paul <sean@poorly.run>
To: Marijn Suijten <marijn.suijten@somainline.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
To: Jean-Philippe Brucker <jpb@kernel.org>
To: Sumit Semwal <sumits@kernel.org>
To: Christian König <christian.koenig@amd.com>
To: Philipp Stanner <phasta@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: Saravana Kannan <saravanak@kernel.org>
To: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: virtualization@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-media@vger.kernel.org
Cc: linaro-mm-sig@lists.linaro.org
Cc: iommu@lists.linux.dev

---
Jayant Shekhar (25):
      virtio: Add vendor-specific device ID
      dt-bindings: virtio: mmio: add iommu-ranges
      dt-bindings: display: msm: Add Qualcomm DCP
      drm/msm/dcp: Add HFI packet helpers
      drm/msm/dcp: Add HFI device definitions
      drm/msm/dcp: Add HFI display definitions
      drm/msm/dcp: Add HFI panel definitions
      drm/msm/dcp: Add HFI VirtIO transport
      drm/msm/dcp: Handle asynchronous HFI responses
      drm/msm/dcp: Add generic HFI display commands
      drm/msm/dcp: Add HFI DSI and panel commands
      drm/msm/dcp: Add DCP CRTCs
      drm/msm/dcp: Add DCP planes
      drm/msm/dcp: Route HFI display events
      drm/msm/dcp: Add DCP encoder
      drm/msm/dcp: Add DCP DSI host and panel support
      drm/msm/dcp: Integrate the DSI bridge with KMS
      drm/msm/dcp: Register DCP display pipeline
      drm/msm: Export GPU component matching helper
      drm/msm: Factor DRM private data devres registration
      drm/msm/dcp: Add DCP IPCC power notification driver
      drm/msm/dcp: Add DCP VirtIO driver
      drm/msm: Support KMS backends without a display IRQ
      drm/msm: Register the DCP backend
      arm64: dts: qcom: hawi: Add DCP support

 .../bindings/display/msm/qcom,dcp-power.yaml       |   96 ++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  |  177 +++
 Documentation/devicetree/bindings/virtio/mmio.yaml |    8 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |  108 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   52 +
 drivers/gpu/drm/msm/Kconfig                        |   25 +
 drivers/gpu/drm/msm/Makefile                       |   21 +
 drivers/gpu/drm/msm/dcp/dcp_crtc.c                 |  818 +++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_crtc.h                 |   87 ++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c              |  791 +++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h              |   62 +
 drivers/gpu/drm/msm/dcp/dcp_drv.c                  |  216 ++++
 drivers/gpu/drm/msm/dcp/dcp_drv.h                  |   46 +
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c           | 1042 +++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h           |   75 ++
 drivers/gpu/drm/msm/dcp/dcp_dsi_config.h           |   72 ++
 drivers/gpu/drm/msm/dcp/dcp_encoder.c              |   29 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.h              |   16 +
 drivers/gpu/drm/msm/dcp/dcp_hfi.h                  |  264 +++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c             | 1231 ++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c             |  178 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c              |  166 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c       |  629 ++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c          |   60 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c              |  348 ++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c            |   44 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_priv.h             |   47 +
 drivers/gpu/drm/msm/dcp/dcp_plane.c                | 1125 ++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_plane.h                |   36 +
 drivers/gpu/drm/msm/dcp/dcp_plane_state.h          |   37 +
 drivers/gpu/drm/msm/dcp/dcp_power.c                |  300 +++++
 drivers/gpu/drm/msm/dcp/dcp_power.h                |   16 +
 drivers/gpu/drm/msm/dcp/dcp_virtio.c               |  339 ++++++
 drivers/gpu/drm/msm/dcp/dcp_virtio.h               |   12 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_device.h  |   78 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_display.h |  105 ++
 .../drm/msm/dcp/hfi/hfi_commands_display_events.h  |   90 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_commands_panel.h   |   27 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_common.h      |  182 +++
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_device.h      |   61 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_display.h     |  464 ++++++++
 .../gpu/drm/msm/dcp/hfi/hfi_defs_display_color.h   |  247 ++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_defs_panel.h       |  287 +++++
 .../gpu/drm/msm/dcp/hfi/hfi_pack_unpack_common.h   |   79 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packer.c           |  106 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packer.h           |   65 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_packet.h           |   76 ++
 .../gpu/drm/msm/dcp/hfi/hfi_properties_device.h    |  102 ++
 .../gpu/drm/msm/dcp/hfi/hfi_properties_display.h   |  480 ++++++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_properties_panel.h |  198 ++++
 drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.c         |  157 +++
 drivers/gpu/drm/msm/dcp/hfi/hfi_unpacker.h         |   77 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c            |   62 +
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h            |   56 +
 drivers/gpu/drm/msm/msm_drv.c                      |   28 +-
 drivers/gpu/drm/msm/msm_drv.h                      |   12 +
 drivers/gpu/drm/msm/msm_kms.c                      |    2 +-
 include/uapi/linux/virtio_ids.h                    |    1 +
 58 files changed, 11607 insertions(+), 8 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-jshekhar-dcp-v4-0de5aa73706c
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

