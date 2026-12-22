Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CFA606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=pb0eTiYR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75A7910FB2E;
	Tue, 22 Dec 2026 14:33:13 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 894C010EFCB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:32:30 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso100895266b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fairphone.com; s=fair; t=1797949949; x=1798554749; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
 b=pb0eTiYR0cLYExZfIPhc5s+gEsxdnjYb4AHbcWZst5kJ0Nz8pgmuH+xYaxjAIafPqN
 LEB0KF8NcJxr/l3/zles+zS6dKXe0/0Qjjtmjfw3c8bp1v+lIYKqbk9bEN+U74e58FZ0
 U0MzzI/bT4Z8CvoitwkGoY6fRd0ylQddLgIRV/NTnplS1X5iCR65eMOa3UoCQbGc/LSj
 +1pYQH+m5bdr3+ZSvMvkR7uJyTTAUfYq8pD/RC1Ccz0VouvWq+dw2EyImxuofO0mgeWW
 t/p6MzO4FOsubLItOv3cSXk28vupggOTfv187w+s3M0V83YsihuJb9pklYi1d7Vg2cbp
 Z4Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797949949; x=1798554749;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+2SAmAWuybrMtJU22ZbE66ubmu3d7miCHEm56c76iQ4=;
 b=NlRZ4hGbjsPWDsz+lRydPjU1oOaI4sM2B35ZflXvGZpNtZ9b0+c4EdbzaGSEIgHQGl
 r8IKF9Y40ge6Fvc47cos95+GG6IMm5udkd2XRjBKRAI31wAfqxLfHVA5lbm4r4ypSVLF
 9US9S0KcKUmTK8YTReEHu67wvuOBY/h++gFh6R5i2663eqI8ZQ3hOMSoejj68ILBCWFL
 ncqrqjtsa9ZBAdr7zv+lq5k56KYpAYZUxPkWpK4UvJ6of50PDwt2up+JRKNId5NDBVpt
 LRyTSodiN9q468DiaS0rdV1fHWDX9GQaQALY3YEzl6wGLQPhBtS2GDl/Ls2FsSZeNcF+
 +9JA==
X-Forwarded-Encrypted: i=1;
 AL+hErGj/0fmLLnV01M1fBpscjyck2NVf/dbn3vMlFgxTGj9QkzEFCgKgMFA/QkxSpyBieH9wrWEnwXl/SU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGMUq8A/N3sDl24iiQ0ufyJlsi62fooNJaMYSrrMYgXdlOydBuz
 8U8K1GHW07i6bbyDoWym4AltWV4OXD3buZyNitaUwhLOGKzLER4z88OgoD4H1sHyzT8=
X-Gm-Gg: AZFdTZfk9bWUlkmPFwi0tQXtaaOgzMK+j1bmdi92xfISeWiyX2h3VpzIiBvUHnRQ1L3
 XJd7Xf21YZIsqhV9yytt0LVVNIkl+NlgtlADsonOiPWWFJJRAo4/Hn9KBkWtFHvKEu2IM4UXffq
 5aun3MSdoFyKMO6ZFuT2WNNNRah0TghkkKRTzdsiUC7Iy7Up5sjsd7ZC0Ay8AdVDhu1HldIk25K
 NeYfw3tfm1FUIu5DZW2nVpQ19JK376vhiAmVRImniR7o6WVUvXcxF5M/BGgTNxPvsRyE0iK11VY
 TnEpL6f++51gSJ8v+IDe6b1RDGL4GfBGtgSwduzZDiZ9XvfU6jP6RnK+RjnAI/G8sEgbSCr/gcw
 8PgBCuzTpl6khStbViCrBqHmNsqveS4aHi+t43QT1Sa51vNRLpg7quvXPMZ6NE1vcP8Jgdq88zJ
 7VrnWpQGNhh6Ad3W5F1SJqcZdIXn96N7mI8dEIFKSfqXdNvB3A0+fXBdDh2Y72ndo7Y27q36iTj
 gcZSgFEnfr/lAya7Hpb65ClplRgFFwU+42M6STUqV8PElwQVG1BnB7dFhUISS4XrdbZYcjIf/gi
 UShiiK3ywXMXm0BiXAp6PRM5kzsg7aivLvr/vWrWo5VTJdL3z8/CW2xirzljRvOT9T8PuwbT+Kb
 /9f5LxLgCzgwgfXZT4fcncrr8arXc
X-Received: by 2002:a17:907:e8f:b0:c59:b602:7c94 with SMTP id
 a640c23a62f3a-c59ea81622dmr155886066b.22.1797949949032; 
 Tue, 22 Dec 2026 06:32:29 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl.
 [144.178.202.138]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:32:28 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 22 Dec 2026 15:32:23 +0100
Subject: [PATCH v2 8/8] arm64: defconfig: Enable Pixelworks PX8618 DRM
 bridge and SPMI CLKDIV
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-px8618-v2-8-5b8052d07339@fairphone.com>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
In-Reply-To: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=1110;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=zdYg8+HfPlgwYB61fls5pY2mgQwkHHYAGGsu06MvQXg=;
 b=w6vX1xwlFE5ar896G8JmHPgCgD+sozSIMCt7t5Yx9HCeA7YzP3rihEbDWTP8AorBR4HrCou8o
 Rav0GzQBj3hBtu9hPYettoUy1+qP3qLV9QQZ/W2La0TFifVWOj59VxD
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PX8618 is sitting between the SoC and the panel, like on the
Fairphone 4 and Fairphone 5. Enable the driver so that display pipeline
can probe. On both phones we also need the clkdiv driver which supplies
the input clock to the bridge.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..5d5be8e01110 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -995,6 +995,7 @@ CONFIG_DRM_LONTIUM_LT8713SX=m
 CONFIG_DRM_ITE_IT66121=m
 CONFIG_DRM_NWL_MIPI_DSI=m
 CONFIG_DRM_PARADE_PS8640=m
+CONFIG_DRM_PIXELWORKS_PX8618=m
 CONFIG_DRM_SII902X=m
 CONFIG_DRM_SIMPLE_BRIDGE=m
 CONFIG_DRM_THINE_THC63LVD1024=m
@@ -1506,6 +1507,7 @@ CONFIG_COMMON_CLK_MT8192_SCP_ADSP=y
 CONFIG_COMMON_CLK_MT8192_VDECSYS=y
 CONFIG_COMMON_CLK_MT8192_VENCSYS=y
 CONFIG_COMMON_CLK_QCOM=y
+CONFIG_SPMI_PMIC_CLKDIV=m
 CONFIG_QCOM_HFPLL=y
 CONFIG_CLK_RCAR_USB2_CLOCK_SEL=y
 CONFIG_CLK_RENESAS_VBATTB=m

-- 
2.56.1

