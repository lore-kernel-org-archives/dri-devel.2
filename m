Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC9660A263E
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 19:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ph/Fegfq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8778B10E176;
	Thu,  3 Dec 2026 19:36:55 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1084810EB4C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:36:49 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so1197255e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796326607; x=1796931407; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
 b=Ph/FegfqTVhdqRS17uk+nmnpEiAk1FQL7NyNgsPqt8sLoh8QZe1JeqyHB0+ljPq3rz
 qd6RGeUm7R57urxsovQi1NyGYz+ttoUDOPZz76oW0QitkoVv80a2iHoxbkwWZhq+hrU8
 rt05XAP0Atr2BYhsoGUfGnF02BVVy8N5ulX0qMqmqz2rdckTQV09de16s55toSEtnaYQ
 fr7TOfaERhkrhp4j12XlzERIpeII4vvJb4+u7VBsYCyVmVMmaoJnDVyHyz6ai5yMxXWU
 cbDjtW0RdTADeexCejcgtc8PtLvkhE/mxYLfyi1ftDq6GpXOw2R5oxoPZlzgUwAs5dTe
 LR0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796326607; x=1796931407;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ezl5IU8oQIy9JhUodA4kLq0UFMYJKar7NA4oyCG/u1I=;
 b=LfapFfnvIoxWr27V6YoVV851t+QIEBUkWfO1DzAEEDJ9XkgDcbxIk1xxPgBQTqZVn3
 NViXn5+/x8BX3numo6qjvnlRIx+3W3TF6ApNVwS/eyM2C+QefaII8a7bQ18revfakQEU
 lHQ46pm3a26dejzJsQRyU6gO9Lt+m91z6WmGdESsZoJZCkAjKBBnpie4Xi/uHymNbCDB
 xxNGS4ZuzKcJhnh+9guE4EgCet3f50PW0jtax48YUlSH6oemBYh0aSKmSBUilgX8m7KU
 Uxs7qMYzM0fEsA4Cit93olh4YR1dLVvRvKEEkLJwcByUYxCSLtLJ50NzEvHGRkqBxjOO
 anVA==
X-Forwarded-Encrypted: i=1;
 AL+hErF4wss1lvQ1nC/TWgIcI+5GnrwEZbfu8vSzI9R871hJtlk+sWMczod0a57lCL/LkOXKKSFDEuUvgtI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ZxLiwgUCdaFmnooQvaBXPUOsFXWl5ZcTv1M4vq11luNBAvM0A
 rGhfgX3BKeTHNMbrQ+/jpIWO/377EOpz03KxpOTgEA2tChOZyI3J5hT0Tcwn7XUwoYA=
X-Gm-Gg: AZFdTZdG3H4X+1Q/qxsATIhOZ1yaIF/0mVc3VLhkYPXacrwOW99G5JOcCOjNkuxM3os
 GH60DeMtJcqqBoTwodLmEXGvGgLexb68caZfiRJscrmAlriZ3DJyFRULq/NUYmXrWfwYvlQeSfg
 am129M1tS3IYO4gGXRC0iUBXnOA2dW3E4aIyl3iEf62d4NikKmZgzAiHrhsef9A92CPO/xCqlex
 Nek478nUnbwUUWIn2oL5Z+7xDKLtQ2xlQDocTFz3C6H7/TYrDI+MJxSicHrw36UbSvLkz9LuKE2
 Kz0t+g6Lo9kUZ2IcdEHhjFutxDkxLjFO/SVi9YQ4kA3/5XQ4dV5A1I9vPUo9KKMCbs3+l4esD3M
 Ktof3nNmFuh32WJHJjmrkoblEOeC0+Knih4mqFpV5TeK6/OGd/0JUcsDZhC3YPPx961H30gyDHr
 SfU6WAHbStl2U6hdaWnO0vJuYq9gU5OSmjjYZD4yJZQ13eQH0MfHO1BnWoTcGl6LZvwip3xvLHh
 b51Z0L52ZOc4GWYgZWzbT4fyPnySqEoj2JUJxZKroa03xAVB5eayCQsPpdX+uv7AoiKA1XflfLD
 BE+Pg/l7IJ/fMs61IjnqGVsB+LQ4rhhPRr6Ft6qRdVysa/jQ0w==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:7571:5743 with SMTP id
 5b1f17b1804b1-4bb88813444mr1017697315e9.27.1796326607405; 
 Thu, 03 Dec 2026 11:36:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:36:47 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Dzmitry Sankouski <dsankouski@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Petr Vorel <petr.vorel@gmail.com>, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
In-Reply-To: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
Subject: Re: (subset) [PATCH v5 0/9] Pixel 3 XL display panel support
Message-Id: <179632660653.1541542.12377092224886458793.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, 01 Dec 2026 11:06:57 +0100, David Heidelberg wrote:
> Introduce Samsung AMB630QY01 (Google Pixel 3 XL) panel.
> 
> Includes refactoring and improvements to the S6E3HA8 DDIC which is also
> used by Samsung S9 (Korea version).
> 
> Patches 7 and 9 switch to the new compatibles, so they must not reach
> the qcom tree before the driver patches land.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/9] dt-bindings: display: panel: s6e3ha8: Adjust to reflect the DDIC and panel used
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a16d739987d029d76025e1a57a06cf63ba1034ae
[2/9] dt-bindings: display: panel: s6e3ha8: Add AMB630QY01 panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/081bedc7cf324211011ea3c77e2a1ce47c826c72
[3/9] drm/panel: s6e3ha8: Introduce AMB577PX01 panel compatible
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/9b1b064eb3c7e1841e3a34bf59283a4c2177659b
[4/9] drm/panel: s6e3ha8: Prepare for supporting multiple panels
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f092969d56bac4c31b4ca5dcc8ee4d7dfb28a494
[5/9] drm/panel: s6e3ha8: Correct the polarity logic within
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/b42a60aeb1391e3fe1008f190af35d8b6435c826
[6/9] drm/panel: s6e3ha8: Assert reset GPIO in unprepare
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/d50fa31a7069000228bcfc6ee7e507b97cf8856c
[7/9] drm/panel: s6e3ha8: Add Samsung AMB630QY01 (Google Pixel 3 XL) panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/3475fc73c9382a0bd3d54632a7969a3aa7ce5835

-- 
Neil

