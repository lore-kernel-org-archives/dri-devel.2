Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD99606A33A
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hdQFuUKO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 313E710E6F8;
	Sun, 29 Nov 2026 11:37:26 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 292E710E3DF
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:03 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bb6886d30aso90860505e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952221;
 x=1796557021; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
 b=hdQFuUKO2aiihmCp08WxjyfHhJvxZIn2xU+w57ibhyYCFxOvpBGzKB7PeQQRj6BpEb
 VQpNwx/IjDghw2WbE/qAkeie4XWuh7Q5eCA7o/Tn4bA403HPN/cb9XhC+i5TkHOn7XvP
 ZD9eljAqRLDj0/OF+Kw6gKH2OoJ1g2KuE7PX+9XNU6yKYXTph6BVvDinwtaQt0SBuqhG
 aF1FJ/F+z+45AwsXCsH04vqYSJxjHwPrJZaA2n/lSoVcTY0H0nvPRL6fWxfOn8/GYLwT
 g3GjwZG9cWQMePLrMqLNe6cjRAWdve+wCiGFptIhSfKsXQ8PhN3vCxFtQPXhxiV6Dfjc
 ATaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952221; x=1796557021;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aF+Pv47A/OetdNAJbT7KzFEfJ0Kw1hFbNrAGaO2kH3o=;
 b=M0MhVueQXUgAMiWC11BAUGeVVoJV+3WDqSPISs+ohtDBfh0hkkv/MOI5jczFHWkR9N
 /LqKcyNJmCVbiW7uHqf0BvAhMTeXt4IKURCyIKn8P71XxGME/IzpUtVb2UfKD72IxCv+
 xvBI/07Ozi9QlxdK31frIUr+5gVKtIBHrJEPUm6vXcBi7rg479uQ0cYS6Jsx0E1rV3dj
 hQVrU3BOjC2EAIcZpUcSMeJkja7NUM6uAjpcBaw8G1AlMM9Ggtn1VbTkEM4f+SJJtnfw
 hkV5xjpkdxyTdhO3sEDhyidOsxCDH4H0gBHgojqAKu2pZDRQgW6lvn+1+OI8seKHP7bM
 peRg==
X-Forwarded-Encrypted: i=1;
 AL+hErGdcMrqcHN4+WEzyUPc6SkxoXGKldcTHeVxORgAHzDBcIivfy0wf30CldOW0koeq5K3fUfmIK1fuvk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8h5+DQz5KHAORc3afU38DNT78rZ5HxtjYq0QTDQ8UZK3LEsJzZ
 ahDrd33MTbGsPdhZYKUrZa0ctyEtzj1oUzl++xxcWRV2lIbrPxdO7Lf4cDv745YLCKY=
X-Gm-Gg: AZFdTZdtSEPwahip72O0hcCzHJEQbDTsz9JBAADJtqNBbsxHwCHQYZAMc22vNzRSLVn
 /VD/rRjcncUFZP4RygOXgGbSHP0/kn3P4gGKP8x24ZAHcEVPA0gyWBe9hhHK/OAEIm1ws3xiwSh
 //6veodSgWUSObtZb5B2ajuagpOMraEUOAHXFsMtkq4Upw45ROn+EjjJHeP6BdxELrP6NEBiWGM
 gSN0YNcKfqH2uBjtRk8Wy8r9x99veIwbjpIVZpvlTL2IAqRXhzEK/Eu47KZyJvzBm0ccWVdoxY7
 fejfq31NVhNhbYuzY0Hz2qCHeG6TbvNURVzXnsIqrizmvCItFjmPSqD3+R4kcELlB1j95JzRCWX
 rV3D11mS7KrVrGJ6//Tz9CvjaK8Vd53RBOLv9pZhCXhrJxgRdCqMh3J+95VcwQngFXBV61+XzjH
 D87MReLeMvJB3gMhGlU2gqCeLb581veh2wftjwbAdMX95OAopsLYOklOq4Gg3uWTKC75XnECZFX
 cfQrK5npW54rpRssieZgDKaJNInRwYmrZSCXRacuW1vP53DuG0MwNXRaXSB9lYmG6QfiePL/Ze0
 tLK5DCEOW1MLTOfjday2skqchL6ej3BeP8yIFL5rXwN6LGldZOv4Eywtjgy1kV5IlA7jv/co2BK
 GilWcHUpZY2qAQowuwzxIrqvZTIFQryn5KSC37Ax097N0JWTtSQ==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id
 5b1f17b1804b1-4bbafae24acmr202647815e9.33.1795952221531; 
 Sun, 29 Nov 2026 03:37:01 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:37:01 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:35 +0100
Subject: [PATCH v4 02/14] dt-bindings: remoteproc: k3-dsp: Allow a second
 sub-mailbox
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-2-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow specifying a second sub-mailbox that could be used by the firmware
in addition to the first one, which is taken by remoteproc.

This is required by firmware that doesn't use rpmsg for their
communication with the Linux kernel.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- List the two sub-mailboxes as items with a description each,
  minItems 1 (Krzysztof Kozlowski).

v3:
- Initial version
---
 .../devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml      | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 278b88b7f906..61aa27a6bdb8 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -51,10 +51,14 @@ properties:
 
   mboxes:
     description: |
-      OMAP Mailbox specifier denoting the sub-mailbox, to be used for
-      communication with the remote processor. This property should match
-      with the sub-mailbox node used in the firmware image.
-    maxItems: 1
+      OMAP Mailbox specifiers denoting the sub-mailboxes to be used for
+      communication with the remote processor. These should match the
+      sub-mailbox nodes used in the firmware image.
+    minItems: 1
+    items:
+      - description: sub-mailbox used by the remoteproc core
+      - description: sub-mailbox used by firmware that communicates with the
+          host by other means than RPMsg
 
   memory-region:
     minItems: 2

-- 
2.54.0

