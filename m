Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64384606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H/u/j7uq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7DB0112520;
	Wed,  2 Dec 2026 21:12:43 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FFF51124F0
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 21:12:37 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso6308301f8f.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 13:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796245955; x=1796850755; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
 b=H/u/j7uqNf9qh8KcGrakEKe4Lfs+R98KHtmCFREH8LFECtD4xjKA/h5SK9evl7pB8Q
 pU6o/NIp+3VJ53A+hDqfpUdG1jIkSMV36MuCOp4UnGYPFtkt5ALO9WtKArp1cA3VmLPL
 UrxYzfbSCFp+juG5GkUNSkyjWtPSlExoFpCqw7QgjDTI9NYDu9MY7X0bGU4tuCGnLadB
 VzlvhvSEsZmX7cOT02lZZm2kzcEGdweSSzWUOeuLbCAsIPRk9Um308lKtEs8t67HWxCW
 df4t0/AvuVeNcRymun51218GWpc+2ycZkRN6PsnTvRouOGRG/etEC1od8n41zmXH+5AU
 u1cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796245955; x=1796850755;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+Xkk/Z06SQfDk2kbPhj/FxVgq9+r3h9DwCadZe6/zRs=;
 b=wE8W7Cec4Ungmzk0gxDRtMU5+/NsHjR7aZr4RMTkBy7GejFHjIIJ1PN+6U9Z7DdJAD
 rHSn2wP7uKmBRwklnihAkCZc0AriRB8JYDNvVqMtpnNGtmhoQGsFZv1vyF4thXwtaRW0
 h9hwHgi39eNxkwp5WzBwWBBM26pZE+g7YeEg3Ty18WmHys4TbhDi7814VpdT/fnT0hFL
 oA0IXxT74eVy3IqVzji74cGy9PSktmXjPxw6rCw+HaquENuJNh1E46OrXyRJSOr+9GID
 xe1Ga65jGxE4Nrue1k4vEZ7UUWgzIT+J/sV3tphbDDRqrUxF6rl6ykKDErNmcvHpoJjB
 BNmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGpXaTiQVKbOpFAtEG18+VOkHzhYXVkd0bn84UFd/tZ3rT7x1EkbX2ChCc9XG2Gz76EQUYbC3SKhDg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8AVAnIoE7d5dMMvwfvf03gAJkPq27TiFHOZQY6cqghqAMnSk6D
 XdBVXscuMIhVeSCUFZr2cOnAHGL+GFiHylWq5I/rWtfwGYNsvH+tRurc
X-Gm-Gg: AZFdTZdXeDI/ch2GQEL8qJMGZsOGMDXXyEzVlUsmIJM6Ktu+P2K0YT7NZo1hC5N/iBv
 GSNSkIddYeZcdtQnIKOweP55MUogvn8mGCnJ4gli4NbfIOghKShOsxqwrAuvS1UfsFhBA3bY0KS
 bWbiB9Z3NDaw9f7QAHNiNIy7s37WaSst4L2so5cO8kl8CMVp7be8YNIzjG7dlPW3NbP4Oo2GY9B
 5+8Cw6ovUPyZF+NN1DNUvHBPtktLZr2FQE4Fb8b3m8le4ONndqWVTq1Rf5l+n2WUReM1hO8ump/
 OMDeR5/mKZlNJ0AM897/1TRS55DIrONq+4UNnNbrk9dtqC/IrUYkz2q7vqtJZJlTDS69ONVqzkh
 HFHpeaJl+ffcHm/IX4KPNqqhs0eJ//a1iMX/9bMc5L9kw+ir3/mlrhy2Ws88oCTGg/CK7ny6yuC
 YYYeXBhzVIVI79Hj7lByfSSKbgzWK+wIu/l9amQmY6A8a1EJShS+kTY7eWeIZ5qM5LwmgYg48do
 +LVgFOpttMlMWhXBUqkiJ6taHHhDQUIoaOSZ9vUtwTi/XnEp+PARUhyvdWxYcWFo5h71M2UayNb
 l0CPaQhZLcmjSNUIRSit8ELZPdujroS/rACGIYXzcJCOYEbAAmZVdqqaWTWEX5Ct4Wq/JD/4UcJ
 bdof5KRRQnJI98FpBeFZetyXS3bhICEkjoQ6mGXsZneI0HkmoDWvBP1pbBs8XPkKb3fC8ZxC2jr
 R/PG0VI3W51coP
X-Received: by 2002:a05:600c:638f:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bb8881a2bbmr766483795e9.17.1796245955200; 
 Wed, 02 Dec 2026 13:12:35 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.tail433d9c.ts.net
 (lfbn-ncy-1-251-132.w83-194.abo.wanadoo.fr. [83.194.94.132])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00704ebsm15576725e9.13.2026.12.02.13.12.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:12:34 -0800 (PST)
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
Subject: [PATCH 0/3] drm/panel: ilitek-ili9881c: Add the GPD XD panel
Date: Wed,  2 Dec 2026 22:12:30 +0100
Message-ID: <20261202211233.3024959-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPD XD is an RK3288 handheld from 2015 with a 5.0" 720x1280 MIPI
DSI panel driven by an ILI9881C. This series adds the gpd vendor
prefix, the panel compatible to the ilitek,ili9881c binding, and the
panel entry to the driver.

The initialization sequence and the timings are the ones of the stock
Android firmware's device tree. Pierre-Hugues Husson first used this
sequence in his RK3288 tree; he is co-author of patch 3.

The board device tree is not upstream yet; it will follow in its own
series. On RK3288 the panel needs "drm/bridge: dw-mipi-dsi: let the
glue compute the hcomponent lbcc" (v2, under review):
https://lore.kernel.org/all/20261101143031.880389-1-romain.tisserand@gmail.com/
Without it the DSI line timing is too short in non-burst mode and the
picture breaks up. That is not a build dependency.

Testing: dt_binding_check for both bindings; W=1 builds for arm
(multi_v7, =y and =m) and arm64 (defconfig, =m), no warnings. Tested
live on the GPD XD on 6.18.60 with the same entry backported and the
lbcc v2 patch above: the panel initializes, runs at the 448 Mbps lane
rate the Rockchip glue picks, shows a clean and stable picture in the
UI, and comes back after suspend to RAM. Burst mode was tried again on
the same kernel and gives a striped picture, so the entry stays
non-burst.

Tool disclosure: this series was prepared with Claude Opus 5.5
(Anthropic) as a coding assistant, in an interactive session where I
asked it to prepare the panel for upstream. It regenerated the
initialization table from the stock device tree with a script and
checked it against the table running on the device, and drafted the
patches and the messages. I reviewed and understand them, and tested
them on the GPD XD as described above.

Romain TISSERAND (3):
  dt-bindings: vendor-prefixes: Add Shenzhen GPD Technology
  dt-bindings: display: panel: ilitek,ili9881c: Add GPD XD panel
  drm/panel: ilitek-ili9881c: Add GPD XD panel

 .../display/panel/ilitek,ili9881c.yaml        |   1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/gpu/drm/panel/panel-ilitek-ili9881c.c | 216 ++++++++++++++++++
 3 files changed, 219 insertions(+)


base-commit: d7248c50b2b09f2680071b0b6d02ce9c2a569f5f
-- 
2.43.0

