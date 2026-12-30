Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF681606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fz7TS4ci;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HEZn671M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E85710E17F;
	Wed, 30 Dec 2026 06:13:39 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF94E10E1B9
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:27 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNbkqE1139718
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=; b=fz7TS4ciR9GS+hgi
 2fow1H59E2Bc5tw9qc6a9VSy7COVotArXvIHCdiWtGP1IxlJyA4O+oXHCdEx5vLV
 v5ykPJ6YreOoX2cCcfvBubNoZGhtjoh9znwfmhzmIWhtL3hsrlFKZlT8E14MCKCP
 9HXy+3jt7lJvZIvYsAoW8DHSD7ITmdervJo8YVCZBEASSB09tzo2oGJztKZSY1Rl
 Be9QRQOctE8td+I+TY0+ot9VWydSGJHRHjZQnahCzc6aPFnFRdjdSucXabxJ/mF9
 CxjFVna12DVMh4L6tKC5vGB3t6lnL7t1z3lKn5VbQSshYDeV9mFcrOPQKhFSE5/1
 voQpkQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbhv9-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:26 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b49dd1e77cso6028873a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611206; x=1799216006;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=;
 b=HEZn671MQ5WZOnKPsXeExMVIYarOsnpC7564WBS01N2oBavEfJLZra7afp/Z8mOfqP
 fc5TS+QX5dLaTdLrhegLmX+oR54Q2QkfTgzoPLDxDmDmSrmqvgOk2VXvoPSVTaPHxu96
 PsXd1muAQMwn+rLvUY2AyDAJA5NTRb8lYSDPCf/SAqabUYPy4wXYCCnPjvRjlTezsquF
 /H1fk8+S+yehO+skiTIir9rqsh3LUZh46zCiIK80LhFIxXCzPSaiM2NyQij+KrBEGgkA
 Y6bxyET2vg8yfUuMUF71YzvUNeJPI7jwm5cWQ1t5EqCDfl4tUNzTIOqNEP43JCCjNAAT
 dExQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611206; x=1799216006;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xYiUIdUXdSaIcimT2ZqWaYjwgRFtvIGB4MUXWgBpqu0=;
 b=sRDSgGmytVJTs8r6Q4Zgvizb8M1XGNtKUJmsTprw38rxOYEvj//dLqC/6YdW3vmr77
 eURC4LtMbcPBDPVp069IgYqr07FdBT5vVvJ2WxXZlNgkw1qFcTl1PO0ns+OAHhciXJtr
 rIP7O3M8gldATOt/N2AuX8Yrqa25/JfSWr8WphMacwguhFkQSu4o0nmofkIlC3JVCwjs
 OCg3/H1Ydtwk/rLUj1TSyoV0oaSPp4ODrjOm8y510KvP05JyNjazwP3FGBwrlTE5MESc
 x0aEKyCLgHIGZeCPUxG8VcXhaUZQLhI+TWsjgQS42JXGN+sDaA9/ZrI+7A+KJSrCNwVe
 5hug==
X-Forwarded-Encrypted: i=1;
 AL+hErEIzLGSNLRMCiYn6QXCLOu8DZ8Al2JCEsMW16rWEnJdo5zP6Lx5olFy2LcHVbyGO+r17oRI8YQ5Z1E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGSyoxd6BBl9VX6n61kUA+KsTMRHojO0FtVnqfQFEB/zCYf7bOK
 yVl7Flilm8TkHUwtjXclkV5NEIYTLqZI8ghoY6gI/X/t+X7m+zwO2tidvit4vYvjK3AHp8PqL0z
 QfFb2sYDfLdTIhUlQE9qigvXs+riHDwIPA0wWxEBgnSJv7PMindyGKpoXhMCRORC6TJEkMtA=
X-Gm-Gg: AZFdTZcX0qsw9kjJQ3Uk+378QjH6ePajd76ZXsMS2Z+S01t/ZkX3Cso7om7plcpWS+3
 YGlqi+VPd47hshJqZEBPFGRq+JIWaZQqTgoWcalp3+JsNwpFJ3Tkh6+1kfCOf21qSJ7M67WFhtr
 WVeva3x4g5EZXk+Y3eW/n8d7/Q2IGxP0T6UEtVaWA53FkVyBv/wvyWADSOkfkpys+ysre2dvwFM
 gWui9v1jnDQnqmKLJVQJZnYxJkUb/RLUWxb/330Y1M8ohZS6NA41yxHC78NUg2rniGV4Svh3KFr
 csEaP1bv2U/7iwUrPhTuatVTO1i0a+GneWoTnoZIGcvnLPLbyjVSPdCkO316etn/A+l/zifaPb8
 sIDLXbVKIbUwCOoZ9Ya9hRDpgLzNRDWbZOGg8yWkkyNYVImXRF9nHkthbQ+54LikOJ/gVh7oh1N
 wrsKo3ZUFc2bffHBW36ZQ=
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id
 98e67ed59e1d1-3bbbb491063mr18831588a91.40.1798611205641; 
 Tue, 29 Dec 2026 22:13:25 -0800 (PST)
X-Received: by 2002:a17:90b:17ca:b0:3b9:53f8:d4d1 with SMTP id
 98e67ed59e1d1-3bbbb491063mr18831535a91.40.1798611204860; 
 Tue, 29 Dec 2026 22:13:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:13:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:37 +0530
Subject: [PATCH v5 03/25] dt-bindings: display: msm: Add Qualcomm DCP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-3-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=9431;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=dno1k0T+IDHvkZfK8Vqn+nR4/l4XBefGd8bdMpf8wv4=;
 b=oeGzI9hVNbZMHl0M/AEjxRMAAe+1Jcvqs0CMpPnt/SlcMbOFGfvseNKgNtxmhtX+7NlyNZlbc
 iZp1AtOIgtlBzutWla+m7rFkJ1Oxd+/6qFCDdx3bhcm1cyYvsCELjur
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: 0EwUpnUXhH69wVt2Kebw-7I5UyCzNiUh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXy7WRzh3vxBoe
 nY4nMyxQfEo6oVV5D14AuKk3ufBaXovYjvxX6AfsnMFAv+bcdImbbVfEd26boq4cYz1r+/Mf6/b
 eW01hZ7Kw7fdF+X3+jsHdfBZnZc8myg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX1PlioqmGJbAV
 UR04GUbG7v32q20AGqeMfvXbnQuzYSLF3OIvNR5qK158C28XovyVGw1ywPBYTYfiGX5Q+fZ+ZlC
 fjVlPo8s0R7IQ7IAn/NGOxwI7A39JsxldymDQZxW0apy9B567/knllXO4ri8U6019bi33X36CVr
 Ct+0904oztx4BwKkMo0eYs/iADrGm+PWV7ZhQmJRgYfeg8NzsnTu47/wOFMfmav8krr3M7f81J2
 RUEtrs5kdMPjEfRq7A6Zvf5SdEcuubq46X2b/pQVF5kqHZiy+klP213akNJcq0mVDNUMuKMQfKP
 hV5MLr2njNwddz77+P/T4//qULrxYVlB/nCfvAaeH02VFeSRsM33edDVMWHxUoQIGFDOzlf74bQ
 Y+StFq0T5WCMzCfQnJZN8/naCcYh62KVf/1DVjf17GbPIIXWNZXopmLzKMX7FfbpTZXcDt2825s
 oJ4M1hGGi6IJPKL2KCg==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34a106 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=dB6R64YwfYTWQ7mHNssA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 0EwUpnUXhH69wVt2Kebw-7I5UyCzNiUh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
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

Add a binding for the Qualcomm DCP VirtIO display function.
Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
indices, and connections to the external display chain. Firmware-owned
display resources and internal paths are discovered at runtime.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/msm/qcom,dcp-power.yaml       |  96 +++++++++++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
 2 files changed, 273 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
new file mode 100644
index 000000000000..4d827d39c711
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
@@ -0,0 +1,96 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor (DCP) host interface
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
+  subsystem. Its host interface comprises a VirtIO-MMIO register window and an
+  IPCC mailbox channel with an interrupt for notification signaling.
+
+properties:
+  compatible:
+    const: qcom,dcp-power
+
+  '#address-cells':
+    const: 2
+
+  '#size-cells':
+    const: 2
+
+  ranges: true
+
+  mboxes:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description: IPCC notification interrupt.
+
+patternProperties:
+  '^virtio@[0-9a-f]+$':
+    type: object
+    allOf:
+      - $ref: /schemas/virtio/mmio.yaml#
+    properties:
+      display-subsystem:
+        $ref: /schemas/display/msm/qcom,dcp.yaml#
+
+    required:
+      - iommus
+      - iommu-ranges
+      - dma-coherent
+      - display-subsystem
+
+required:
+  - compatible
+  - '#address-cells'
+  - '#size-cells'
+  - mboxes
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    dcp-power {
+        compatible = "qcom,dcp-power";
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mboxes = <&ipcc 13 5>;
+        interrupt-parent = <&ipcc>;
+        interrupts = <13 5 IRQ_TYPE_EDGE_RISING>;
+
+        virtio@9be8000 {
+            compatible = "virtio,mmio";
+            reg = <0x0 0x09be8000 0x0 0x1000>;
+            interrupt-parent = <&intc>;
+            interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+            iommus = <&apps_smmu 0x15a3 0x0>;
+            iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+            dma-coherent;
+
+            display-subsystem {
+                compatible = "virtio,device34";
+                iommus = <&apps_smmu 0x400 0x2>;
+
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                ports {
+                    #address-cells = <1>;
+                    #size-cells = <0>;
+                };
+            };
+        };
+    };
diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
new file mode 100644
index 000000000000..a67c03ac29f5
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
@@ -0,0 +1,177 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor (DCP)
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) contains a firmware-controlled
+  display subsystem. This VirtIO function describes its display interfaces:
+  INTF output ports connect to attached panels or DSI hosts, and interface
+  child nodes describe the protocol-specific interface, such as DSI.
+
+allOf:
+  - $ref: /schemas/virtio/virtio-device.yaml#
+
+properties:
+  compatible:
+    const: virtio,device34
+
+  iommus:
+    maxItems: 1
+    description:
+      SMMU context used by DCP firmware to access GEM framebuffers. This
+      is separate from the HFI transport context specified by the
+      iommus property on the parent DCP transport node.
+      The child context is used for framebuffer DMA performed by DCP
+      firmware, while the parent context is used for VirtIO transport and HFI
+      queue buffers. These contexts represent distinct firmware-visible DMA
+      address spaces and must not be used interchangeably.
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 0
+
+  ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    description: |
+      DPU INTF output-only ports. The port number matches the firmware INTF
+      index. The corresponding interface@N child has a reg value matching
+      the port number; its protocol-specific child describes the display
+      interface. For a directly attached panel, the graph endpoint connects
+      to the panel. For a DSI bridge, it connects to the input endpoint of the
+      nested DSI host; the DSI host's output endpoint connects to the DSI
+      bridge. Each INTF index is represented by one interface node, avoiding
+      duplicate reg values when different interface protocols are used.
+      Unused INTF ports are omitted.
+    unevaluatedProperties: false
+    patternProperties:
+      "^port@[0-9a-f]+$":
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+            required:
+              - remote-endpoint
+
+patternProperties:
+  "^interface@[0-9a-f]+$":
+    type: object
+    properties:
+      "#address-cells":
+        const: 1
+      "#size-cells":
+        const: 0
+      reg:
+        maxItems: 1
+        description: DCP INTF index matching the output port.
+    patternProperties:
+      "^dsi@[0-9a-f]+$":
+        type: object
+        allOf:
+          - $ref: /schemas/display/dsi-controller.yaml#
+        properties:
+          reg:
+            maxItems: 1
+            description: DSI host index.
+          ports:
+            $ref: /schemas/graph.yaml#/properties/ports
+            description: |
+              DSI host graph ports used when a DSI peripheral is an external
+              DRM bridge. Port 0 connects to the DCP INTF endpoint, and port 1
+              connects to the DSI bridge input. Directly attached panels can
+              continue to use the panel child node and DCP INTF graph.
+            unevaluatedProperties: false
+            patternProperties:
+              "^port@[0-9a-f]+$":
+                $ref: /schemas/graph.yaml#/$defs/port-base
+                unevaluatedProperties: false
+                properties:
+                  endpoint:
+                    $ref: /schemas/graph.yaml#/$defs/endpoint-base
+                    unevaluatedProperties: false
+                    required:
+                      - remote-endpoint
+            required:
+              - port@0
+              - port@1
+        required:
+          - reg
+          - "#address-cells"
+          - "#size-cells"
+        unevaluatedProperties: false
+    required:
+      - reg
+      - "#address-cells"
+      - "#size-cells"
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - iommus
+  - "#address-cells"
+  - "#size-cells"
+  - ports
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    display-subsystem {
+        compatible = "virtio,device34";
+        iommus = <&apps_smmu 0x400 0x2>;
+
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        ports {
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            port@1 {
+                reg = <1>;
+                dcp_intf1_out: endpoint {
+                    remote-endpoint = <&panel_dcp_in>;
+                };
+            };
+        };
+
+        interface@1 {
+            reg = <1>;
+            #address-cells = <1>;
+            #size-cells = <0>;
+
+            dsi@0 {
+                reg = <0>;
+                #address-cells = <1>;
+                #size-cells = <0>;
+
+                panel@0 {
+                    compatible = "novatek,nt37801";
+                    reg = <0>;
+
+                    vddio-supply = <&vreg_l12b_1p8>;
+                    vci-supply = <&vreg_l13b_3p0>;
+                    vdd-supply = <&display_panel_vdd>;
+                    reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+                    port {
+                        panel_dcp_in: endpoint {
+                            remote-endpoint = <&dcp_intf1_out>;
+                        };
+                    };
+                };
+            };
+        };
+    };

-- 
2.43.0

