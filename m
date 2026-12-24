Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94440606A334
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QNqcSiPq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ka60fJwj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4A7710E9AC;
	Thu, 24 Dec 2026 05:57:55 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73A0810E651
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:44 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5SK4d518953
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=; b=QNqcSiPq8RaXGPUj
 n1tliBudGwwJtCxE/laPTRqgzUqoejlPK5u1p+wj6gxcKZiGL52RE201l1ZmRakM
 gOhUSQsGN4QTU0WAPF8zjjdLug21r6sXHR2Lud1FDpdqfDpwTm5XelJcFHG2Ekrf
 emceiCXe9nY6P7w1pHVxUWcb9K25dYr16X+zpLdNwSlq+q1jAxjjyg+pyS7s5isJ
 kdq9iaeB6ueoGi1tjBxZsHM0UXGDliZRkMTNPAifwJZnMyrf/06peLjhur8GdZj6
 NVeCXF4bNf085s1PcHuLjnCiIKunndmVCW1zp37mbzyBNk/tkEYMW9TcI4d06mUw
 gOnpvg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamsfqh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:43 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e28c8219d9so2019739b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798091862; x=1798696662;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
 b=Ka60fJwjF/3NUhHhpV2Vim8b6HCsQqARjdA+cDxkq3p9WPzYhvzcbJCHvNr4NMzHO3
 sXO4KO7KHI0qiMCodZTbKGr3oD7KEf7W65HEcgwjI55pq1RsNkC8tqekF/CgdXuGQEZD
 IbGOe8zSudN7QXo9T3595f1ayndy3kjkpp1P0HWauxv1Td5jT6GtinMpt3mWP4EUUuqh
 cQVzRzlrqXW+xyG5OVzMFXh2v8GLklNj7EE0MxY1IqCTDtKL+1+VOfcV5CpD+U7n8WXF
 1x2Q+UH+ZW0RVnQvpYIFniQvE0lRJB4Ta50h/ZR+G6woNymS785Plmk+z+jOA6/kt/mo
 8Bcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091862; x=1798696662;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cHVRoTlvd8RJnH3JMFSzCvqFGEiSMJ+/AbWsN1JfwUY=;
 b=B4KX6qRDyFX67tB5FMLCv5I0pm7kE+jgZNG4+GRKKBUQInhyQhuk4MNLvs+Bz1hTxT
 1D3KhTMZeYyzpgIMdMTdCcBrR7lXbdehJNq3glnXeCaMo/Tm4HUelC84z4GsSqhL7d3J
 zElBc9zE7G5aakwQrDdCIiL4dn9VU0U0eCQOlVZJn7d1MiuPuB8TSWlNig16iaoL71bM
 Dch8Q9/TIgq/WmGK+xLB6+lpSuGxQOX3Uv8Hih7GD1/PlI6IinqMcOBmnhB74UuTrovk
 ogaPSJ6lX1D8fBtt03eETRjfKW//6p6eysRp5rVcckRhD8O7UGjA9cTcTLl6Qp8muTCf
 9VZg==
X-Forwarded-Encrypted: i=1;
 AL+hErEj9X5mqGdhpp4k7NdjOwsooaoIANjLInt5kfAavKQF5ngTa72A6F8OhUXj8bvPFxln5dDM53V6RVo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE8LZxjjUWeVZQ9f0Ec7rFJu0yDIS4R5Sk8R9KGgAqKzvcLM5C6
 YxPVdJpYW9gAydYGHeUwoDgNhqDoVMUr6jnebTHzWmzADcUnLcUcLaIh0oXPU2PpD8L0LiowD1x
 aoVhnV/rBIkzlm6n/qz5y5gTTG7BbXC2k6dMmVRcMtM7EMBu1i5ReJr3c/Jj2E2nDMVV8mCY=
X-Gm-Gg: AZFdTZdMWW9ReOdC9zc6HNTuADj+dnLJ/4zOZr0nyTW8mO365SI9dOP7jnqP+qtoU0G
 OiP5jUkBEEKUB8oVrGFGOWYUt1dC7pe14PqcYhous4j7U3dCtnOELgShl+En4X/xpDJq438nCnk
 m18HVgbwWTggkZjPMHuQWonXvwQPq/ZwYgqC//EU3S9EbzZ63TGHLFjKPCMutxu7QnJdysGiELo
 X5G2uwowhypA7iFf+2AHCuBBrVIkaWR3FuNvDeFCJ4ftWkurtpeaa4WOtFIMDlE4mpYxa2UBEVN
 a4P8ayomDbr5jewdxWLhrxhE9P78yelNmVnEFiE5nGPm2Zkw0dDV5lHI83I5w8C+48lSzyI/s+O
 W/Lei09VhCep681HLakomXRWEWyEkMDL2IJHCyDGa1iE+CTKj6W/w60/w7tbVlEZjobIUCjHJos
 R1VvO4U1LKYKrlcvcsm2k=
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id
 d2e1a72fcca58-8f274dfcdb7mr6286404b3a.33.1798091862452; 
 Wed, 23 Dec 2026 21:57:42 -0800 (PST)
X-Received: by 2002:a05:6a00:189a:b0:8f2:4125:192d with SMTP id
 d2e1a72fcca58-8f274dfcdb7mr6286383b3a.33.1798091862021; 
 Wed, 23 Dec 2026 21:57:42 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:57:41 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:02 +0530
Subject: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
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
 iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1393;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AoAnXnxGGolysJoiIlDy99yRq1930JTTF0vTJ7Q8vBw=;
 b=bO5fXnfLqxb/QIqpsE98vUWkHAUfT1IDMnLvGfxL7mRxaZL+vLuhK+Lu3e6IJLaaIVKuhGifa
 qpRK+/j9ay3CXHMj6CbwYE3RyVCnykKQpqSjpbhnYl0TmEsDDp0BN1V
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX6BnIrfho8mtb
 HjHMAF3NAxJmTg+FyWLoriUP3IlG8UuOqV1XNIO3oliuArwni5pUu1zh8a5tny1tLCa51LT1tTh
 gUR91XzWL1/qZxTJ723V9mEInZcMuXI=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cb457 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=x1HAkEAbD1Cq_DHxxPwA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: veRTueRvAbsheaQjSbCcpT09UOED9rxV
X-Proofpoint-ORIG-GUID: veRTueRvAbsheaQjSbCcpT09UOED9rxV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXywhYJ0x5Ax5B
 B28Ykbqjy5r4PsKkEP2ZA8c7kyCj7DsmXbRCN11fCTI83YUtZIiSP30FF4i6E8BDgaAj7VQHQVk
 v7jrHLO0j7ZpbIy+5rfq2yb3+gOyy242jCZrbSX+ZG6HbezxvbkqX3FI6kBPfOyw0JlgMot7xMP
 oOcQ4qIPYyxCpEnciFTxe+ifbaPxGJHgmtQ4UNCEdLov9cOOgDB6svyx+7QX0pi9Sf5NW6NK8Qr
 ZLf0ylLfrG5ruomhyYv5DGKZ3YeIY2p8nufccSxn+fk5+D5C7d+IKlYaGla1zb9SanilF3WIeG4
 P0Ud0ohHcIuom9E/PlS7XqEE+nFRl6zEvuMppW8mimNPmIe47RkAouGeYZjuiWPpLqSSiDp0EoL
 FA0aQXGEWIhBSk8Q0++jUO8183SU4usNyOC0CDwJi93qwxtEOURk44/zJROqDXAR62yEN9ODwJY
 wKAwAW8akF0kr8On6yA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023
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

Document the optional power domain for accessing VirtIO-MMIO
registers and the optional IOVA ranges available to devices behind an
IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..f71c8487a50c 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,19 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
+  power-domains:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      Power domain required to access the VirtIO-MMIO registers.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

