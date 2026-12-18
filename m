Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96935606A687
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK6Ifv5b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84F3611386C;
	Fri, 18 Dec 2026 16:26:12 +0000 (UTC)
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com
 [209.85.208.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 050B311386B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:25:58 +0000 (UTC)
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3b02426c82cso19967181fa.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797611156; x=1798215956; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
 b=jK6Ifv5byp5thtUn2yHdwSikhNYylhbHKw3vgcxuXTlyXzTs4CVwnLnRUi8sxNrcPL
 XzTboxmDlYp70a7Eo2lpsW7D4j7cFxxSRsxidNe135Nlj1jhn5l5uu8iBHN9JwElsWYh
 0Qk1p+ySVHBzoUpEMzpaUbvQ1nKOZ1erQwG8Jglkx15gDwOBMN9FlU2tHMQD2c87Idlg
 MD+w2NV2OhHOKI9nWyKvtxjvDNWC3W+n28W6Gg0TCXjqPoe3AgZBlOZ4JR6Eid2DzgcM
 a2vau/HRLR1zoYTUnAlKhF/pZpbO/9/12Qi4R4oQfNM5ngCWIfjPsXN0JFoxh9Wi4cFb
 RumQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611156; x=1798215956;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
 b=p2zCcWQnuq/WQqb4FE35orPUNLWN6ZBysBfLchrlkWAcC+v6AHlJixSvBbH8u09vhk
 OOIHPFW8hWFo8sDvNevEmnzjCmZc0VZsnglIcYzFqq3kjlneAAFr0D/22lepzUGxuLlD
 w9mvAdtuf4CdbX+DZtNobFHJdV/wYPM95FCtLzli7WVN4QTGkO9NpPEqDE8uQ80t1Hkv
 +5iBgsghD74AK1RDFAiTs2bZd32MpXKFP8HsA1pVuwjxINYdA96HOu9RHjFFLZPM0n97
 KPy4Tq2RC+L/01NNgH+EV1HtWpCZsp308bptjLMxx5PkaRVBGOr5WgosfLkamhfqu/D+
 FA7A==
X-Gm-Message-State: AB4q+uGnXNPNtskSQ5aJyszOtgzOij9dYMFCBTQ/+rPjPLtwFYwxp7us
 +mwv6uRWUcirkLmB9lvadTgA74VYVPz8ErulBFUtOASGIFkZyGq7XF5/
X-Gm-Gg: AZFdTZcl9QyN1FMMwd1CjIEAMgV8QefEpj0clrUiuljxXF2pI40I53/VajUjWYXHoZ3
 DbhOlM9ORuDtir80iVQW0W942ReDwT0MKSKTybtUKRThw1x46nevL2rbEiKiYOZjQe02Tw2vEex
 vnEcl8EQXVQ2UnLhEtJjWoofkL/O9YF40se8QKpMDFEse/1Ki/BcsdhyL359eq3JL+rDmoQASu1
 JLnq96+Tx0TZDLx5pLLYWiYV/2SCt5fSm7S94xqWHOFx3CwV0SuEcEYaZyMhNZau7rpJIrctch3
 o30IPq8o7oVGKEwokyXEcwD/qlg/oxsfbIA7CKBO5ZtGDIsOYLAHEPJgTtTDVpJpxqpc+AOACph
 gLhHkgFMegpwKPeg8mR+Z18X91jCBdTbo6ssSiTm10G5mD373shMMGSMQCmJsz8ZzI1wXXAuy9Z
 aJje/6k2vfvnLwWKieMednfhKWfad3muggXpko4izcox0aO+gYLqCLUJxIL3bwlDknyf3iKNOZQ
 L78tA13GWi1FF/btGCzbup2OrQS++lOu9y+TBwkTDKcBJccVhlqhfrjCTl5hx1HMZk4lE/xAEdd
 4XSB0rCbMF5UrBP1KJH0TUm+/YDMoKB0czWjzgvmQ80BtRrD6CYffMlKc666eWmK2d7mWSX0Oca
 MeI4Cpp7kPcHMBPxrkVgGI5p3+GF7Yqqu+q2Vb2+DyT8nBB2ghVQJ
X-Received: by 2002:a05:651c:a392:10b0:3ad:6e95:50d6 with SMTP id
 38308e7fff4ca-3bba60e4e1emr9555051fa.15.1797611156141; 
 Fri, 18 Dec 2026 08:25:56 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:25:54 -0800 (PST)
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
Subject: [PATCH v12 08/13] dt-bindings: display: tegra: Document Tegra20 RGB
 port
Date: Fri, 18 Dec 2026 18:25:02 +0200
Message-ID: <20261218162507.144870-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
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

