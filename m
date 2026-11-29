Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972B0606A68B
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 11:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mKy/uDfe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0096210E4FB;
	Sun, 29 Nov 2026 11:37:12 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B0B9610E672
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 11:37:00 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48e47347279so5762261f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 03:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952219;
 x=1796557019; darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
 b=mKy/uDfeBSL5ng8y6NDSPhuNKBLYAJC/0PNtv7d6n6ziAfZeWUYxb60InpTEzORBbn
 gcC1pvYbHxKOSUZR8ZRSZVNc1HxcDKIJvdWSEQZF/Jg+SqBc5rTr9SGsujwuBaywrywN
 L+4WSIAbj+Od2jdKHQ6Mq5ROQvuv6x3I4eUdhF5lFCCbpgUKL4CGBzUKNAWtdWfUiXOm
 jBP4rfVHsGhQ3AMO8NNGmsDYlqcXS9q3VI3vlDN2+LEnBBmOQpEdoJ4c1hHMSn8XHrLe
 KEaegBRlqkKFYQ4w97TdY+KO4lAhk16jIv1meo1Y4N/E1rcqN7u4U+IakCWE2AtgfnkU
 vemg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795952219; x=1796557019;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IPxhcaAoHLOv2Tw0ZjYVkprTnSL5JjqTI8pXQQM267o=;
 b=K0zwnBt1URrTmOO3t6ZHxGD1YwmJx+CUfuL995lbBTf3guU5ir637koyQ35T1SX12t
 KD63kTQ4q33WgfbjSpdVup3F90RoDLEJTFOBFNJ4oX46pZ7XgMYGzDtpz3aCpbkcgVKp
 /k1IFGiaHkwSkXjtZhh36PU37D/InQw7DeFTkUKJF3qFwKudOsGT1ziNL5dnBIRQkVZr
 ClPunaW2+mgmqvPGlw3JFGGOria+m+S9el2UBFDd3sgCaP+tf+8LMT5ZI54e34GB7bMW
 jfdO2TYOt+Bv4fFDC9sW9bkU11MJ7OyandfzXMNUzzqvEiDf5W4nPqq1qCfGrNomULV+
 IdnA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTDGZn1X/J1czfx5nYhHZ93l7D7H6CvB9mbjv7Cc+9o6Gk4xDMuZTt82nPL7qH+anT+l4xxJw0Vlw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/+8eMdAuIgS7UAJCxWlYzXeKAetXyc26x2JEyTqrHzgRSra1OD
 okK4lk9byKgNtttmAGTWhAF3UiQJak3mYxwvmW/SKPeYGQqVgbJ1p7Fj+l3cyt3LsSg=
X-Gm-Gg: AZFdTZc4/Bgat9UESDNXlNaAwRxopZokUAxxh9GMNyHxVg6A+syIuv+/zQxvOXA9ciI
 dgIvclHsZkmY+ayxqU72Ab+s+/kouLXvhiDqAtATT1wsHnGZaFPmfDCOD/lH7QxRhgoX++GQdtv
 TcrDxY6dv5dfrEGHkG6Fp4Hu3Hs6gtV3ytMelw1zTmKOpUSJIEyPRBx3H0Wf7+/8vXk43vKjiLs
 JebGv3tVnzJR5uISWMQ6x8jjjHnBQlPRuy5PDsTaxw2zpZHPSNgAVDtnbq2SDDgGfkkEezKU4MB
 AikdvRcqK2eQSQ4In3Rj0A/4dfAQRB7Iv+3+6cB9RFMAt2sw99LBwMYp3b/06X5NO5NqoWS2JW4
 Cq62PBtBo8ps2ICeqdpO7lLqpZCBKIrNcD0hsQ3lLQXDqh4cfitjIwIeqzXEQQJqFvYc54U65I+
 hnky5vOUZFin8bRxouB71miKYLfzc0XsFfaTnfhtBINIHm6xHL/pjGAOljOKxGssZpM5BJeR3Ge
 cX0Q7Wgjuc8QBXxDUHQEqJSIjPWAy+UGVF0CkiYB7R2UhR5rzgnJYYeqs6i0SJAcp5nsnbNfAv0
 XL8AJsREIn8lv0j7LqsBhb1xs7zuE5t+5mKg8eitJb7JsuLUx8Ij/jfAYW6Ts+iVuXI2+poHYgB
 3j3gUaSKGs9dgadAD6F6vFswoutcU9fKc3/KfoY/2yQKrjokfhQ==
X-Received: by 2002:a05:600c:848d:b0:4bb:52d8:73ef with SMTP id
 5b1f17b1804b1-4bb88940f1bmr599635895e9.34.1795952219141; 
 Sun, 29 Nov 2026 03:36:59 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz.
 [46.135.55.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.36.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 03:36:58 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:34 +0100
Subject: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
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

Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
have an additional region called in the documentation "AUX L2 SRAM".
This is just some more SRAM that is accessed separately.

Also add the memory region for the control registers of the DRU (Data
Routing Unit), which allow starting DMA transactions and polling for
their completion.

The two entries are optional, so existing device trees still validate,
and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
generation that has them.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v3:
- Initial version
---
 Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
index 8b1ed384ef22..278b88b7f906 100644
--- a/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/ti,k3-dsp-rproc.yaml
@@ -122,11 +122,17 @@ allOf:
     then:
       properties:
         reg:
+          minItems: 1
           items:
             - description: Address and Size of the L2 SRAM internal memory region
+            - description: Address and Size of the auxiliary L2 SRAM aperture
+            - description: Address and Size of the DRU real-time register page
         reg-names:
+          minItems: 1
           items:
             - const: l2sram
+            - const: l2aux
+            - const: dru
 
   - $ref: /schemas/arm/keystone/ti,k3-sci-common.yaml#
 

-- 
2.54.0

