Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CAA606A329
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=ZZDEJhI4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87BCE1131A4;
	Fri, 11 Dec 2026 08:00:32 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A2C7112C49
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:15:02 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso18089575e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796919301; x=1797524101; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
 b=ZZDEJhI4i/6lmJ3v65NQ2K3sUwn0uQxn8eLUNyQEHlnx1XEutxEKfK1K4ACTtiOrz8
 qYQGFGclJqwwuiwRXIVNgjsQSz+h/0ditnFpxFWD/r0M9j0V8JOy3IV+JZj6SxLLwx4O
 I4LfP9t/7lTaEsoq/04st/vbUt/Oqa0I2LPnM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919301; x=1797524101;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
 b=GTNa5ioa5YOSr8a7eUfB5B9rxxKGjR9M8ZVpzYnyr5v8Q0njuviP3jPsp6g/jJyTpe
 fRfzwW7MZ6GXvFghRRvo0+Qh2tk2tXmI+rszHWA0XQRGK0zoFtEsSbtTPDp59kx6QyQT
 4DtVJpUPhmh0K2GI6zcATagPeh7hGbOfgERrmHNh3oDDbP+gvKHpK+3ns09ZGxkX9wY5
 q82W9ehLR6WlPMVIRUMIoaR2RQOjN2EdFgww1UBS/ms4uiM3tpAEJd7bb88YKRLTNgkW
 4RM1VRrYIFMF/OpnGrlUWYPAISahc85aMhXPKWPJnL7zlJdBWNsi24iIFpwfJRUB4K0r
 33wg==
X-Forwarded-Encrypted: i=1;
 AL+hErEO8xXGKOM9V1QdHP2jN1ucSJEGJLgEH13iMg+GFai0JEql3N3nM7oM1LwJ/uOMujV5bRE1qU+NM/s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9T0tJetKiqdhz0tv5AYf6q7epY4JZ29MT8Z6RBViKXvyp7VwBT
 +c6x7T9w7V3/IyeZU5Hce+afaV08YzUD571CJPm3l7Zh1pb2ATyx8SaQ70Ks13QGA2k=
X-Gm-Gg: AZFdTZet1Ue/+mDUsnenB/JPLLD46ok9g9BoI4giR6Knk3V+2+P7hCJJ/oN1uZMr6i9
 MYMNHJixKw1zovksGJ19GtQrJ44hpfVywI1CBDgdsU5xNv7PWCqAfNP/rfzMH91bnuJV/ekeb2s
 bXvx2PULzqzvOJ7gzMjfkAS1dQ0gZdWObBBMGXgeKMtagXgmnuH4wRk/TXuH66OK09NVB/UXxmK
 PDsJ3YuElwNhLjUvBv3ZrQmBrDcHFci4EnR6M7JzGbK/mgM72c1yr3nPz8+jzPDJDv1KHe6iBaK
 sj9hAtELYG7ISkg8/q5p/la77B8mkT8VT0ZhJ4m6lLz4r88oBXAdxyJ74IQxNhzdNz4IgtrjQ9x
 SMUZ/DKFYw+Re6W+QOQsJHlyhx2qxWVl5usdKOe+FJVnHmSIUHPzgnxPaWrozqZqXASkqbw89PV
 wlR7mj/4LDlSqustKijmb3xBdtBSrD9DBIEBXopJMwdWdbMlzukQoD5agL9fowpfUw/PQwcjdxD
 pr63Jy7A0SaYi6kPG9DjTmrgHOIcSSleIWqLQ090Cg1mXvCBlOqKZlL1KGzUx2Veq/xl8Q29IwD
 xJiBJi94qja6L1y+hYgSk1Rj0tBRIUvdXGClFg9Sw/2VxQtSa/IvzF5VIFaGrw==
X-Received: by 2002:a05:600c:848c:b0:4bc:1347:f92d with SMTP id
 5b1f17b1804b1-4bc1347fafemr91117085e9.8.1796919301129; 
 Thu, 10 Dec 2026 08:15:01 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.14.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:15:00 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
 Srinivas Kandagatla <srini@kernel.org>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] arm64: qcom: Arduino UNO Q: DisplayPort audio playback
Date: Thu, 10 Dec 2026 17:14:54 +0100
Message-ID: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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

The Arduino UNO Q (QRB2210) drives DisplayPort over its USB-C port
through an ANX7625 bridge. The bridge takes audio on an I2S input wired
to the LPASS Secondary MI2S interface. This series adds DP audio
playback on top of the sound card support for the board that is already
in linux-next.

The ANX7625 has its I2S channel length fixed to 32 bits. The ASoC side
of this (32-bit MI2S slots in the sm8250 machine driver, plus two
fixes) was patches 1-3 of v1 and is now in linux-next. What is left:

 - 1: the ANX7625 binding allows #sound-dai-cells.
 - 2: the ANX7625 driver accepts a 32-bit sample width.
 - 3: the board DT describes the DP audio path. An overlay that takes
      the DSI output away from the ANX7625 (a DSI panel) must also
      disable &dp_audio_link, otherwise the sound card waits for the
      missing codec and does not register at all.

Patch 3 needs patch 1 to pass dtbs_check, and patch 2 for the link to
work at runtime. Patches 1-2 can go through drm-misc and patch 3
through the qcom tree.

Tested on the Arduino UNO Q on next-20261127 (v1, same code):

 - The I2S bus captured with a logic analyser: S16_LE, S24_3LE and
   S32_LE reach the bridge bit-exact, MSB aligned in the 32-bit slots,
   with a 3.072 MHz bit clock. S32_LE keeps all 32 bits.
 - S16_LE, S24_3LE and S32_LE at the same level on a DP monitor, left
   and right correct, also through PipeWire, which now picks S32_LE.
 - 20 stop/prepare cycles of an open stream, 44.1 kHz resampled by the
   DSP, and DP and headphones playing at the same time.
 - With the DP link disabled by an overlay, the card registers without
   it and the analog paths still work.

Changes in v2:
- Dropped v1 patches 1-3, applied to the ASoC tree (for-7.5):
  ead74c6ae651 ("ASoC: qcom: common: setup fe dais before be dais"),
  48c6e14ddc33 ("ASoC: codecs: pm4125: add compander channels to the RX
  channel table"), a31ce44872ab ("ASoC: qcom: sm8250: support 32-bit
  MI2S slots").
- Rebased on next-20261209; no code changes.
- Added Konrad's Reviewed-by to the DT patch.
- v1 went out with a confidentiality footer added by my mail server,
  which made it unusable for some of you. Sorry about that; it is gone.
- Link to v1: https://lore.kernel.org/r/20261201131212.161224-1-r.mereu.kernel@arduino.cc

Riccardo Mereu (2):
  dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
  arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

Srinivas Kandagatla (1):
  drm/bridge: anx7625: accept 32-bit I2S sample width

 .../display/bridge/analogix,anx7625.yaml      |  4 ++
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 drivers/gpu/drm/bridge/analogix/anx7625.c     |  1 +
 4 files changed, 49 insertions(+)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
prerequisite-patch-id: 0000000000000000000000000000000000000000
-- 
2.56.1

