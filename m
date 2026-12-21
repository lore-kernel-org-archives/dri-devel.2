Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A63B606A684
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:24 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 063A810F6EE;
	Tue, 22 Dec 2026 08:35:23 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3456910F95C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:50:02 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso213825e9.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:50:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797875400; x=1798480200;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nu3VvqWouPow698hFmdoyXlhE/cbTwXF9kJ8gNJk8p8=;
 b=KW4nJc7q1+81OtQLQDm6h3SWbt5QE7Sq7G0Xq2BjVBIRUjn0f7bS32wtd5yonFaJel
 3Ns6bBCPcZhJfHYYKSmO7/s1K6U69cMXiqmH6J4cHeDHPUDCLdvrvPC/IITYDHX4wDW3
 C5zDopvMqPiasa4ofvzYChoKlbeQHWrUV1XzBSZZ76kg+ZSSfkOEqe181YakBnlho4u7
 loWDmiullWx3J3Tpe10sOgIJtvH5x67cYw5R6oGzWstVxPLHHzAzxTKED05ZnxmIXlfY
 ZYqF1Nm7X2yYHwSwY9+av6vd6uM3XzzuVYF8HzjM3cuXpFSNflPSWEAF/TOajYWMXNg2
 G+3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEtujaeGlNn36clfeC+fIgeJ0PmcxKqW4lv/+xz1sv5tXVFTj3hjHRUGIMIBF08zCkLNn5z/LiIwD4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4hk2JyVbR4GdJYl2Jll8a2U6O0sTeglAB69SsbR2JS1Qc61a5
 LO2ATRIVQ0mhrtzc/YBqDM6ztR5rGcTMZuEV8QHuiZeo3x66J0DdujBE
X-Gm-Gg: AZFdTZf25Nz1XXOUBAgfOb285yC8sblCjkmBechtGWwobQnwUxmxvHJQ7zUUZxg8aA1
 HSYRPGvSrQl6P4JJEzJmNUu3Tw5FeC7VyBF5fNO+O47jBJyJ0UVoWsKTDmWx9P1mgYdZ0dqINoI
 CQHAhHPH6IcZvOIvjvuBzOy9qhKnvsz9P+pFMPCrnl9PiPkZNUiSO9RXLGGQ5Pq3XOmCsI9Tfp+
 gIAFHKJuCv3VG6ZWUlQ2rTPJYXtgBBfK0+iOON6YSYbhGAzfKWvBdeNM0Hz3l0YIGGNcrFhaXQs
 WQTUvSQWkGb/MutRBBLhLDRUPzo0wq3mgDcNfSrof00E+WudFT0DnNXeQCd6ALw2WaV3mBjBoxQ
 LrdhgD2CdFainPzg3fLW9fV44ec7pG4LXDeO/MkwQ3rgAtN4idgqAxlbep4HVkcwgm2rS/5t1fv
 nQA6vWWa802DVPxbzocJeCnQ9PqmA0hWp7tNewe1WlinPeJ5JqokkS03opEnGtDfTg8FU68+lKs
 z53j2DeZ4b4DLjmn0d7Ur+9qMGm7o/Q6vENOfRe1M9srDz9snx8ZB0ymyzKXPNY030OGm5pYuhW
 353+gnAYQNuPUy92cSCmSZSQeXNjZtAIt/nqNpIg+4ACM1ahPUXzBUTzABvV0IA9TvX9J/Vy4Tc
 SN51y9J2AdEldCZ6/xxURdYVMN5V/UHReaK4DkhLb25dhEeSVxQSMM9JGNv1cTouBoPU=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id
 5b1f17b1804b1-4bdb2552adamr139396045e9.13.1797875400574; 
 Mon, 21 Dec 2026 09:50:00 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.49.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 09:49:59 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:55 +0000
Message-ID: <20261221174958.478862-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:16 +0000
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

Tested on a Khadas VIM4 on next-20261215, with the T7 display RFC [1]
and the PWM clock fix [2], as the GPU supply is a PWM regulator.
Panfrost probes, and devfreq gets the same clock parents and rates as
in v1.

Changes in v2:
- 1/3: add the Acked-by from Conor.
- 2/3: use rounded OPP frequencies, as the cpufreq tables do (Chuan
  Liu).
- Link to v1: https://lore.kernel.org/all/20261215103611.49320-1-tanure@linux.com/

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

