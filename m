Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 663F9606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oaEnxPzs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3E6C112A50;
	Wed, 16 Dec 2026 15:51:10 +0000 (UTC)
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com
 [209.85.167.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7CB1112A46
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:50:40 +0000 (UTC)
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c3a2facce9so1314178e87.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797436239; x=1798041039; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
 b=oaEnxPzsbbRKbtjpwidm3RIMykYAuTeD9MREPVAX82IynzeKL/O/VqmVAcnApSNKtg
 ntqc8XRAkrEbV60un9AoDglMm6iqAjTv92CmDMcwhi/erUN6L072daS5vdt3926oiESG
 4HnTrGc7pcg3yTYnE0H8q+7p3UIsfS16xRnrhlJbH4VXXI5SGzF54h3I3tnH2GX7t5YS
 EGGv2YgQiU52+sPdq5AujNGDbNEUV21d3qiHF+ll5BPdIk7sSc5J9G5YUlHyn9hPvds4
 7ZlgStrPud9egKZqr8qqMxSHHAo2XoNQG+E3XRZ2DbFzBbJU5LOTMlfR3MQ9CajPfhRn
 giEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436239; x=1798041039;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/DogU5Lw3ibLWFp9RuNs9H+x0CKKRLfKO359ZIRQLls=;
 b=uKe+nbqzqVEBZda6S3VfuI8UxHJLjn795HsT4ZfyfhYja8R3RDqCYUMNXCRdZH3bCG
 VIqukYCgebcLGKVB3IE3GSZThhCJTp4GGE0Vt1HQBXIkfHwgd1JbrFSNSBIkU/H+/AKw
 QyWz4HDwnXKMCsRS+DqVR6SQbUnu9p6rwtWHlq9Ke41szyHhPJDBVMZMzZsxDzq9blB0
 KAJz+W2s09pYt2alcL2Iy3liSHb4fCLGWx2LcQyXSxzBMyydpp8KAQ8p5dkv33NZYKPR
 4zvMXTtsm1JN+3VQxYgYv8FHMTME/pjfF9kNkqX98AU+Z3X49jJRlBbxRBLH0IcWGq7U
 50OA==
X-Gm-Message-State: AB4q+uGWm7vrQwibxN1s5Ho6eRnjwi/ynBeGLkC72R1F6SN1SDBsAW83
 1FJC91DvT2Tp0LV8Motq0pcGBEhlMxDlN/0Jj5q2Mv1DuaVw9In6PSwu
X-Gm-Gg: AZFdTZfzX+H3cXChdJl+/ylrTDkzNxCLd25w0Okg879zkj7h0H6QkXa5VNvUU0uMdoI
 lHXA1RIexMs0SJMdY21lohpYdm6++2J1KHGvLQsYNZs6OCHkfKjMTZPBo3IHsxZsYtg/LOn69Ms
 tyzl41h7RzEN0uimIPb3T4VixeQ0WQzaKXuT0A1MFfeZMurI/ZCgjvVw5tYlgvHn7WyUDGtZGOm
 Fq53WoeMaXKMFSrka3+MRmtg+4XffGlaRWi1xLqbaz83MXkSTDB6JTOOUfy8j6A/nbTsHXGE1rH
 p7uZRPDO+yYAn5/5Rtsg1NxYRTf2QKPdWSf6T5RBr8E1D4vpIlGOOKKtALXeaVeKqybLcofWvwe
 xbcu2eCxGhXz/K6XQKp34Thg5lRMdJ3o44hiOptK+tKJWqybuotzFCKrttKRrhU09oXqci56njK
 INewaqz2TuOHOAJKX+ppRbk4s+0gri66la6A5k9YXO9SEDpbBlNzkCPZoEvuz3XXQncNQC9QRS7
 Om6mDPUV9KT5pEYFHHMwR+6R4c45rfn+ogOWnLQXtJT0LxRAqbimdaGcvlOkdEcgeBN0vL6jIZX
 98HkZvbF2CH8yjzmkwFr3FpViab1muBDwrn00gX9UdDuqpoaTkF6i0y9fC0P1sEGv4b19+MgCF2
 wsP3gtylo3B5wruS02HdP00Dy/RR0G9CHYTwV+BjfmGvCxRFLMgrA
X-Received: by 2002:a05:6512:3b24:b0:5c5:5377:d98b with SMTP id
 2adb3069b0e04-5c55377db63mr475864e87.21.1797436235248; 
 Wed, 16 Dec 2026 07:50:35 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c555607d5asm75285e87.73.2026.12.16.07.50.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:50:34 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v11 08/13] dt-bindings: display: tegra: Document Tegra20 RGB
 port
Date: Wed, 16 Dec 2026 17:49:51 +0200
Message-ID: <20261216154956.405944-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216154956.405944-1-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Document the single port used for the RGB output link. This property is
already used in device trees, but was not documented.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index a42bf7ed37a28..77ed36ae881f8 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -98,6 +98,20 @@ properties:
         $ref: /schemas/types.yaml#/definitions/phandle
         description: phandle of a display panel
 
+      port:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: video port for RGB output
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
+
 allOf:
   - if:
       properties:
-- 
2.53.0

