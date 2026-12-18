Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF29606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=vglqFwZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FA2D1138A8;
	Fri, 18 Dec 2026 16:40:32 +0000 (UTC)
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com
 [209.85.218.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58E9111389E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:39:54 +0000 (UTC)
Received: by mail-ej1-f47.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so353001866b.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797611993; x=1798216793; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
 b=vglqFwZC0lkmxmF1HI2wMMRuDw9GnT16VRH/U5PNktxiGeTHwlmizvvqWsEp0+A7+o
 PLrg1iXrt1TJRWTPSLtN6i1MpCyTmzxuaI2YvuzPY4PcBxBkTeafeieIpxipapbfK3Dv
 SmkCSX1R6McbvtKDN1k/EnmFsNI+gfxjspNE5iLSyyZ/m3LrM0ICuymW60aj+Fx9+Avk
 RnwlLgqYmDdPaIm9oqCVNmT0nF391bWpkeAJTzq/fuIbL74K7pVJxmFdgLW2mxaSe8sU
 a7xYP88NLCmnR6YkcdTHINWSFQxrXQgRZOh/wApoXCNlYLWkmrw+5Cn4EGKeKMNpOAKA
 9cmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611993; x=1798216793;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4YRZXLTi8WjKkZPbAOArRpTREIFsyfxVr0CNZl6iraI=;
 b=P340JVoOF79CifigfQ2LJWCUNCxv477pRAaSWExVT6FckkPQZ3xBf3tU73BrNpQXyZ
 IRYDHhpNeoqi7Kkvd7pSvkfckq6hp6HATL9yJEB0SshCCOTtWktgUbiv3pjC3GBhn+ve
 Gxl2kJKip3r8wyejPZiRisT9eWd+MGEmP/PF9gzhEoYjSDMaDrAVBFE4sbfyZqSc4o2x
 YLQMBGpPC8tNMfT+sMiEr23qLSzHPyUaS45Ko+HbY7SZ3KsO/3CLzJdFFUBYpiyNMgex
 z9pzrF/pFImXSqKMnsVXIYcsQFS24oghxavkd4hlhhdGqA1nenhVW73ytrRQBqf/OoVl
 yrgA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLIXMzp84euKSaO51IYzmjN8fhfjjCSpthv/fN7PmKMV7vQfy1rrJhGCsCog+fcyxCnRY042iWzZg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKnUwVrAU6lGaJm02qrMxKqsjZxD8y5WgBwo/tMhhjZMiFSTl1
 J+6bS3QhzhVCDFDSDpd3V/XzK+kLReCuf0IYPtjkBjoTnmRv981+ls+7itNqCHd1o3s=
X-Gm-Gg: AZFdTZeK/XikiM93qvxxTSEQsj3ztgx8aUYF9dSWG6ikcZjZC3gKHLLQzcEarVideKd
 9tc4ayRd27nmXw2M5DJCQ6HuYPN71fcrTEAFyK9bbI1oA0UW3epW6xPW7XZ1QTlZDrXcHbdCYQj
 OTvLtI604uGqoHZaVitk2W3bhdnSfHMoA9Or/7pAJf6leOO/sc2eOrYxmogK29UsZrbPrFT/3+P
 nMkaWbfpZ59zVeK3hdEliOfBhb3Q+tsf1vT3eu3ZoTmuQc0ziZfeEZ+HazjptagqxE7jZIWdfN+
 kOrT5ychL9ojd0KpcWKc11f5Hvf/bdhYnx8DlicwIiX7EqU9a0lCBKIi/VrHuEGnSt/SBjB+BPf
 XCU6Oqmfz59rji++awO/cRWRWomm9p3/LbbLtwL/8Q/1kdAjhPhyCXnIZHIi5dtDlFPh/WWXbh7
 KwqMGOoUWOICvfSE+o5QOtfo0cCHuGinZlftr3sxKCOSL+VDHpRcZoDVgr1tl1ZknfI/B19cDmZ
 mD7hDLOJXk/u1Bca2yprkwuezZp2MfnI+YWKgO+SpHMH2yiPQ5msFfE4bEfIH/IU30XnRtS2eUj
 6Mk23mZtWXnyQFJBfEETMSJAWgQlmwL3DA8VSJw7xvZ2NhNyvilJMTdZ7axitI1yBUGmEXO+vqI
 N4j13N0+wLdzzPd/ooZG8FUBkQXcF
X-Received: by 2002:a17:907:d0e:b0:c51:f492:3396 with SMTP id
 a640c23a62f3a-c56a35c6c9cmr466051466b.19.1797611992833; 
 Fri, 18 Dec 2026 08:39:52 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 08:39:52 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:41 +0100
Subject: [PATCH 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-px8618-v1-3-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=818;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vpWl4mhs42fKPtatK9tXm5kVYfkMuxd5tbhLivJDom4=;
 b=+aIvMToqHuvBVI9sgMoC9mTqCxvP6pAEg/jQPscbJcOq2k9+c/6I4HCnUSY+9tNSVmoAwR+fP
 WTD6q7BfYmRBL7bq/dTaud4XufXmry+IBGl4M66+bNOu7hX/UfVZvFk
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add Pixelworks, Inc. to the vendor prefixes.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.56.1

