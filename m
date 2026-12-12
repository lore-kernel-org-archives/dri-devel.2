Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB847606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HW1gtdPM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E7DF10F85B;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E4ED810EAEA
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 22:50:08 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc36c77d2cso3804995e9.2
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 14:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797115807; x=1797720607; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
 b=HW1gtdPMVwuhBoteW3JGYfX2dtSQyEAd/zY2WC12tgK4TeMz0Vu+xWrK+V8fB4JiXt
 CdBNfzjnzVN4nnYTIGvKG6s88gEnRDxNi67hSHPpCoRu/TsSP3qJW+Fl8aoSuZQB+XC8
 c7+fxwQ8X9nXCcAVJ+uRUdBlmsEfQ0mRLYpSW+XpjFASzMKC59gbYVSwKhwiEVYN6ATo
 UH4JvQ8WiPSWjmO3iJrzWcyZewgIS8hOVYkZcq/GZ2c1aOjEqiJ8c0Kw5fksUU1sKyr/
 /WKbMVHxB34Fn7BDbtpldeyHwR9vIv5ZaKDgPoxX6eZxLb6tIYg5Uz/zKdjxp5vYeNvs
 5qVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797115807; x=1797720607;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
 b=KdgUUiVEL9CSrE81/6FXNnpdoT5suhaxAKOjh/xwzJTYuJr3EwBbTA7KX3aQECNQFf
 6ExOslZLC2FlBpRou5XZQrzmxlPtG6C2D01LT0D7PzMRu0oL9JnzP8JEx9Ww5P2cWTC7
 Ldy5rKB/vT7EgCNjWW0z7Jb/ebug10W5hL7txqCHnbbh5nkROUZ16XZzumXzp+l7ESQi
 cIv7/6mnVpYCP4+hvU4XfGNyn2P1UuPlrG41tbjLed67hQD1pdhXR1lBZW7e4srLPOsU
 ACilKTpm4/G8V2vi8/ERcW/uhkN4Oa0bmPqOjuQXPOW2L2GNTEXJmsI59EYBn9dJ7t5H
 ctpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE2bOTqHQt6Gh45bj39ysX8c7qSpiOMaFlMbgZXyvbviRpSwZtiFFPO6F8A5qT472jVtWEnXkBhEOU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/tLcjS1vTsshn8pGH+oU4jkpehdTkRgxXmEoUYEKcYjLd7mu5W
 f09B3I8s28IfKgi05lkLyhN0Ch1P/NWgBEeIpNs7AQ46A0th+5Vxk4WS
X-Gm-Gg: AZFdTZf49aLYqUy1eQUfMsKnPhF64aOMuVAObcUpcmhvA30gwUYvmKI/QTASYBoeLG9
 weU/HlO/PUq1seBMfTxa3A+29vSctwivhvhaDFq9cN0ymbcdXwFiLN09ftWUaGdvj+b+i36xOc+
 ONiQenqqALIdqXSETkFD2jZRGunJ6nurkaE6qnfLHFCtxqzax7RReHkTM5abBjAVm1SLDB33tCZ
 Y9LjhHpGgxiXcMSmzktWLq7jcTb5+8up+VXZStlK6eV27kYQa/ZhAS9g7eUdfrV8ED/5hJ87afN
 Yoi9URdfQDR/4zaxpJC38XvDNMYqjWlFny42KTYMDEcTq+Z8H0aciSeAJyTVmDZmhIhKkF9qdon
 L5unAd8xDhQRZQ8rqQacs25Iw6tX8l+2RJybFB/uoOKWve9v6YjikHDXhrtGP5p5Be3Hv7XT45A
 dhvyJQ1Ac8lEF8FR6UCfVnHqmzaDVZaUYel98KZhzMA1R4+A6zy7+lQVeRSUKg56bi83fKHo2Kz
 s2AzHrLFMES8xlgXDHRWFZJohPfHQuGasTFH+oIOP+H8nCqdQdzBQGjlT+T2kzyv01ebqqA+2R1
 uOG9aBrGF6y0Hd5DIa8v+n3ZRRdQuH1CtOY4dsdzhfK58OUdvo8ECHM=
X-Received: by 2002:a05:600c:1988:b0:4bb:f74e:eafc with SMTP id
 5b1f17b1804b1-4bc34d74314mr51475085e9.31.1797115807076; 
 Sat, 12 Dec 2026 14:50:07 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 14:50:06 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: javierm@redhat.com, devarsht@ti.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/solomon: Add SSD2677 e-paper driver
Date: Sat, 12 Dec 2026 22:48:12 +0000
Message-ID: <20261212224815.548589-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds a DRM driver for the Solomon SSD2677 e-paper controller,
with the Good Display GDEH0576T81 panel (920x680) of the Veidoo E7
e-book reader.

The panel is driven in black and white. Updates only send the damaged
area and use the fast differential waveform, and enabling the CRTC does
a full 4-grey update. The waveforms are stored in the controller.

Patch 1 is the same as patch 1 of the SSD16xx e-paper series from TI
(v3), which also adds the Good Display vendor prefix and is not merged
yet. Whichever lands first, the other can drop it.

Tested on the Veidoo E7 (RK3126). Its device tree will be sent
separately.

Pablo Mazzini (3):
  dt-bindings: vendor-prefixes: Add Dalian Good Display Co., Ltd.
  dt-bindings: display: Add Solomon SSD2677
  drm/solomon: Add SSD2677 e-paper driver

 .../bindings/display/solomon,ssd2677.yaml     |  73 +++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   7 +
 drivers/gpu/drm/solomon/Kconfig               |  14 +
 drivers/gpu/drm/solomon/Makefile              |   1 +
 drivers/gpu/drm/solomon/ssd2677.c             | 593 ++++++++++++++++++
 6 files changed, 690 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
 create mode 100644 drivers/gpu/drm/solomon/ssd2677.c


base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
-- 
2.53.1

