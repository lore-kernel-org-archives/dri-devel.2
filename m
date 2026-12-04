Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C14606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0c2JmUFs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0A0E10FC21;
	Tue,  8 Dec 2026 15:44:19 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63FCD10E68C
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:28:14 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso8359005e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 02:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796380093; x=1796984893; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
 b=0c2JmUFs0v210amsGIY5Q+nH8Mfti7PudSuQgoqflAb43N0R6TC3HMMoUaL5xBP0Xe
 4RwWY+r//RXc5LM5+LIbXXs/XbsC5XzTOBGFQMdURB+Tw9BPQw0z+HJVwIemqykzhvsu
 lj4h/vUtgGYDFw/amMdqivXmJ+Wo8DOSgMNH4mvXJJW849G9eyivHj9ZcfcftN2JCCJe
 K11WSjzL5oKTMzpXy8hzAcr4JehLUQiFmDScEdbovbnKx1r5JhUj5QOIOXAniOw/5ePt
 ybhRxBmwkIFDgTzzL45U138jdwFv5CDoZk++2MFhJO0LhhbmFwpMSLW8l2d/6h98LiaJ
 ZUrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380093; x=1796984893;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8apjcZrpVedWEgri0n5GQ/ZGDc2Fogfxg0WjOYjJxCk=;
 b=FxRQdUQUPXqRJfD3rTZkdW4Ap4ytHfHZgBhGLvwKa/h/pvi6GNN3522rvvWUjRDfGa
 hNpuyBLD+5L5C0s/RFddyapalrkEzkuSmeB4O7RXinZgCZHDudY09lWFamejWqZ8e3jy
 2DNh56JqXK4w6VvHZiZvBYLmQ8dWWBn6bGDyxQOtjnNgEkAdXPm0mtJcKFagGoNGgIAT
 AOv1e/+pfIGqjVb68SLEDqQuWk29ik8Obgmrd3YHPXkHGVVtrguvR5xoTt1gamF+EIrw
 /uHpUHsxPVFEkJAQq1v0TB9o/ZUnLeTuZKtl8ej4IC6CbXR6QREtx1N2P2KWSuFIemUI
 75ZA==
X-Forwarded-Encrypted: i=1;
 AL+hErFxH6xYrWnVuSjvTT4lvNny4w/hQUHfK+2AnVMhFhH5FCwu7bOORagLvzbwHwJa18lwJWe/XQsi6I8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z88emuJTPupm00UtjpUaDiDNvUl2JQgk5xYGfqKB9y6jlJ+8qVs
 MROiI0kdcKZNML02UJTOD13S3mpmA0YMhZ3rQdv8DsMIiguBzCzwLE0=
X-Gm-Gg: AZFdTZc/kDSVuSO0mDq1MUD4HUaGhmgdkSrSXBVz5jIqVtNQsuPsku4O8ee5AY0b/bV
 +FaZrMQx0+ZmDNAOqgOtrNUl3wj5K0OvhQPpV0hHgMju0SlqvG8rrjIhpdTCo/YO6OwhsSCUOuK
 wCaJwCx2944Fhjd7eGDDDnqfqICTsPiyVE/1FbUL75WEE/aibynR61to6k81BTVs2qAwNgRa8JV
 jA3QmmSGHuHH8AL0XJyZuJk1SjFKWv5TDDyje8DbzgqNkgbY2VaGsHVLSo2pEPrTlqzVzRgLRUC
 DUcflUP678tSDVYT8cW9CWSo2T9V62/Nj1Baja1ZWNa/JoMMyvHUIfxh0Ah0JOVY/nT+c08ObrU
 uDfDYmrEbYM4Xr/NliQ9nDhVTBtEBrRCrlioDxIdXeeDnyXFQ+L12FWIy+CFbJhYOrm7unmMrpy
 FMUQBWY3ceIr9ZhCbCub/QwnxUULshU3l+DXF+TbdHCUAD+/DWP2oW3Bz60O1lupwA5foaSD/XR
 rlSdm+/xZw8p6sj+Fth7pUgRutzcYKsIHz4z/jtWFs/hm9eBHj00/4tl/to7E4lAHk/ETbld13/
 d7t0jdmCoxb4kLktq4CkYCc847D8+TJU9fhbmngy1Aafl1x0NQdu/7WEjnaZ6KmTUbnJZYKzEXg
 dtV8QfQm9+yBp4k0S
X-Received: by 2002:a05:600c:3b04:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bbeb8cf058mr27122725e9.30.1796380092769; 
 Fri, 04 Dec 2026 02:28:12 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 02:28:12 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 2/3] dt-bindings: display: vop2: Allow memory-region
Date: Fri,  4 Dec 2026 11:27:52 +0100
Message-ID: <20261204102757.47697-3-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A bootloader that shows a splash screen can leave a VOP2 window
scanning out of its own framebuffer when it starts the kernel.
Describing that buffer as a reserved-memory node with
"iommu-addresses", and pointing the VOP2 at it with "memory-region", is
the generic way to have it mapped 1:1 behind the IOMMU, so that the
scanout keeps working while the kernel takes the display over.

The binding sets additionalProperties to false, so allow the property.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
index 93da1fb9adc47..be75c5ee7042e 100644
--- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
+++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
@@ -120,6 +120,12 @@ properties:
   iommus:
     maxItems: 1
 
+  memory-region:
+    maxItems: 1
+    description:
+      Phandle to a node describing a reserved framebuffer memory region.
+      For example, the splash memory region set up by the bootloader.
+
   power-domains:
     maxItems: 1
 
-- 
2.54.0

