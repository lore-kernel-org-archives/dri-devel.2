Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0DE606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YzWFTxvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZHEC4Oib
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 970F910E63C;
	Thu, 24 Dec 2026 05:57:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 21D3210E4DE
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:23 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SOMn741737
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=t/LPVB1GqUTMwcruUjd/BJ
 nPSnxulckeC5Y5fW5aMzU=; b=YzWFTxvpIBfPWFMP6vQ2MSMYiu/g7UQabAsiis
 HozSvlHS35D/3CCFke+CEjla0t6j1DbD49B/lE28hOxWWOR73vhk0INXcJfXytbb
 BCiocnWqhoBk5WL1JChA9HC34MGKlcFIcsK9WBD+yxlaZojeoQeDg2yxQFwsXqRM
 qREaXAdPDu0DIAbrvr5MpGxNRkdIOilG+cyyhtbAtfdWB7bQ99Yii0yauxk20PgY
 P+deY9xdhuZhcfQ4UjwHjDWSdI/5eWtug5vTkSHOUFOdjJnYhyTyKyhbq8C5iMMg
 TUJCG9k3jQxLjM1N4GM2PQvEOEP9DvtfbLwI4u8mlanDspag==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnjbn4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:21 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8eab13d75efso1499709b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798091841; x=1798696641;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t/LPVB1GqUTMwcruUjd/BJnPSnxulckeC5Y5fW5aMzU=;
 b=ZHEC4OibnXlr/27Ed8whcMhqrDiQ68Lf/ZXO+WFIU4EAC4aDqoiozdsBBU8h2Du+B4
 I5TrvSlyKy0q5Ib3+yN57sFQrHyBDZ446uKWkvczviKFp+E3TGu7bgBIUpJXJHUcl+jl
 zCUg0Zm1nBllp5laL078woOSfWiMTY0mP50/5IBcXUf0xqREsLa9hKDk4yhSRxbLJf/a
 /Mq+Lv48Nd6qJslWkFQ4ez1Lv8awzDOszhDEHcej3YbALiXxulKItL2JVp/NLu0pHs/E
 PTXoG5PMjwG7FPgsoYHAUMouNEM8tV1AZR1g/VbwvCsfGmiHb/tqOyq2uhYz8hv9bsHx
 kdiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091841; x=1798696641;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=t/LPVB1GqUTMwcruUjd/BJnPSnxulckeC5Y5fW5aMzU=;
 b=bXXyncayLROdEp+ngfaRNL0HzVEdTyJW7kxBb+SHS33JU5GkCkAKpjGu1e9wk23YDn
 YV/5yTXIeJCrY5zzru6Y84jCKfPEAIwrJmMlV4Oz8lh4pNaBU6d8hfwaQxCEoc316daN
 Oc1AhDGMBfRTwMJVrVON6GWGVmh2N2GPA/GwfayxNzvBxMpFMuVTgUJJaWn4Wg2gb04D
 690Y6zLQtvYGX8OWyruSDKeOgL3tnuTj604UG9oR1Lf9bcd3DH5wHJiCg+yOtMsk0Mzq
 Z3S/FZuTTOXqlvnj985P/C+WLyQtWYa35Y7mtc5rJswaYaaX78ws1FKiiOHbO+l8qfRZ
 VImw==
X-Forwarded-Encrypted: i=1;
 AL+hErFmpi0Aq4jCmo4TgubjRhIRW86x2aeC2EZjVJIkGWj8nFC2IoHXWtvQRhTSU+sigvOMudNbiBfJ+hY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHTA/uqX0bgre9RyqlS9XCOJIyD1/tgEm0xK4LgjAs6ZQeH4oSM
 KFm4hftDMTX5bfS3wZlB5PaPozjZNIwcNID9NoaQiaHjK4l83hPil+fZ7qMWfTg2oN6BfL55C21
 msQEMFCPJRxLX3eXB2YzRMjm+t+/gRN4ewk/76hf80a9kCkaT+al332vd4jV7ZvURR/FXs/Y=
X-Gm-Gg: AZFdTZeWaRnlkVNl3i4+OUn5xMoKu9IG4j5zCzbhbFPPWY/mS34+vVpwramtByZON8g
 PVHs6ou1mNeoON4pPJ/3EQ4Ucoygm6E4xMpg/KC9L3pwShWtURNR9Kcq05EPvTJ//gS4jafJEFL
 I3kNY+Wp5epkMqzAx+cBFophwvv6JAaJKR2GupPWEJJ0MBtrNwwSrclwhO6ZtQb1ggi9CszFynD
 n5qn/7ryyRAkUuQc7D4z0CpDpxNTfxbpJD62nhxbS/mBaU4VZ7MZ0ph309e1Tb4c+HRxrUtPBi3
 XjFT6UbyvfdmvU3QdX2tn///L2voshIyPh3hkh80tkno0QxsK0HQJ6tNEg4+P86U7bZa1l0ucjd
 bajhnj8Th7hbud4JONt8QfOBr10pRkaLLGHFHi+j/DkW5WWw6J0SwyYMvQUH20g+HhtQCJOIWOT
 eCtKvI9GWZsozXL1SHANM=
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id
 d2e1a72fcca58-8f274e0dafdmr6660144b3a.57.1798091841008; 
 Wed, 23 Dec 2026 21:57:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4219:b0:8df:f722:c19c with SMTP id
 d2e1a72fcca58-8f274e0dafdmr6660099b3a.57.1798091840418; 
 Wed, 23 Dec 2026 21:57:20 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:57:20 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v4 00/25] drm/msm/dcp: Add Qualcomm DCP display support
Date: Thu, 24 Dec 2026 11:27:00 +0530
Message-Id: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIACy0LGsC/y2Ny64CIRAFf2XC+pIA8hjmV4yLpul28EYdYTQmx
 n8XH8tK6tR5iEa1UBPT8BCVbqWV86mD/RsEznDakyy5szDKeG20lYc20/8MVWZc5M1KlckBhE1
 QHkVfLZW43D/F7e7L7ZoOhOs78zMqXa79av1qYoEV5340DUTI2XtwLo1sUkiGMeTg86gdAyIoO
 8as1LuToJHE8/FY1mlIkTw5Y73D6INOrJTfaKushsgjZ2dC4Ji02D2fL9iiQwv1AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=12207;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=l4hx+HUF1Q9ZccMJYMxPtZoG0N7wmpZpoQJvxL3Nj0k=;
 b=PRJNwfsddZRTmrwLo6i2LC6JdnKogjEWUnH/SvpX984l3M9B9rsXFucZNPXdtqtuF9OjBs9K6
 RDFSRFfQuH0B0oNfCW9jxa6wQLRSCVMRRiR9fZm3Xw4mKKgITUBVH8Y
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: X8vZDeCztQieBirBBm3-yPpcw_UN0bd-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX7/nvvbycn9S3
 xi8IeZyeAWUyBACuSO+a1JnalDLhDbbFKKfTYIhlJpfGLmJu25Rmh8VkIILCTPE45qKaOZlnTw7
 gag4uos4r+ArUK+I8Q0ObufaBn1woVcAZBMFrRIVmxlLtAYqxkQ/aegHiJO+tFyH/xIyOUZ27eN
 DXHUSTD7QSiwC0h0wE3zUfjwLHUfZr2njE8+W8gt/1Gq0Jn9LJ+2N98vZg3aVDO3Cp9sn55xmY/
 GFF+iK3YT4U7WyB4KXXOzGHj8y5auQJ1fJFmK9z30F6uhZwZKF0fjO6X45vvzOKxP2d7+iPq2EK
 oXQnhCnZ6GGL8N/6JLs20dj03miNJRHoR86cLM4BNnR7FmL/tfwy1ZQuZoa2xgY3ZQ3KkxX62nB
 wOw9MLx0cTZtMlQGm+1klRUj+kSkv2YeehKHtoApaGsAxRWVHwbnQPVsnBwHnji+pWICC0vISbH
 H6AJDThwBbFkLuiBf6g==
X-Proofpoint-ORIG-GUID: X8vZDeCztQieBirBBm3-yPpcw_UN0bd-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXxB5eWWC3O8tv
 bAyFYiyn59n+iSwoalhno3kbYTllnwa4pEO2ytd3LlRg5cTC6cJsU2OppiRF7AZI7FtJ2pOm4j+
 3BuRrNbveiax24b1s3pqtJETV1bUKCg=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cb442 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=20KFwNOVAAAA:8
 a=pGLkceISAAAA:8 a=SRrdq9N9AAAA:8 a=tVI0ZWmoAAAA:8 a=QyXUC8HyAAAA:8
 a=zd2uoN0lAAAA:8 a=tA7aZXjiAAAA:8 a=7CQSdrXTAAAA:8 a=hD80L64hAAAA:8
 a=e5mUnYsNAAAA:8 a=KKAkSRfTAAAA:8 a=gt-p2393iOkd2VtRUM4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=-BPWgnxRz2uhmvdm1NTO:22 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
 a=Vxmtnl_E_bksehYqCbjh:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023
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
- A DCP power provider for IPCC notifications and power-domain sequencing.
  It creates the virtio-mmio child after power setup.
- Device-tree bindings and Hawi device-tree support for the DCP display
  function, framebuffer IOMMU context, and DSI connections.

The series uses the generic virtio-mmio transport instead of a separate
Qualcomm-specific host-transport series. The DCP power provider handles IPCC
power notifications and power-domain sequencing before creating the
virtio-mmio device. The DCP function driver initializes HFI, discovers
firmware resources, and registers the display backend with MSM DRM.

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

qcom,dcp-power
  └── virtio@N (virtio,mmio; power-domains = <&dcp>)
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

DCP power provider initializes IPCC notification and power sequencing
  │
  ▼
Provider creates the virtio-mmio child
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
Changes in v4:
 - Use generic virtio-mmio instead of a separate Qualcomm-specific
   host-transport series; add an in-series DCP power provider for IPCC
   notifications, power-domain sequencing, and virtio-mmio device creation.
 - Update the Hawi DTS with the DCP power provider, virtio-mmio device,
   display function topology, and panel connection.
 - Register MSM DRM private data through devres and use the exported GPU
   component-matching helper for the DCP backend.
 - Split the DT binding updates into separate DCP display and VirtIO-MMIO
   patches.

Link to v1:
https://patch.msgid.link/20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com

Link to v2:
https://lore.kernel.org/dri-devel/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com/

Link to v3:
https://lore.kernel.org/all/20261126-jshekhar-v3-dcp-v3-0-f1e9d7505039@oss.qualcomm.com/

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
      dt-bindings: virtio: mmio: add optional power-domains and iommu-ranges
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
      drm/msm: Register DRM private data through devres
      drm/msm/dcp: Add DCP power provider
      drm/msm/dcp: Add DCP VirtIO driver
      drm/msm: Support KMS backends without a display IRQ
      drm/msm: Register the DCP backend
      arm64: dts: qcom: hawi: Add DCP support

 .../bindings/display/msm/qcom,dcp-power.yaml       |  115 ++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  |  177 +++
 Documentation/devicetree/bindings/virtio/mmio.yaml |   13 +
 arch/arm64/boot/dts/qcom/hawi-mtp.dts              |  108 ++
 arch/arm64/boot/dts/qcom/hawi.dtsi                 |   54 +
 drivers/gpu/drm/msm/Kconfig                        |   25 +
 drivers/gpu/drm/msm/Makefile                       |   21 +
 drivers/gpu/drm/msm/dcp/dcp_crtc.c                 |  744 +++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_crtc.h                 |   87 ++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c              |  721 ++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h              |   60 +
 drivers/gpu/drm/msm/dcp/dcp_drv.c                  |  215 ++++
 drivers/gpu/drm/msm/dcp/dcp_drv.h                  |   43 +
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.c           |  978 ++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dsi_bridge.h           |   73 ++
 drivers/gpu/drm/msm/dcp/dcp_dsi_config.h           |   72 ++
 drivers/gpu/drm/msm/dcp/dcp_encoder.c              |   29 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.h              |   16 +
 drivers/gpu/drm/msm/dcp/dcp_hfi.h                  |  263 +++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c             | 1174 ++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_crtc.c             |  169 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi.c              |  166 +++
 drivers/gpu/drm/msm/dcp/dcp_hfi_dsi_config.c       |  633 +++++++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_encoder.c          |   60 +
 drivers/gpu/drm/msm/dcp/dcp_hfi_kms.c              |  325 ++++++
 drivers/gpu/drm/msm/dcp/dcp_hfi_plane.c            |   63 ++
 drivers/gpu/drm/msm/dcp/dcp_hfi_priv.h             |   47 +
 drivers/gpu/drm/msm/dcp/dcp_plane.c                | 1042 +++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_plane.h                |   36 +
 drivers/gpu/drm/msm/dcp/dcp_plane_state.h          |   37 +
 drivers/gpu/drm/msm/dcp/dcp_power.c                |  358 ++++++
 drivers/gpu/drm/msm/dcp/dcp_power.h                |   17 +
 drivers/gpu/drm/msm/dcp/dcp_virtio.c               |  325 ++++++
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
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.c            |   62 ++
 drivers/gpu/drm/msm/dcp/hfi/hfi_utils.h            |   56 +
 drivers/gpu/drm/msm/msm_drv.c                      |   28 +-
 drivers/gpu/drm/msm/msm_drv.h                      |   12 +
 drivers/gpu/drm/msm/msm_kms.c                      |    2 +-
 include/uapi/linux/virtio_ids.h                    |    1 +
 58 files changed, 11312 insertions(+), 8 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-jshekhar-dcp-v4-0de5aa73706c
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

