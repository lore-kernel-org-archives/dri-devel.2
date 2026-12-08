Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6A9606A336
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 12:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLLPY13a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C348810E6C0;
	Tue,  8 Dec 2026 12:42:10 +0000 (UTC)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com
 [209.85.218.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E12910E6C0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:42:01 +0000 (UTC)
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c5545be03b2so413760466b.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 04:42:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796733720; x=1797338520; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=pLLPY13adKe/ikLqBre7LKNaesnzLtzPU42KBXY1OGzOqfIQx3O/12ZZYa+BwOgM8M
 8RM6+JUQy6MkobmXgpMsejijkYWgiHpJlkX3PSaRGFRP86aAqrjXUD23yu6YWLJbzvhq
 QORgCllE+AskKdZ0YLtz9cYUo1/ECG54vg0vgIstm89WHS/WN384whDWUFvxUPo3xuKq
 l/ZnXJHLVbP0FJBS+epi1IVN0DrYyn0zzFfOsSqqtHprxr4AouUxW38DQ+ve4CD4MS/w
 uVpHT1jeIhdpq4NuJpT3GK54cvWv0CJPs3sLd18katmiCIXZ8Sr4J3x2zccR/wWrj7Zd
 GrcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796733720; x=1797338520;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RasVRzt5BSAwU9nANSyfsH3MNXe+l8Z8yVQSBiyQGz8=;
 b=JzS5DyTzi4WMJC37xI7XZm0iWxRbzgNOe5mQLTLAp3eugKHrdpFDjKPkBn7729vt5A
 q8pjvZDwTs5zBwmitx5TVrY+VoESdVKbZTLjDf3ZWIpoiIJq9hG1efqbBoeoIG6o4LTq
 jbBI80mhx7G32TE15GNc4PWDvZTQDzEHO2hiAsokbmyupDKoSOVjmqE0okPMgWlbdkPp
 7dkJgCf8BC73DX+HKDD/+ZDvrT6JgHlCi1KYRMvwopIk0pl8w/zrSMAc1cxNmOVPXNrv
 wXjRqqBhwxPYGDWMwRD5DTLQBONpjSJLAJfGy5IwGwWSBq3z57gHs9XdzOveQWcPJMj0
 7Zkg==
X-Gm-Message-State: AB4q+uGQgxGlIcDYRZ4sK4tYHZbjfenQtu68gTFGSBW9xvkpLlWEIAXp
 Zq013mNlfORRM2w2tfelkd9djmHhLCn1LqQ2h45Sy0FcywdwNMBBV8hi
X-Gm-Gg: AZFdTZfxNtAuaWio/SnoRtkx9Ck/DQKlbaLJrkcXraQMwlnfHJ2CKOD/0Hev4eiOo2T
 cIbxz/5NA4N/ZT2jMDTadqZdtw3ESiDqQlyAV0yiyaZydlqzlipBfzvfNU1hYC+hCg5Z8t+/+x9
 OEqUlFhc7+2dJiS4kvHNs7trAJ150nyE+pWaHctUT2duCAuuZpUxSVXIpzz1ldrPXGfelz52qCn
 boW5gFCY71ty/jn/GUilQ6oX1GmDR3ASsRD9KdjfY18x9FziHA77Xh2K73elRIXR5VSSalosFaH
 8QCSNJNcWqrz1zk3s6Wb2lr8d34bLlQSsyffiYXqeeHB0GAkHvVmgKmHvx+Miag9MxsIkctwsle
 ckUcA1UrgyVeNrzizsP2ahW6SRiW0hC3CKIqOsGlByqHaaNnnntFcgIfE5Kgk3uvBbaWeTayfc0
 rOQzd0X4WHI2UAJH6AtdXELFpscXySJfumaH7vOHagezojl4lm1ys7ZjUrzvTW3Mm5bI5ujJMNv
 2Yvmh2URi0/Ii8RRGlqPE0f00vlu6Uqp0ltoXCR3SQJD7x1P9dzBy1/z//p2hLHIxg3HKzSp6EU
 W6/1pL8nicbqqMay1Eqsy8aSH3zKeU5sc5e/Sqexkg2SVpvbcBxhgN1kQHDi+GxIKp6BJjSvjN+
 621zz9bdARA==
X-Received: by 2002:a17:906:d555:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c52621f7019mr860964766b.22.1796733719334; 
 Tue, 08 Dec 2026 04:41:59 -0800 (PST)
Received: from xeon ([188.163.112.54]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c525b2b7624sm513146866b.5.2026.12.08.04.41.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 04:41:58 -0800 (PST)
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
Subject: [PATCH v10 07/12] dt-bindings: display: tegra: Document Tegra20 DSI
 port
Date: Tue,  8 Dec 2026 14:41:36 +0200
Message-ID: <20261208124141.181932-8-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208124141.181932-1-clamor95@gmail.com>
References: <20261208124141.181932-1-clamor95@gmail.com>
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

Document the optional port node, which is required for correctly modeling
a dual-mode panel.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dsi.yaml          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
index 59e1dc0813e73..0f4837648d179 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dsi.yaml
@@ -83,6 +83,12 @@ properties:
       gang up with in order to support up to 8 data lanes
     $ref: /schemas/types.yaml#/definitions/phandle
 
+  port:
+    description: specifies the connection port for the dual-mode panel
+      and is required only when the panel is operating in dual-mode
+      configuration.
+    $ref: /schemas/graph.yaml#/properties/port
+
 allOf:
   - $ref: ../dsi-controller.yaml#
   - if:
-- 
2.53.0

