Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB38606A334
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TtiGK1Ig
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 34CEF10EBDD;
	Mon, 14 Dec 2026 14:34:17 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4B9B10EBDD
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 14:34:07 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3aff2ab0808so28052991fa.0
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 06:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797258846; x=1797863646; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
 b=TtiGK1IgpCCIaqRiZ2bpIIHCTn3Mq0MgouSmGGsDjA7lE04pQVpLcwtHci8MwvN7J+
 TKIwcRndlZFd5jjpmsqYvG4Z1UBkjrhaayQhJKEv/z5RdfkcW/C2csOv8Hw1OJCJsbpV
 vi0zr0zOTceiMvREGhaGglNhW/Gum7Y5mCXjD6ycI5oVnpU0oLT7Q7OSNSWbLPgNsrDg
 +j7UZQsGraCX3p/+TZ4Ae9oK188gRva7GiT9QPfXS/bHnpULcv5f9PIjimk8AM2mk4ld
 DC787m8Icop7DtGw7fH4O+C7EHcX1qYdc4X9s4EVr468S1kdpFHq8Rx4bjV4daH7XXWm
 uWrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797258846; x=1797863646;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RJQ5dXUR9QQ0gbirq3S1OsXybNgiXG+RKVLDT1L29IA=;
 b=zVTXIWno0pHiribBWYvAFSc4eTkkWNkmiO7RxjTO9tzSxxKZei2r+zKE2enSCKc/cc
 O2PFiyfdIv0wfXIL+4VWt/LbVQ62rP/Ry5yWx5ZPCZ/Y/5T1yHw/4buX+7oo7fJ+eGng
 xjGNd/BwP57ohMrUwOf5Ux689q1LkKHDheo98UvW66fDFuydS81E+hAPUdjCx20WIsgi
 2J0Ldzcrj8Xl8378mD1olLxi3EmDW0W0i5Y7tpZ2dwaqD053UKJpj/CzCATJPGqfaYUd
 SE8EJ6mvlAxmGKD6MryOAQ64SVSHVyi/CztIX+NyiVLyr39jzzHGvRZUrdLM2WJJzHmr
 C9hQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHfWRwByh0p+8tv/l9GMRAUs2wqcabIIv8JJbbzzsjUUBbVdoeDggW4wHziq+m4tt3inpqyTqSEuDQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF8oAnCCGyHIJqdrmBNqzhm5JGveBOpMyBza8HB+AQ9NRAr8pC3
 M3dijd2y7UB4lc+TlW43doiDZ4wdmGZK8HxGWOc9xDCDjCtp721KkfNq
X-Gm-Gg: AZFdTZe93w9RIK4ZSMNAqTTNlBe+CjybOpkyP4LYxD4f0iNTmIIkHKiPSuY46Gwd0Gx
 GZDzB1llfHYQ9tNRzFPCYM5nTWGuCh7vAsSANOpKiy5bO1x3gU0Fdccg+zWV6P4jbsfi/uNSl8d
 KHY9SkiIFcp693d5V39V00P0Q2IQi+PWLKzfepwIK5C9CJyaPl+aGhz6Hg86Rlb8u2KXUIsVe3+
 b5YKeknOUwPzx/I+83C7AjHnxK7O7mBfV5/GlGsuR7uoDoqZk0H4hOGsWDtVvXXuiU9RTcfsIyw
 4wxQm5QvgVaQ6xTKjPzOg0jvf1kcDFae/Beq/piiOxOfJ7Lb/B2BtABtMvmw429B+MMU7vtov7e
 Stqv+kFHr5r/4EFINPb2EzVk1rju0T9sIbbF9cAlCTI0aICC3A1WphFuim+JZ47Y6wqZtSQElGW
 cyTs3VKqC8wqM/Nbe6dJeymRXI+eXiILbFy0squQEj3onGjx5pGzJv8jco8rJNVSvLfIOxeItpn
 7mrO/3tD6PNlWkoCkPJ/septhBntmFDIpzwKsat89Hw4FUUQmJbw6siz1YHyBLx4O18IW/7hGiR
 midzRAylVyEjDDzL3DZcHyOKSlCKGcqeReBuuNafKBWxqkfhAj5E0AJaRpd/QMbDl+L8Y5YY27j
 7tMrzk7NVpVMFu/5eMqeiMuAc2067JslrUImrMaVECIdz0+E4YXMlzJYQRzPg2hHAlq5Z4aQobu
 hMqr0LwvTyqSWOY6kYRj01OJ0aSR/ufGd8L8myfdd+qYuLKl+vs149
X-Received: by 2002:a05:6512:250c:b0:5c3:a4ef:df16 with SMTP id
 2adb3069b0e04-5c51609565cmr1713707e87.11.1797258845775; 
 Mon, 14 Dec 2026 06:34:05 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 06:34:05 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Sumit Semwal <sumits@kernel.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: display: novatek,
 nt36672a: Add Tianma TL062FVMC32-01
Date: Mon, 14 Dec 2026 16:33:50 +0200
Message-ID: <20261214143351.94173-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214143351.94173-1-gabin278@gmail.com>
References: <20261214143351.94173-1-gabin278@gmail.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Tianma TL062FVMC32-01 panel, used in the Lenovo S5 Pro
(lenovo-sprout).

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../devicetree/bindings/display/panel/novatek,nt36672a.yaml      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
index a2222eb6add0..05fc1e350206 100644
--- a/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
+++ b/Documentation/devicetree/bindings/display/panel/novatek,nt36672a.yaml
@@ -23,6 +23,7 @@ properties:
           - shenchao,fhdplus-video
           - tianma,fhd-video
           - tianma,tl060fvxs16-00
+          - tianma,tl062fvmc32-01
           - tianma,tl063fvmc43-02
           - tianma,tl063fvmca01-00
           - txdkj,txdi600yanpa-43v3
-- 
2.53.0

