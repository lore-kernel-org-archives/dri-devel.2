Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1039A606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UenjoQnq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 782B811340A;
	Fri, 11 Dec 2026 13:57:12 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B8F7810E97A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c55ceef2408so146364066b.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796997424; x=1797602224;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
 b=UenjoQnqqrWHI4tsFxlADsmYTcWj80mW1P6JxlT1IIHbjzoUdXT0GYoXC7/Vi3BEIY
 CIVDTXUUgHuOHdze/mYz/KpVS7quGOt8GdhR0XUvZo2eK5wu04fFrMiKBo0qqfCDQeiP
 Wq4JboJC1guEhzbHJMskjDj8h6Bq39hSsVJfQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796997424; x=1797602224;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LW9lifzYPsn2LEU/FyElbfcNWK/PdDMs0W9qBvFmM8Q=;
 b=XFSI6bn/uWvUB1ZDi6gSgJdE9gDvI2bEPFnNJ48wA8zqdEuu7u7+F1+4M0XTHilBKb
 AN9PLbSIvgHf4VjQIWkJGZtq3fobAIQsQv/r+Xciz92A0PWqrOs3z8kqA7rG3nxVfue9
 E2oeC3RukDoS/AonEw4lwZ/4WaSK/bEOb574fhmAe6kiAf81JelrcJvAiTLwrJJuqUcF
 8USDKodO372RSJ+1YIjQ7C96XxDewy4ZHDMiPKVJTuJZBvJUaYQdA47Sfj4uupU5HHo/
 0CNwO0ct0TGmqBNIHXzphrBDdxFxstrxHbuJjfDVE/7zdJ6stJUt8ArdYiy6gmFSCWD5
 F+Vg==
X-Forwarded-Encrypted: i=1;
 AL+hErGpAUgl4dTlWWTwdRht1HyepfTfWMuxYfBKD1syDiODvfZPQURQvuik3VNWGY5jg25itpdRngHkbBA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGhtwa1REaBRvebg8xOCtJK4VH+8TDbVfNlJU09+jwdLH6PnTeB
 NQg095kuU+Tbi9HxDL+WsqttSvuT78noS6IGEuccRwvbVvTa6MgBRsdX0cCswY6RsV8=
X-Gm-Gg: AZFdTZcCrazOExZOAAjFvph1jAXLReVOCkBSTps0HKHHScthrRzi4m2DMyxt4+N/Gv8
 9lS2mEZ5A48Mn94JqDGAHbLrtpfP/MRKyHUJRT2jYL6q3s2FAWevku1EtXafHQdXM6ZdI7cSzAF
 HI01LINoo+lQVwNu1wh7xi5vD/ktraT4C66gYsxs+grp/6nOBSPbYCMC+bZvo4AIUh8dk4DMWB9
 3UawIHdU0qQrD28QpN0KcSXvOZuGfXbW3ctiqE5S9lbNArFsSrbW3LJ83nDyvW87pYBh77iQG8n
 ZSFVrLzguas7Wundcrdv0uUp5dJ10ppx+I4uIMh3LDdt5PZZKRjJnxavipUWjFaSH2lS8ErBtq4
 qZKBIO/sLzTYxdkHH0IFZBwkp225peYPWMqaAJOxerzi7zO7eAgnsG8c4TUVNp00cZPynBtWoa/
 TyZ41d1XQc9jI2pZLlKXBnwCmhFonbmBOP4P63WlnkMJBddoGWvxGJds/ZFwfIG8CqdUA741YjO
 MvkSTEvgeoztP56fWfO5rPJ7a3pLNVh8ZqA+X37zGjdr4FGlgqc6PHGwztbz5ews7vrC+5kb+ol
 2XLlyITncMcJI/H8LSMbs5v38P0a48H8GpIyRyeyIIWHX72lreUBOvwT9Ula1gR/c/HkaRS5PdI
 XwfAMyrvvntH4CapKDhVn73WADhQc+M4yNcnvZE7V/odhpJulLF+N8Yj9YiErfStvPAD25VgRUl
 HskX5qJ+7vcThl2xzeChfWGMZya+cpwwKX3YxJGqqhuj3JjC4=
X-Received: by 2002:a17:907:3d44:b0:c55:9359:ee5a with SMTP id
 a640c23a62f3a-c55d0cc1ec5mr201824666b.4.1796997424055; 
 Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342348818sm5867247f8f.33.2026.12.11.05.57.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:57:03 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Bartosz Golaszewski <brgl@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Linus Walleij <linusw@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Rob Herring <robh@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: synaptics-r63353: Fix the reset polarity
Date: Fri, 11 Dec 2026 14:56:52 +0100
Message-ID: <20261211135659.1610084-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reset line of the Synaptics R63353 panel is active low, as in the
example of the binding, but the driver drives it with inverted values
and the only board using it declares the line as active high.

Fix both. The driver patch adds a polarity quirk, so that it keeps
working with the existing device trees. The DT patch must be applied
after it.

The issue was pointed out by Maxime Ripard while reviewing the hw
state readout RFC [1].

Tested on the BSH SMM S2 PRO board, with the old and the new device
tree.

[1] https://lore.kernel.org/dri-devel/axly1SB9AOMERduQ@houat/

Changes in v2:
- Add the polarity quirk for the existing device trees
- Drop the Fixes tag. The patch must not be applied without the
  driver fix
- Add the polarity quirk for the existing device trees

Dario Binacchi (2):
  drm/panel: synaptics-r63353: Fix the reset GPIO polarity
  arm64: dts: imx8mn-bsh-smm-s2/pro: Fix the panel reset polarity

 .../boot/dts/freescale/imx8mn-bsh-smm-s2-display.dtsi     | 2 +-
 drivers/gpio/gpiolib-of.c                                 | 8 ++++++++
 drivers/gpu/drm/panel/panel-synaptics-r63353.c            | 8 ++++----
 3 files changed, 13 insertions(+), 5 deletions(-)

---
base-commit: b95aec41b479cc5e22b450e4fd516e6cb64ee9aa
branch: r63353-reset-polarity

-- 
2.43.0

