Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE286606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=TcyOB0Yh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A035710FFDB;
	Wed,  2 Dec 2026 09:30:28 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5510610E0FF
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:12:22 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c4d427836e9so1546666966b.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796130740; x=1796735540; darn=lists.freedesktop.org;
 h=content-type:mime-version:message-id:date:subject:cc:to:from:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JrscRX5CJQ5JYOwhJ4KsIaAKWJ1fJVZUGfB/9CLpevA=;
 b=TcyOB0YhJbS50+gtNQHK6BkHTSkqNL08M904DXW4S1S2u3mVa5psbwl1409FyhXz+N
 qQcVXny6sf3pNXIe7xJxw1UYnETKlIUSso/a6PzyqMlIkRtRMPX6oKSuIg1B5VAvSQo1
 5QcnkWlpWzNgBVr6xuVudbEPpysSbEWLs5pMM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130740; x=1796735540;
 h=content-type:mime-version:message-id:date:subject:cc:to:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=JrscRX5CJQ5JYOwhJ4KsIaAKWJ1fJVZUGfB/9CLpevA=;
 b=DBTl8CnAQZFi/r0BUkFdOBg7hQAUu61szXrx1CplP6z8+PyHNoziG7kyX7NjtDQ1Oo
 BD+d01vAEGPZdC6YpzK97piVUGwK4G0975cwJugjLAOAoq13tCZF50yc6t6OGnLhDtZP
 wipJqvCkl2Lkw9JCk0v6tS5V4G7dgRmff0jpiXKcm/xm9gSToIa6+UcLiNTgvlBIkiA+
 EPSYropMuiLtDXWdKeSxpUki9SJEWkM8ZC5aftHdhM82lsokzYN2t0Or+nuiBUIZmDsZ
 uosWEFVlKguQqzDVJ+Vojf8pljzteYTVIye5xx25Dg87GrO65Ub5n+Pq6WO1H2O4PWna
 cSrA==
X-Forwarded-Encrypted: i=1;
 AL+hErHOclUruPFG9KjI6bn6N+zYbc0tebQTPsIfbF13+F/xYzOY/BtF07maviG/3tY+OlkRhUMUHBhq1LQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8j3MVu9O3jpZtY1kl5pyaRsZr5zqVtjBpXI6hCLMCOscjwfjvV
 XvswiLcgXB1j9Sw96TsBvy4JGJIQmOFCT7RPfRgjNckB/ZAnIN/np0KTzknPg7Hw5bd7dTzBmKM
 Vq07YRKaDH0+ZY+1wZJHDAPlLJUz+zpPcFcEa0eSp07Y/TXMEIu1urtNfRRqdw0E=
X-Gm-Gg: AZFdTZeBRcZxY8WrnxIzbhThWVVWP4wT/da6SR6wyyBhFjo3Prxl4vdmIPzLaL6eMpf
 ZAWZRuACX4mZEPsOhgJmRQ466DS4rZW1/XkwMrN+taufHSkc4KUw3ZpQSdru7aoJvLWJhBHB0F5
 gZldGjWrycf0c50Wd2oB8ou7xD1iTPJBwFU3oKPsp/Paj4RSc7UA95tRNsRY62nNru7SIqaB+nX
 b3wLS88fic/Hy9LeZBtTYBQ9PqgJShoU7oxVdX0ocd/hPkza3Sc5Mlu+QQ6INE7lQO0ZPWJJNgT
 U6NDd8E3MhINENH+cYpPLTca9cfIS8E8vQzEFPkxwjWKL6bbCjxwgfIFIY4bgUAQYKJXhABPQ9d
 /7lVjaaZR8cAJPmlcolC7fee4VCg7rk95gcSG6FbmZDeM47zUVrq19jn4Npxn15LXW5GhIHF2Mo
 y97wm4z6KKe7FyRUm7cCRxFvS0V82GAQVMPPRTa0TNL0fdpq0zBNeRKf9a7CLOHxdNtPgqVH3s8
 /imVkOqHPtBK/rkBhqkUnylPB+5FvRPQ5c5Bkyn/xQNJklAfOWX76rwClKFqhb1htIU7J/N1sjk
 WKVEqDsRePtMXBZ2RkDO6uN1FAbZ8DhfqSKuNUALoFGSm23PF40uBTOZGsLywA==
X-Received: by 2002:a17:906:785:b0:c43:ae92:9ad with SMTP id
 a640c23a62f3a-c513a999796mr2378745566b.17.1796130740370; 
 Tue, 01 Dec 2026 05:12:20 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:12:19 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Xin Ji <xji@analogixsemi.com>, Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu.kernel@arduino.cc>
Subject: [PATCH 0/6] arm64: qcom: Arduino UNO Q: DisplayPort audio playback
Date: Tue,  1 Dec 2026 14:12:03 +0100
Message-ID: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

The ANX7625 has its I2S channel length fixed to 32 bits, while the MI2S
backends of the sm8250 machine driver always run with 16-bit slots and
a fixed 1.536 MHz bit clock. The board therefore needs a way to ask for
32-bit slots, and the rest of the path has to accept them.

Patches 1-2 are fixes for bugs found while bringing the board up. They
do not depend on the rest of the series and can be picked on their own:

 - 1: register frontend DAI links before backend ones. The board DT
      lists its backend links first, and without this patch the card
      does not register here ("Failed to add route ...", card -19).
 - 2: out of bounds write in pm4125 when a compander switch is set.

Patch 3 lets a board run an MI2S backend with 32-bit slots: the sm8250
machine driver takes the slot width from dai-tdm-slot-width in the cpu
node of the dai-link and derives the bit clock from the stream
parameters. Without the property nothing changes for existing boards.
The MI2S playback DAIs already accept S24_LE and S32_LE since
commit e03e85ff7500 ("ASoC: qcom: q6dsp: add S24_LE and S32_LE to MI2S
playback DAIs").

Patches 4-5 are for the ANX7625: the binding allows #sound-dai-cells
and the driver accepts a 32-bit sample width.

Patch 6 describes the DP audio path in the board DT. An overlay that
takes the DSI output away from the ANX7625 (a DSI panel) must also
disable &dp_audio_link, otherwise the sound card waits for the missing
codec and does not register at all.

There are no build dependencies between the ASoC, drm/bridge and DT
parts. Patch 6 needs patch 4 to pass dtbs_check, and patches 3 and 5
for the link to work at runtime.

Tested on the Arduino UNO Q on next-20261127, which includes the 24-bit
fix for q6asm, commit f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM
level via media format V4/V5"):

 - The I2S bus captured with a logic analyser: S16_LE, S24_3LE and
   S32_LE reach the bridge bit-exact, MSB aligned in the 32-bit slots,
   with a 3.072 MHz bit clock. S32_LE keeps all 32 bits.
 - S16_LE, S24_3LE and S32_LE at the same level on a DP monitor, left
   and right correct, also through PipeWire, which now picks S32_LE.
 - 20 stop/prepare cycles of an open stream, 44.1 kHz resampled by the
   DSP, and DP and headphones playing at the same time.
 - Headphone playback and headset microphone capture still work, at
   16 and 24 bits.
 - With the DP link disabled by an overlay, the card registers without
   it and the analog paths still work.

Only this board was tested. Other users of the sm8250 machine driver
keep S16_LE and a 1.536 MHz bit clock, but the clock is now set in
hw_params instead of startup.

Riccardo Mereu (4):
  ASoC: codecs: pm4125: add compander channels to the RX channel table
  ASoC: qcom: sm8250: support 32-bit MI2S slots
  dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
  arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

Srinivas Kandagatla (2):
  ASoC: qcom: common: setup fe dais before be dais
  drm/bridge: anx7625: accept 32-bit I2S sample width

 .../display/bridge/analogix,anx7625.yaml      |   4 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   |  43 +++++
 drivers/gpu/drm/bridge/analogix/anx7625.c     |   1 +
 sound/soc/codecs/pm4125-sdw.c                 |   2 +
 sound/soc/qcom/common.c                       | 182 +++++++++++-------
 sound/soc/qcom/sm8250.c                       | 114 ++++++-----
 7 files changed, 216 insertions(+), 131 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
