Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAE7606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=jkkyFI7q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2108310E549;
	Wed,  2 Dec 2026 09:30:26 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5583110E2D3
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:12:33 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso91082865e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796130752; x=1796735552; darn=lists.freedesktop.org;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
 b=jkkyFI7qCZpBpB+YhfE6LpKV+PEtZUwN2KdTd/U6k7GDOm56WJOi113EBMqOp7xKb9
 PCbGAeVxQlZV7gKbDmKv/GukORgf4cyH8+KZXNOKlVpopzUUqBNPneILrkAv5QRcwZYO
 ivvN6Qi3XAUEmN+cCPlIyJv02LWC0oP4AGYhY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130752; x=1796735552;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dW9ep9+3U5mlV4D/pGNDApFLEa4SjR3vhb9uY1tzpzE=;
 b=ftn8StN4/RbwnzU/2algR4mUnN80ND1o8rQ72kylvSoow+kr+9Aqe21jfJxypq5Gsu
 x2l9BXl7/5rCwcUMGd9tx9X6HS0OPqYYwhWEgVy0dNLliVkmQ75/+pTkavnE6ApIbHne
 2P+zUbn1CdWn8zSbeH4ffpX1S3ZJ4ltwvjg8AL4BEfhhbBr3ozUFGoAAcVcd2knjuGOZ
 4MpIkJK03FR05hTu52QxmtYGsWe0VOCTd2Eg+HMHvuZIkR1N82eW+ByzpZuVa//8g7Pb
 hmBfpBG4okShgzOrGtNphHWT+fKAHbVFKy6/+rirpgBmxmNEnMRxxefuvT75eE96op2w
 lLfg==
X-Forwarded-Encrypted: i=1;
 AL+hErEjCXvShutYrL315YfPYJJsDq/stbP40EdkEh0ikcmo01JuI1UojyRV8mTbBjBeBP5rLmR10dNeaF4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8S8xhxLj8/y1uTaPNfIw7TKJ8mGuPd21oLL4HZfFj7tcjV9Q3o
 Tj5tYzjWp41uSWRo9XkbhIQEYubbAjgPtdft0Pzd3Zqpas48bUPjegjaUqK+HxpeIw5gCXD1vgc
 TCnZsw7tgLxj3v3vrleO36+45iNtBsg02UmlREv0xmsU9vUWCFIze0l5xATwP9l7OApyXPBbkhR
 F9HeM=
X-Gm-Gg: AZFdTZdKugVTmYDkNrDSFVsOhi0vFOziKhTbIn6Jzp4FOHCqZgsEAVuK61zqnplXOra
 u1QXAq45UpYV7I0P9lJcmJRpr0VquDOTYPLrY5Zv7avAM+XURFYOqgbwsGPAHlIrfL+oMbZX51B
 N6wvHI4rKJAbkK9TGPFEt8nwtnLLdTMXI2ADw4y4f16kHHPhSsPdVD3lGNP3PWTOK4LyJTbR6pZ
 UfGhctRGqjSxvI6kCngpXcc57hoOk279PPm0QfLNaJuh/+EPCEKShYeG6PXelf4Fz9n7X3kXhUB
 olq3NYkl9+nsQlPG3g5AhT/bJb/Z2sbrZNUz2QhN+hYZQ8ozILpcaMAwIKz+ZkP5V4qxS1gkJzM
 /9MVqao34/rncI9hg5u+7tVL9HSgy13cmY9Qe1I215KybjLMA1oHYXhA8BILzwC2sYA8dQIMqs3
 avlvk7bZyYmDshoc/m881obYOjphhg+zt9FJqIkkmFRr8Bnrh7gOmk4Mrgw+q63PV+bjBxKfvda
 jtiXboG9bbWJyZi4+V26w2qpfJiQl5xIb3yVWrWI/DF5UihVvh183+Pz8NOavPdnkLg/B/ysm+M
 cgh4DHYlaKTgPZenYg+NzWec0+pnmXtHvrl8DnOF2rfz2rAMPYY6aID8D51pZg==
X-Received: by 2002:a05:600c:a08e:b0:4bb:647d:dabe with SMTP id
 5b1f17b1804b1-4bb887c3afamr783584545e9.3.1796130751671; 
 Tue, 01 Dec 2026 05:12:31 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:12:31 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 4/6] dt-bindings: display: bridge: analogix,
 anx7625: add #sound-dai-cells
Date: Tue,  1 Dec 2026 14:12:07 +0100
Message-ID: <20261201131212.161224-5-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Riccardo Mereu <r.mereu@arduino.cc>

The ANX7625 driver registers an hdmi-codec device when
analogix,audio-enable is set, so boards wire the bridge into a sound
card as a DAI provider. The binding does not allow #sound-dai-cells,
and with additionalProperties: false any DT doing this fails
dtbs_check.

Allow #sound-dai-cells with a value of 1. The cell selects the
hdmi-codec DAI; 0 is the I2S input, the only one the driver exposes
today. This matches other hdmi-codec bridges such as lontium,lt9611.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 .../devicetree/bindings/display/bridge/analogix,anx7625.yaml  | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
index 6ad466952c02..e9eff7b43806 100644
--- a/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
+++ b/Documentation/devicetree/bindings/display/bridge/analogix,anx7625.yaml
@@ -21,6 +21,9 @@ properties:
   reg:
     maxItems: 1
 
+  "#sound-dai-cells":
+    const: 1
+
   interrupts:
     description: used for interrupt pin B8.
     maxItems: 1
@@ -226,6 +229,7 @@ examples:
             vdd10-supply = <&pp1000_mipibrdg>;
             vdd18-supply = <&pp1800_mipibrdg>;
             vdd33-supply = <&pp3300_mipibrdg>;
+            #sound-dai-cells = <1>;
             analogix,audio-enable;
             analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
             analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
