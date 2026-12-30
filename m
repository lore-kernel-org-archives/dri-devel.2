Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FA5606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cJrBuRJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PyzT2jDe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02D3410E1CB;
	Wed, 30 Dec 2026 06:13:28 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8702410E17F
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:16 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BTNbNTM2516046
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=; b=cJrBuRJDVJmL+y4K
 6up4RRsgxZ8BmlQ1Qr9JHTJUeLl2dthjdAZ5DNdmHq6ZfJBAsBTKUtGmQCaWN0QJ
 hJpay01rSwI/I4eu4BPDlFl6VATQt+Dx7KwauOVl2ONSO4OKWISgv9OE+wSmxCsN
 e1u+GGEqrVpMOlSnxHoK0nakc8Q+b97kiVbOPj8BJF28zHxu5eg1mrexS7zu/eTr
 tYWoUm+Fgzd9yxy+x0PARKITcKNjfXUbnheGyI+UVJ+IXVsreataZ7MbbS4Aj1oz
 0uWNIQrvR0BwuGaiEGxPQWbROpBcX4wBXANIMQOzxW7EisbnZBgpiCh1tbUC6IgB
 F8tllw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31k7b-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:13:15 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3bce91d3800so496252a91.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 22:13:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798611195; x=1799215995;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
 b=PyzT2jDenKPoL673sIGhJiOO/us+HuWBzlrcwDM+zKV72wtqgR/FZ5+b5+LIz2QT9S
 gvFTXmTGBiZtCAduYcb5h7tiIiVI6L2O+vaPHNQaZ9IkoC4FuSFs6rlF3p5sf7yILFpw
 MLXjR4LrcgsJz9duUzwlbHdde33ztOByF4qHXJ+Nyh1nWJcHeI8J1QEFHwT6VLMpX8ze
 YtLIT2R1/sTTkmi6L6SzH1mv3osemrhrdcjWoFHy9a0ULJi04D1OvHmQL8jyuWkCUCCj
 P0FGxumNVHuapszuCjRgfcLzzkNWzVn9fEnbfI+/9RyLrgpxQ63LzQXDdzfNday3ImRX
 7LTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798611195; x=1799215995;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n3n9IJKXUjCK/FZ/rTdm1QcxxbMJBnwwGB3G2dnx+pw=;
 b=YR9Eldk4iRZih5yrJUqfL5aUYhsCdhwknsgVu2gU01rOZ8XZJcrH69jgA9MZJFN2Ml
 sa7caEyXtDpTznwLu7O7P9UV9abxPvMTl8I2aUI/oSewPXzCgMWyrLmx4NDjLVRtiwbg
 etyNVmshJH2AhBGmXB4WAVQjqWGaidanXcS1NwJYELz1xvv4BGZtP9kKYWMO0/0sO5ZR
 UlBVZ8gDeTenxYOteLArb61IYsespj7ODYc5JGILDZ3IgHY5hmCSjwNOuIIIreaFHYUY
 o0JxCnI7zBDSnefOAoT6vv4rpDl6ZmrmB6iP3SjGt8AGZCx1zubXWVi0V7psSPbhS3Qt
 MNOw==
X-Forwarded-Encrypted: i=1;
 AL+hErGtcffGgPjkyBorwV66awLQRNmQvtR55jsQqq4O+mLj4ZexgbgewA12Hw1gxzmrrcYVipvkTfhWPUM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHO8BAtRFJIFR17+E6dTujHV6wFHHsNLLPuxhcR5EzY/ZQXWgwX
 WoZFRd73UnhfTZZzpw9OcTTDRjwGsPVO5P76XBtr2/Yqoj/b+2lP6IpCvVpx4HacM/iqpL5ymmw
 rDzjpmmpN75uZzm8rvNUuWb2f6GAYSf4NYAAFLF47Hm9fdv8X8JD9+vBZ5o7CpxmQc8hexAg=
X-Gm-Gg: AZFdTZeDQxU2oM2jxPRLw1fjh4N71vqZdb9V3wI6Qwn8kR29bUiDCtM6BhdU4k5oZkO
 RxM2EAZri9SQSMcHSJDLDwGGD3k6lSc5+1JAPeqa0kYrYqgtUKbkdz49TrzmUb3lU4fqevzN+nQ
 IKz0Pbe3JIt403bwQOR2OVGOoZ/V/mx566GqATr4IGRd6TYbrp1YHXwLIGGMVoKhEAflf2v1IZ8
 R2OihFAC4twfq8IGYP+Zx+B8NrvGv2Vfi9mFQbycJVHX7haYqe4cpBXIxH4aebWrCRsGmJIiOnF
 1v+EXkOPY/QEWcQvYBak4CUAiVc8wGPSghVg+FkCBE62fOoD/iJ33GPe9X98bVhohlu+x3Y3TpB
 CxDm8nx/zrVPYHwk/P3FnzbAob8O2/yUNDiA36KIgiHB7dyW+tHJjoa1so9rIIFatxVwGIpcEfO
 qsBccCvWMNA7f1GjF4sZ8=
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id
 98e67ed59e1d1-3bbbb9d9b63mr19075167a91.59.1798611194312; 
 Tue, 29 Dec 2026 22:13:14 -0800 (PST)
X-Received: by 2002:a17:90b:3941:b0:3bb:7f6e:138d with SMTP id
 98e67ed59e1d1-3bbbb9d9b63mr19075123a91.59.1798611193781; 
 Tue, 29 Dec 2026 22:13:13 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.13.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 22:13:13 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:36 +0530
Subject: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1165;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=e0Id8PsYYzL03huoOapZ+iECthEFsk5wFvgXRljiNzw=;
 b=yREL+r/AHPrwac3bH8BciEkNSJnXegSL0pirr9ZoRhNtoDbW7FCmfR6HSvdU61EDOOhkgvjbJ
 8wWStl2N+r8CUlXyVBSGjZpB4uKlBFgdq7CHCS6LNIroxQ7Ayp54vyA
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX4PTHlDq4ndBF
 OGfsu7a7NP7W77qDUDktBZXZQiSNEsxwRl+HhCXQO+6PbBpPGfPDQJrDVPZ3cJnwNkhdeh/TaIJ
 XvyKqppdE2NhIZ93eCBh5lG51Cb9U0yE7zN4dl3v4gIvO8uRYrdR4OCTjGGb2kOiI9j3NAmjrNo
 naLrqE7yHQPDP1ieIXlKh3+4EnlvlmWWay4qFxM2S3kolXFJzeByYUjGjwGiR4kOvqrCNov5Gp/
 7rN/GnoLionrbK0XbByfzlZeglWpq2DCW3n3Y+GbH+v74Yc567zZDKbcFCPcJuMbF6F5BWRPgNB
 dFIK0n52+Hw6d5RBtqsWbp9Lr90cx5FKaltMVZBqKZC0vBSKRYP7UF5dDcKq+eY3LBFK42NBhI/
 S+vzRtEI4t8yEElEnamxd7A4lLVNkiHU8+d7NJbbwHqfDbxv6rb7tM9MhWq85rV2jn3B9jxArYJ
 iQPrQsmvsZX9ZBE9zQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX1a/JsiqigdmC
 mRlJe0UvnAN3+iqYTCIj+BUoun9gb1UEBkhC/POMeadpQJB2J2hXsc2szJ4yIFV42mCaLKQ/REj
 7Woq+Hv2Np+vYPekf06JwEmBNApmEiA=
X-Proofpoint-ORIG-GUID: AksS8MfgxbNCE3WL_QjrgfyaJFnz9asd
X-Proofpoint-GUID: AksS8MfgxbNCE3WL_QjrgfyaJFnz9asd
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a0fc cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=IZW7KYpaKWbmseoJkFkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024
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

Document usable I/O virtual address ranges for VirtIO-MMIO devices
behind an IOMMU.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/virtio/mmio.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documentation/devicetree/bindings/virtio/mmio.yaml
index 0aa8433f0a5e..3ecc2ba99cfd 100644
--- a/Documentation/devicetree/bindings/virtio/mmio.yaml
+++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
@@ -33,6 +33,14 @@ properties:
     description: Required for devices making accesses thru an IOMMU.
     maxItems: 1
 
+  iommu-ranges:
+    $ref: /schemas/types.yaml#/definitions/uint32-matrix
+    description: |
+      Usable I/O virtual address ranges for the device. Each range is
+      encoded as an address followed by a size, using the parent bus's
+      #address-cells and #size-cells values. The address is translated
+      through the device tree bus hierarchy.
+
   wakeup-source:
     type: boolean
     description: Required for setting irq of a virtio_mmio device as wakeup source.

-- 
2.43.0

