Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F10C606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fISHlCKb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FB4910FBCC;
	Tue,  8 Dec 2026 15:43:42 +0000 (UTC)
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com
 [209.85.128.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C45D113227
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:51:31 +0000 (UTC)
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso10490895e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 16:51:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796431889; x=1797036689; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
 b=fISHlCKbUBOtWvrGBpVZcjJJbFIrYQ5d+laGyN19jTVj7rvLEydYZHP5KwgwA64l5s
 BmKO42Ovlw8rCbxkaZDqFAC31IewCeZROkhZ92IaugDLZkWbsnbZQO6lcKTJdu17HQJc
 ftKNybV5yg0rHFj/i4xUwAA1Vsyo26dNv6FU9Dv8RoeMrgtQTh8WwUItcRiAx5LW+dJe
 5NXglwYoTmZe6zgjPI/LIMKru6WyvKSasUFrNSIwg2emz4BM965XmkF26HotNfi5BJR1
 +kA+4Y0CKogXZgKrPPc8+LMqeWKX+ydZl+t5m8+6qIc4Vzv1a9MRrMsd5sC75xShYcRW
 pwuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796431889; x=1797036689;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0buDACAwFKs1enLXmCk6BOLtqHzil033Ys3VHq/xbU0=;
 b=qr4LlvxpEeRKVU+OHxGhNjJq9sUir3ZetHtom0mQrhL0Oi00eBpNuOu6SswMIlCPqq
 sWmqjRmuJMkbOax2Uds2R8KC5Q3mAsduchKVffPDHDD+oDHFHPqsd3aDtrl3JuJMLbq0
 fbG4c8nOK8E50OcfbkCIi8GV2g2RqsQhw9rEM9j9++K3W71vADYTUpY+3b+e9vVcVbG2
 F6moNlTpZHklMQW7l8/1I/jQgcBNMC8pjH67r8zHMwYwI401hE6xXmHj3+ckTc04+n8W
 4MGMrjX/SdRG//Z3QSeMchKI5LxWB2z+/7zAUbPR9yedqo6C26MgRXsZigU1Z8L3jpGz
 hefw==
X-Forwarded-Encrypted: i=1;
 AL+hErH1fdwK4zdpUZxAO5wWFxYatBLsyP5UNFdIGUIF9cIeBFZ3tfMa4+rdrEM74WoKqntO8/gvKErUCYg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/vNJc7CFQZkIqrR1g7hWHy8oZo0azviUDnmWX53FF7I2xTL20u
 8Hgu/HVLF+0ACEC63JrSqf3mo0oYGpRBWqJqvr5JS8ydYSKN68BHMDq0
X-Gm-Gg: AZFdTZf23X+x7Vj+kCvZPVXs0/9BHfzrYoq+40yP7V5/cC7t3Qb6DNsTxIhZ29PnshM
 iGY0EAMCsfO90ncg4Q4w/VI4RI5hLLg2xiPdykYiQM6dgDLuf+DmEPcZSG+QtmiSrZMQej2K85y
 ObvQMr6abjWL3JlTVFqvNWtpzzlKB48uWWjZDqHZpsK6d1zSUm80RLrIAt7tvVZS47uHrD/8fUm
 iQfuUbjjrG5BkJGIv3prTk/6XPslN4FO7add3Nf6+1ALjtaPwMYKSQxwhe5cgfOgRGUEulgFffI
 ZSFuVckJ0HdtZQBWbUKXx3BzKDBBu1SzS/030MXuB3kOz1b7ul0v+BBOjHUijVJi9QViTYmzu47
 /GFbaACw2C61Za4qJx05RSs18DNhJrvrGLt+Yvzlbk64IKiaVz9ae9madyVLPcinfH38pONUR8O
 06NEweCxNKNWXMmZAlcY/aDhOX4r5jbKJFpyrczN38RCVwixKw/F+hYlXkylEGqDrFsEA4ZBymQ
 tYlLbMNi2EABvkE46nnkoxhalow1RixFGbM7MhCKNvlGUlQqWPDaDIrzTg678h9MGcfqIqMDAYQ
 aCzfzYklijDIIra9ocVk4wcLoAwtyEjJtIACcrJKE2CpESUFLMpe4SlYllu4wfJvmksM6vHiCDL
 tZxt43NFNnscendjBayzeKWwLh9XgDiIOwWVSHTIxoajtv71WEwZorCmmhiRYf0JH63Zac3bgtB
 dq/WY=
X-Received: by 2002:a05:600c:4714:b0:4bb:d8fc:22f9 with SMTP id
 5b1f17b1804b1-4bbeb877146mr68792755e9.8.1796431889328; 
 Fri, 04 Dec 2026 16:51:29 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::100a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8d7csm8901839f8f.41.2026.12.04.16.51.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 16:51:28 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com
Cc: pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, andreas@kemnade.info,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Luka Panio <lukapanio@gmail.com>
Subject: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use standard
 led-max-microamp
Date: Sat,  5 Dec 2026 01:51:13 +0100
Message-ID: <20261205005118.884885-2-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

Replace awinic,iled-max-microamp with generic led-max-microamp.
awinic,iled-max-microamp is kep as deprecated for existing device trees.

Signed-off-by: Luka Panio <lukapanio@gmail.com>
---
 .../bindings/leds/backlight/awinic,aw99706.yaml        | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
index 60eae50ff742..0690e0e0de65 100644
--- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
@@ -45,12 +45,20 @@ properties:
     enum: [ 1500000, 2000000, 2500000, 3000000 ]
     default: 3000000
 
+  led-max-microamp:
+    description: Maximum LED current setting in uA.
+    minimum: 5000
+    maximum: 50000
+    multipleOf: 500
+    default: 20000
+
   awinic,iled-max-microamp:
     description: Maximum LED current setting in uA.
     minimum: 5000
     maximum: 50000
     multipleOf: 500
     default: 20000
+    deprecated: true
 
   awinic,uvlo-thres-microvolt:
     description: UVLO(Under Voltage Lock Out) in uV.
@@ -93,7 +101,7 @@ examples:
             awinic,sw-freq-hz = <750000>;
             awinic,sw-ilmt-microamp = <3000000>;
             awinic,uvlo-thres-microvolt = <2200000>;
-            awinic,iled-max-microamp = <20000>;
+            led-max-microamp = <20000>;
             awinic,ramp-ctl = <2>;
         };
     };
-- 
2.55.0

