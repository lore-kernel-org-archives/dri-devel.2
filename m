Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD46606A321
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 17:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhoRnq5A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3731310E07B;
	Mon,  7 Dec 2026 17:30:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3C2E10E07B
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 17:30:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 865DF41FCA;
 Mon,  7 Dec 2026 17:30:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4A41F00A04;
 Mon,  7 Dec 2026 17:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796664604;
 bh=JTpf+e3N8RX59saSU4iPS91NygK5eKe5OCUGLlFWAMQ=;
 h=From:To:Cc:In-Reply-To:References:Subject:Date;
 b=JhoRnq5A0UazOt+trIyYI0ZaxaIzRSpgNvL6H1KdZH+MyZnyWhz9P/89iniKRydM/
 6dlrJWWqgw7MSm54DcLOSMJmzyg9pYwPH5829NiQ3Y+T3he5EiWTt4xubRdDWyYiYu
 WtWrFARQquxi7PmAB2U3hraSgiskFi5a4DhXnUe5Rw2gpXH0rwoIrVEXRCMgYMc8gT
 cLCEPaDuMW3FUnng0iof8jn4AryoM9ZqMy0IbTr4cZTfZPsA2pE6qmEoXbrLY9904R
 T4FyRFTOc5mVU1fVqBqMtlWrxvKBeg1KO6jYcqCL8c1FN3hGDcmpqY5rI14/d09zpD
 TgulfXJlrxV3g==
From: Mark Brown <broonie@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Xin Ji <xji@analogixsemi.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
Subject: Re: (subset) [PATCH 0/6] arm64: qcom: Arduino UNO Q: DisplayPort
 audio playback
Message-Id: <179665163293.222727.694134321355181882.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:53:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692; i=broonie@kernel.org;
 h=from:subject:message-id; bh=fDyBGCNG0X4UiVVzrEx//bc7DTXru4Tdh0fUdX5KIA0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF3oq29ScxC6x+XXB32zW9a++lJyyNkLko7if5YaH1m
 +mNJ4MFOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRo9cY/qe+NZf6uTWCVfdR
 xrz3yy5ffjXPVqDjc+ma9t+n7M5wBd9nZFh3xDZ994F6wXc1jT9vuQtkdPyu7f9RmLx+3vbov9k
 imxkA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DATE_IN_PAST_03_06,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 14:12:03 +0100, Riccardo Mereu wrote:
> arm64: qcom: Arduino UNO Q: DisplayPort audio playback
> 
> The Arduino UNO Q (QRB2210) drives DisplayPort over its USB-C port
> through an ANX7625 bridge. The bridge takes audio on an I2S input wired
> to the LPASS Secondary MI2S interface. This series adds DP audio
> playback on top of the sound card support for the board that is already
> in linux-next.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: qcom: common: setup fe dais before be dais
      https://git.kernel.org/broonie/sound/c/ead74c6ae651
[2/6] ASoC: codecs: pm4125: add compander channels to the RX channel table
      https://git.kernel.org/broonie/sound/c/48c6e14ddc33
[3/6] ASoC: qcom: sm8250: support 32-bit MI2S slots
      https://git.kernel.org/broonie/sound/c/a31ce44872ab

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

