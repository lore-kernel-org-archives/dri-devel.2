Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B37606A337
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 05:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ouPT3e5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/e8owxp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 773E610E98D;
	Thu, 24 Dec 2026 05:58:06 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF99710E651
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:54 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BO5Scci1470729
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=; b=ouPT3e5NAG6bIajL
 YAIIRLOlLAutPgJSRHP/K/qyt5gGq4a3o5cZTd8+CTNIWzX4854SzSLAjc6h6bFr
 YERSxYBbR2WzUrCL5nRrbnreWcYIegDhzHNDmafP18y+OJ46KLprTwBJCJl9Asbk
 2wzgl3HEskeqOEALy2EdgYjlpIXrCVTZsxJIP+JUtNX6ROXyon3kLmfzquSHVT6R
 AG/AvBFKRipOsJrOGu2QJ9VdZvqI/qG+ySceeS1Wp/nukiJ4gVd25RUVgqsGEBjK
 gU0/5Pdhbn1L5PJHsbo/EevTl00PC5RJxHJgX32i2eRliUwZJA48Ek02wvEG1SN6
 Fo5PGw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com
 [209.85.210.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd8tsc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 05:57:54 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id
 d2e1a72fcca58-8e2f375c5ecso2027155b3a.3
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 21:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798091874; x=1798696674;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
 b=g/e8owxpHDb6dsvVCNtkcQqH7KrfFHofKDodBU9+4UF++QS6io31e6N5mfTitKeRTO
 5ErlwXS9o1Jwgs27rQ6ZEmsIBWbSYhoqftLM3ymhlGYBSLZBBC6kVnhfAMO3lVpgE8wz
 ZsXcBBV3EJAC/K4sMDN1TX0BfbQIPJLomhq7RyFzMfuRjTfqLEcmROxF0H2HcvPk2Wyd
 dCC2RBt1Fg+Eszh9XJ6MKZM5kbX8EN9hsd7yrV7IKm54Lxg1c/rcpwzBrgqSN+yCvHAn
 X2EA2BNI0I5AzRnufuRPdKlSxMh/tiDtPjjdd09kPNSiXU6KLS6dHw8C7SD2l94DePiK
 Oadw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798091874; x=1798696674;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8NYkwpaxwEntUOYPV+Y4W6Mguxf4p86LhQr6BS7kNKI=;
 b=gCfV8PGpcOCMEL5VxGt/EvKO/ZHmPHEnD57OAaIl1K32xTQ6+pCFcqzwG0H3Ko0dt5
 vWacQxG0uqIH+xuWdNHYze56QoYCO6hBgLZ8K/FYtLAw4PiZz3juFSWFTLGA4SC1wojP
 PLNij+pKqdeVhKxDL8lZOMdixPiUuseURcSkut5jDIhMjouyTuMFo+Kb2kVF5B8Jiyrv
 QuDJ06llvB4wT1/6zFbv+3jiyD3C5n+mzEPzwKMvjbbizp0fbzZUuVaCwg2/doetrUtU
 D/EOe/rfBJve+IZQOLYiMgydp9A2QbZjs9vm0FINr0Vef2LiU8l33vZY5emfwBCLO3JD
 nvqw==
X-Forwarded-Encrypted: i=1;
 AL+hErHzewOfJbgMCAnoXXvu0D8QAlovcXTU19fErom+03VGkboCNuwr+JcsiqNGZLJ7qFff0vJ6cQKTp7g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHo5YN/vW8/jsgZ+RNvMOUcWlCLjUHDF+SP6cXx2R3TFazQGTf6
 TShaOxZqG4lH49HU9YxoucaIiDMvJcM4uBp6Y7gnpHzhS0MX61T9GGP2vS/EorIEgNivlXBWUqG
 85NdGcdmL3s7J4yrnu79ManXDtrUOXKNxK0FPkVv5g9+6f5SmlNk9nM3Nnm+7OCytFneQFK8=
X-Gm-Gg: AZFdTZfZWa7PDYFvEXSCTNlGu9qdTl0m1yjI2MxzrGvbOLLGKRMEAx2dPe2BcPyWGYW
 n/cg1dC8fGB3CAYZBvdjq3iz23ye2FNAXOJtuMdvM6z53IUqDET+HIutxVZd+tHGRFY6SMJi88P
 vsO7soGU5HS67dhL7ZZkua+tqxYWOqWV81UtIPTuoy58SNAVp85fgzVoAM3mrSWSPpg20sV9/Nf
 zItn1fXAwpncBqfYY3mhHceuw7U2rJQ45cFXPmqWf3beGhXAFgV9SdeVJiSbzILTXl9YfDtfPxX
 m3DF0mrapgfgMIQFLFbmIAgQyRFCJmIFVbzDbuqOT3p15ufwrjTj4XQ4181fazkWkOXxCaFVV7F
 sti/azRKi2sVXEsbCaOtkg/4rv1VC/z8i4hpss/STodGzynweP7xGxC9+C95zEl9WqYdUS3mg3m
 HjfTDriYL8oEHbBljZI1w=
X-Received: by 2002:a05:6a00:98d:b0:8df:f053:7236 with SMTP id
 d2e1a72fcca58-8f274daa0eamr7015483b3a.47.1798091873370; 
 Wed, 23 Dec 2026 21:57:53 -0800 (PST)
X-Received: by 2002:a05:6a00:98d:b0:8df:f053:7236 with SMTP id
 d2e1a72fcca58-8f274daa0eamr7015458b3a.47.1798091872843; 
 Wed, 23 Dec 2026 21:57:52 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.57.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 21:57:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:03 +0530
Subject: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=9949;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=WakrHLxbx4isx3kE5LpqLXlW3V5JOMzxkeJc3JzB2wY=;
 b=7kYYRDyFOhwYasYr7tUD7Xgrv/7md4krxzJdQMXsem5ngVgOic/qepNu8o305cCfzrPng0/vV
 Kb76aW4UvlsAv5jcVYUmxUE2ZDNVxbvV9Si9e0GDkSlJ03lE4YEG42a
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-ORIG-GUID: Of6uD6thqfjpAoetFSfK2kC4mgN3ojMV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX3It1yLXzDeGo
 hGSoYC7JofWCZuYZr44PZmzzV+AR6Di7HWuIbxQW2i9mC+M1uZR/NAS7gyRLyxHs0mHo2DrTfNT
 ju6pGwWMV/OE9Wk5KRJvwEYQcYEbx1Ihu1iLEpd8H3KbJmoa2TMNnOTuspiOe9BsoKklQ1n3DnM
 Jz/d1/+Dl9u9E5yK/hy3jXGevu7S5I+5y+8oz2khE+PzBRryZtcrm4Zk8aExuNOal+HltYwXxiB
 GkkHQSGE/OyEQ3AIFnd0nrNs/fPki18EfW+gZoGsakMuVr27Vz3yJXI3V9FQnoxgqEGFbS/XHPv
 xcP0iGqzJV9Ay1gLgcmuuXfrdtFmzG4/+RgOZKhLoyCmY4NJv37PApyzqbJJpnXpjXczZoZGS7t
 37nzEvrJyQj3vc/uGSyoH37B5dJIiyCCLXqAc6T+EOa1P7kWW2n0ONSKo7MR7UALq54ptOrLRCR
 d3E+dWCUFhP54iC5GsQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cb462 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=vS1U3al2Kfd09dDMNe0A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX9O3WKg1qgX/f
 B51I0B86mDOmyDQQXgsb0Eob2k1BI6rG6M7sR2iHS7M/mBD0ZiDvU0hy+sbmDDkGfMAM6puMzHZ
 rqtHYEifEXNSolJh0urw0QfD41kawTU=
X-Proofpoint-GUID: Of6uD6thqfjpAoetFSfK2kC4mgN3ojMV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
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

Add a binding for the Qualcomm DCP VirtIO display function.
Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
indices, and connections to the external display chain. Firmware-owned
display resources and internal paths are discovered at runtime.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 .../bindings/display/msm/qcom,dcp-power.yaml       | 115 +++++++++++++
 .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 177 +++++++++++++++++++++
 2 files changed, 292 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
new file mode 100644
index 000000000000..7ece3c5b92b4
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
@@ -0,0 +1,115 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/msm/qcom,dcp-power.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Display Co-Processor power and VirtIO-MMIO host
+
+maintainers:
+  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
+
+description: |
+  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
+  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
+  channel used for power notifications. The VirtIO-MMIO device is described
+  as a child in the DCP address space and references the DCP power domain.
+
+properties:
+  compatible:
+    const: qcom,dcp-power
+
+  '#power-domain-cells':
+    const: 0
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
+  mbox-names:
+    const: dcp-power-tx
+
+  interrupts-extended:
+    maxItems: 1
+    description: IPCC interrupt used for power-notification acknowledgements.
+
+  interrupt-names:
+    const: dcp-power-rx
+
+patternProperties:
+  '^virtio@[0-9a-f]+$':
+    type: object
+    allOf:
+      - $ref: /schemas/virtio/mmio.yaml#
+    properties:
+      power-domains:
+        maxItems: 1
+
+      display-subsystem:
+        $ref: /schemas/display/msm/qcom,dcp.yaml#
+
+    required:
+      - power-domains
+      - iommus
+      - iommu-ranges
+      - dma-coherent
+      - display-subsystem
+
+required:
+  - compatible
+  - '#power-domain-cells'
+  - '#address-cells'
+  - '#size-cells'
+  - mboxes
+  - mbox-names
+  - interrupts-extended
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    dcp: dcp-power {
+        compatible = "qcom,dcp-power";
+        #power-domain-cells = <0>;
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mboxes = <&ipcc 13 5>;
+        mbox-names = "dcp-power-tx";
+        interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "dcp-power-rx";
+
+        virtio@9be8000 {
+            compatible = "virtio,mmio";
+            reg = <0x0 0x09be8000 0x0 0x1000>;
+            interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+            power-domains = <&dcp>;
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

