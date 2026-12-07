Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735CA606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jrYwaxB9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82B6210FBC5;
	Tue,  8 Dec 2026 15:43:40 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 062C910E22E
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:28:14 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-491f34b4e0fso1295514f8f.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796635692; x=1797240492;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uAmrHgmSJN2oFT40wnsKdaLAGsi5kZJC/SS02nZLl+4=;
 b=jrYwaxB9aeSUG9GYE68uE4B2APCGxd799ghmw3dIBanppFSdbVMDWmdcN/xaV5Xk35
 N43C2RmgX8bL6LLuTML+tXUGiLanRfAJFPFbaO8HRzH79rOO2ULGomfo7dwyqe2+3GBG
 uISQVi0YLvN8BuFGGIPKNHl7pWnPUPPj347PkTAu7GaNx/WD5bpzp4REPZ0aoOQJk087
 L/49mCSTteZ8nz1F6afkccJ8Lc+s9zhIkiwNLtppMw6olfWFmTLFDkYKCS+Y/gEN8wXr
 zIKNn4ygI2pwIVgb5FDaBE+1Ok6RZ93GWqPjOIo2eVBKQzS1pexmqMrxaEksFflVhCUW
 6QvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796635692; x=1797240492;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uAmrHgmSJN2oFT40wnsKdaLAGsi5kZJC/SS02nZLl+4=;
 b=vfn1ysbFMo+JHy2ucXwoOWvtWiVb63CG3wSAoC2vMTTs7IpbZ3jn3JU+S0Poz2HKoD
 nizBCpIrkvbq+06GV8/+2RWGWYdwRiPTnVuwincrDaPsC00KeiFx3/6klxWlqxGY2BYo
 E3M+Vq0TpKswkjviILmMatmNjLEBPkM49yooHCYR29/UzAfkgAeaVKG8rIUIo7JSF9kk
 9H4JkLrdZL9RFux0KkeHYfQCzD/DWDB4GACyQfkI00RjSZ+SxC6yqrq1fgU7RSpLPVgF
 q3H8ch2y+zVHZkDsGjY2Jyp4YaLue46q/j9nnmj8c+6C9kQd9W1DhA4dF596TwSZIgaH
 KuPA==
X-Gm-Message-State: AB4q+uEtLvZ8QOI9YsPPmOCINRvKBU1GktPauBoUX9eGTqiY3+JRY9nQ
 JOk7B91sr/XvelKfaM7JpwzuSzzQIV4b/Ye48eXqCL1pzkICOP4L2nGsk2NwysdNH/k=
X-Gm-Gg: AZFdTZdOoqTyV3bklg2Uz0l1TBaH/IjwUg/UPB2NitQHcFwQjQ52NMw1+dQJqT4aVG2
 vySxj8r2JmdJ5wGEEr66wrSchzO0ha//514DIZd5Xo+A78bi/yEhsz1hSUElqSYsfO+sq0+C+yf
 JvanwbAMkzYFWZ/uaE/FnGGvcHDuXMMaap77w8j8nEOirucJYgneDGU7ep9F18HZypIlIHqDkeK
 NSU5eI/8+Yuzp7IOKxmCGHCcg3ab9SNCHx1PW5XVeOqBGKSwHj6tyKV8Z/T13Qq73UJ+vxU7NwU
 nun77KFq54Pj/Ag+eMuc59vBNOoVq950iIg8hmfZFTGfPp1EfmV16AxAm0dBXzef87a3DOssEnf
 mdWKrO4LmOdKZGD6jN62yjJb/2OSax0h2J8GXWXsEWuzDLZULfRlWzqSdHaCVdpVcHSrmPDOP39
 qrxsuAbnHcQ6i7b0eI2Gwzk/yz3nP6PGNizrKBbbRMFoyzD1+1RIj91qjK5y/S6JVPT0gH0j1MG
 IS7a00thuQkKlY8eC2jntN/cnu2pGoV/fQ50dDmlHvYQqHtoleE5eIZy5ju8eDOV4GN7/dc62ng
 gtlHV2qeLjrVVwLrQ7sEPEVht36RYWh5MUA6fErDnXfQvVoq1mSkX+XH3Kv1ik0NDUDezydhO2D
 bnK325rgZGQ==
X-Received: by 2002:a05:6000:1a8f:b0:4a6:4f35:336b with SMTP id
 ffacd0b85a97d-4d1e291c267mr22551420f8f.5.1796635692553; 
 Mon, 07 Dec 2026 01:28:12 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net.
 [83.150.40.162]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e27sm21632310f8f.21.2026.12.07.01.28.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:28:12 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 0/2] drm/panel: simple: Add Youritech ET050WV05 5" LVDS
 panel
Date: Mon,  7 Dec 2026 10:27:54 +0100
Message-ID: <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <Message-ID-deines-v1-0/2-Cover-Letters>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds Device Tree binding and panel-simple driver support for
the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel, along with
the Shenzhen Youritech vendor prefix.

The panel has been tested on bytesatwork hardware.

Changes in v2:
- Fix accidental detachment of .connector_type from mchp_ac69t88a in
  panel-simple.c and place the new panel descriptor in alphabetical order.

Frank Obergfell (1):
  dt-bindings: display: panel: Add youritech ET050WV05 5" LVDS Panel

Stephan Dünner (1):
  drm/panel: simple: Add Youritech ET050WV05 panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 31 +++++++++++++++++++
 3 files changed, 35 insertions(+)

-- 
2.47.3

