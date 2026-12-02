Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1939D606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjaIoV5l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D0A2112514;
	Wed,  2 Dec 2026 21:12:49 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C631A1124EF
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:12:38 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so1952140f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796245957; x=1796850757; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
 b=XjaIoV5lnExVepRVemuD3zpvi6GA8jv/zZGyhRxs4q9X75uO2VciMnbYx1WMKq3QDS
 44OiFwfIG7pj+ihPXFoTlMQ2YBfz+PhURZUy2uVV1OS28lvXzLUfSt0Bz7JiAuZjKu2U
 ZchggNljeb0Y9ZHmDYvOLNIkIAMz9LdqcBbOvBgUj1/FOBbBLvxnQz+/BXxMinExfSbQ
 J/C5ykc3EWtofwzT72kjClUeoeggb0ev/j4eJGzccxqqNdsy7QNIExPINpEBH2WRrR92
 Ft94LKt09WsndgHo1oHBSt8aRQdtm9uqHefcR1HBKACJ9rzQv7wA+CTboCYm/yGi1Tex
 ocdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245957; x=1796850757;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nnSUc6VmTwBwezS5MsBPlxP6J9hg0MKC/P5xQPsIc/o=;
 b=zSBu0cUhkCqlxKNX2L3bQveqyoXmhYC0X62i8dpn+yd2fYlE7S0C20wY5FtrEqfKY7
 xZFP0VrrroMgFmZXAc9Tw0RaOUKp+QnCwRcJSCYwxn0KLG8Dh0S54br9ASRZmhqRuWVm
 OgA+/h5udcMMsWeoAGIBeBbCpg3E8cMHvvgYoUS/Q29iLqWkTqPnaAgoQFtuUWNGEq0b
 KOj6oh99yKKv0VuAcRtICbk6s7F3VKlmS5w/fPZTlAnnRKeQ/rUZ09tGKnBAhs4TIr3x
 hdZLrsmTTonwcm6wWFNKwub96SV+X1CQDOdTruonvjPDIEuAKQADvi1tPQ9U2nJSRkLf
 i4ng==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ9IFafFIfQa3psETfbIyb53GDQYILVgAUg/+yNIBNyLZ4OZF3H3zgFYQMzpwlgCx+E5ChaC/e7cM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+gE9Mxb2Pa19MrHzDNeF/O3xXAURaJuuYtVlsyRlP4eqv9xdRn
 DQcmHM8gguTtj3y/KtAvsAqJl5zYAUAdwKy6qAj6OgsgFqaeaGpTpVCL
X-Gm-Gg: AZFdTZcEzhfR19cNLzLc/WYofee1hCsxKIMGMc/RNPWkPPHXgDnOf6ITFoyD39poX+3
 v2gi8Ui+sby/vOYJLNjRc2Wb9ojXIopLSursI9IWR5XLaSuLOfznTh5Ime+QCYkiMm4KwFOGRTb
 b3zetCuOuTFNfQBptVY7Tc4ZSW269smWwDW4jUW3/Z6yfYrUCoOlPieYMXqj+p58MtaamhGB3rt
 l6zOzngmKn+hCBCUKeWfS4Uu2nBqkYppNlJLVWPtC2w7T3EVqifWoT/xDngwgHtaQhDPliv1ISQ
 GsPyJ95v4U6TTBQbqlKSIjgOWbTEGm3+LhlYFogmgJ3BFCNY2Fki+mjM8LrWdkJEDi9EZxOEIvE
 EXAPn+dm1dWOGqxaK4czjDsPnOBFeCCG1SpK9QZl7/h57KMLgGjWdDmYiEt6TvvDQX++dQMZEct
 VGzT3VGJwifmcW+EaRiCLfrHji6GS6xGiareFJui67s/+OVS/FaToykwehvyVyilPWbYVQstSOi
 2TGf9MxHOefYRKd3hOD0C5y1/WAxQt+cmWu0PkMzJgjEtYV7XzazWaLKa/jAuh8XCfUSwjI7OJa
 MOuVLFccMxMbEiPCeDyMbw65kVizFDAV/NInRYzZURuZf1MrpLinrZQh5oprshZp42ZjcTSs6gl
 Hw2dBn9B0KNo9PXGUqVERg+ENzFIek0Y6wdjRYX2vJtWEhyr1BnxENwSyCmXEgh0Ap7r0Uq14lL
 xw6f4IBgLjMZKu
X-Received: by 2002:a05:600c:1d8c:b0:4bb:5345:606b with SMTP id
 5b1f17b1804b1-4bb8882358dmr816202805e9.31.1796245957139; 
 Wed, 02 Dec 2026 13:12:37 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:12:36 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Pierre-Hugues Husson <phh@phh.me>,
 Icenowy Zheng <zhengxingda@iscas.ac.cn>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 sashiko-reviews@lists.linux.dev
Subject: [PATCH 2/3] dt-bindings: display: panel: ilitek,
 ili9881c: Add GPD XD panel
Date: Wed,  2 Dec 2026 22:12:32 +0100
Message-ID: <20261202211233.3024959-3-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202211233.3024959-1-romain.tisserand@gmail.com>
References: <20261202211233.3024959-1-romain.tisserand@gmail.com>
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPD XD handheld has a 5.0" 720x1280 MIPI DSI panel driven by an
ILI9881C. The panel module part number is not known; name it after the
device, as other handheld panels are.

Signed-off-by: Romain TISSERAND <romain.tisserand@gmail.com>
---
 .../devicetree/bindings/display/panel/ilitek,ili9881c.yaml       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
index 616cf988efa1..2f4f462433d8 100644
--- a/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
+++ b/Documentation/devicetree/bindings/display/panel/ilitek,ili9881c.yaml
@@ -21,6 +21,7 @@ properties:
           - bestar,bsd1218-a101kl68
           - dcltek,dt300249
           - feixin,k101-im2byl02
+          - gpd,xd-panel
           - mingjun,mj070bi30ia2
           - raspberrypi,dsi-5inch
           - raspberrypi,dsi-7inch
-- 
2.43.0

