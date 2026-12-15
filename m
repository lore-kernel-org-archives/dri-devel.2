Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02BA3606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:41 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1014A11254F;
	Wed, 16 Dec 2026 08:34:38 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F72910FD5A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:36:16 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-490d59c3edaso398334f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:36:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797330975; x=1797935775;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gO1UMmwalhe0d5H8BFHnZnSCrJBS3E4B8UACK1iFO+I=;
 b=mtE12d3jTC6BkuKyoCWpZTe5mT4fW2sWODpiJRynKa5K7KUWpAO9E06C348P7ViV+E
 LU26MTVwCGhP0cMKDZD9hSDB86gN9NspayOfVPD3D9rhcwerxYYpjSR75usD/Ql9vok4
 rBOOIpwPi6NCvonMVCrW7e26WT8LKXnKpTUBO075tevXsHRxi1hSOj39+x1OSVWmBoJO
 5FDgttW+3DXRt33frcXRWT1wl30mRHrB/5nwbCEeqy7bsK6Z0p0bvYo5nxz0ekPQJQlN
 6/rst479XmD66Jo7J9Iku1RCVs/DMN4mJ+JIH8j74fc7U4/phuc67NScWlQh9e6KR161
 +JfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHDObPs35WmlW02JzzHwJdwuxNdVeXxMpC82pY94GMZiC5AUz4wPh6UOYu4BfGpIHOlMHcU2qFdnHs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGkmuZWvcxuYLPStpaKDrnufMwUf49LGVZGR865c4kQ3ys4zNER
 xgauwXxMl6hjzfJgLMfov36hcQYq7Jo+jSQUyqzv6E138wDKabu7ZPcw
X-Gm-Gg: AZFdTZfFWUTwk5NyE47XtqU5NOSIJXj8CIKByH0RtOJJCrzbZHzbEooMHuJOuhcowxa
 eSO1Z3h8Pc+gfgRScaiZscea9gNWYJqr0UIvp/YJh9uZ4rBFjJeGfJp3G2H6e8O0B8Q9MpEsmvO
 gst+wd9NP8NfGuDDAa2lAlVPoVCwrtVmHNzEs2SetGhZopy3UzeeRirGWVQOc3d7ZuurbNssO8w
 rPMNxLkTEEWfSTlKrsHcveZPpbrBP1zIo6YJmpLB/LK5ufIupZRwzjr8KgTAjmSxFPUOytxY/la
 DkaTTV8Jb04a6IjIlNpIMSDYraB54W8u2fhibHXmijaloNHg++1mBQpaEfzzXkHloHbWAlrL0+J
 gmJvOF+KmMzZ0IOhkpJcW3BXpdXrP0k7Hdgy2fhXjmJo/L8ntn82e/geGn9LzlpoAn4EBSb2xiv
 zs+1SmvgWwWJgLJjKq9+paGfxIAU+lduth7HcRHjbZkYSEofhziUrp56S+U33cjiRxRraA1Jejj
 XinHBXrE/V9yxnIKopkc0vG3R3iBGkdq4c6CvHfFwThY/5sjaF0JfAQIzlDMcPLTKg8qy6v7uo0
 gkotSUJ/rNsTRAqEXYKWIcmyKBKRUWVMvopHO5jQj2BumE0yzALYs4zTqRhff3mWJP7nbBvBS00
 tnx8Eya6XYNrqmeA+h8efnR+k
X-Received: by 2002:a5d:6f11:0:b0:4e4:634a:d33e with SMTP id
 ffacd0b85a97d-4e90bad0f1fmr3476226f8f.19.1797330974612; 
 Tue, 15 Dec 2026 02:36:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e977cf782asm2611452f8f.6.2026.12.15.02.36.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:36:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 =?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: [PATCH 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Tue, 15 Dec 2026 10:36:08 +0000
Message-ID: <20261215103611.49320-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

These patches were also part of the T7 display RFC [1]. They do not
depend on the display patches, so they are sent alone. Since the RFC,
the &mali node of the VIM4 is in alphabetical order.

Tested on a Khadas VIM4 on next-20261211, with the display RFC on top
and the PWM clock fix [2], as the GPU supply is a PWM regulator. A
Plasma desktop runs on Panfrost: no GPU fault over six display
manager restarts, and devfreq switches between 250 and 800 MHz.

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

