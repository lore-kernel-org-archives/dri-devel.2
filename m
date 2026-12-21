Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03C7606A6BF
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLuvIqXQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B1F910E9E0;
	Mon, 21 Dec 2026 16:38:22 +0000 (UTC)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com
 [209.85.215.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6893110E8F1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:38:12 +0000 (UTC)
Received: by mail-pg1-f173.google.com with SMTP id
 41be03b00d2f7-cc758830601so3439737a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797871092; x=1798475892; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
 b=vLuvIqXQUsDHnrYGtcmWjHQszc+JQk1yC3y//8LOBrY3+BIQ9FNRtkbW9aDpL1oDdg
 DNIr45MDf5ifI0EJIEfLBIAVG4DrsEX+DBrGSD1mA0jqgK6c9NnO0Hy/9HVrxoxW2PjQ
 64JRNku7ON1b9oLZGYqd54j4oK75Gon5CelWeLpNxoDv+Oy7hM2rolL2xwHLxzNRE5ts
 w7M/pnfqdGH0/2pgKkhQK6hW9gAwafrVzsCMlhYnssQQSUyVu78v0LMJw6sw514wJDiu
 2u3BR40ZMV0J2D/aPj8H4azey+tnIGnt5pNX12HrZM4I4kVwUyc+oiRTP0IY/5SF4B42
 qmDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871092; x=1798475892;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
 b=MF08icn60RZ4OZEEbR2HZ81W67Pps84WbvPy2PRMtScHV4Utzbm7EqX4N/Z361CNba
 HkTyHKjCMofx6yxZF9wRlXfZFNL3sxd0ALiDzQ6mTIqJUJRjuctzVcLOs3Z5ZxDPKNUU
 axGFY9xuvx4/qP/zkA3qkZSTf/XZ20aY1hXJLE5mkc4QnA7scit+nHwMPTQTqLCCqNhO
 l/O5XCMZJdkeCrfh7Xlxz3ob4O2KT0zMygt8R78yPI3NUk8Aqr19gKA81mf/GjckM/zY
 j6lGfuIF8lzxyZaWOlTC1lwx8AX1sxCjkCspwULwlrFmtafaIs/Nrk9iDsUl7wxOs8Pa
 I0bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFBcuJCB2FoZBFWihGvhaEtRizGdbFB59aTyfMAhE7QbZbe2j9nKaCKT6nGFgHdjm52K6V/P5bezMw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBOhYRvR9AmBo3XG3B/yimHqHv3jlk7Qg/XZtLd91cntTv5U1T
 zA/DTs4XqkTiWkxi6ilgGuZ2JTjW90JbHEAkjvn7tjiDpH2BRJLIN+CA
X-Gm-Gg: AZFdTZfUTY36nTVU7WJEqh7eaFqCfdKfo81TXtpMDQ3GOgAUbGXTyR/gSH8kNlyjF+k
 7q0EqI0m95Dh83hluSvFY56drKePraDwPwqt4KEfv0J0LpZFHB0iKsSrgiZ2xB7CMmmd7/Jtf6z
 aMX9uOfx7QcsIqYKfDiO4DZCNGWmlzV70ovGVJQpD3hlTyWv9ykuvgPWfXDvdEP0v9RS5jftNYJ
 8LK4dZAz/jumCQgWOn3jYXctj1dC4WRxVInYFQoXrhm2+clSNedBLpltDHRNYDkwwQ10GU+KvF+
 ejuuZ27b3moltf/nyiix6O4IsD4UQfE1OZrz+U61rAFYEqLBVNRWOmaobRcbL5BuvsMDrnprxzv
 sWqsrvwUyPPS8iuKUOdW811IZnwCt3z+3V3NT5BcfyTnTHn4IRb+Q2aBogXiM7YnPOAMceyHqPB
 7KIpTzzOrt98hJg8K0sb5bdhzuRpcZ1Q4D16QduPFD1SSJ148cJQDkPb+ScFz6ehnEnLVm6QJ2e
 FhoQljIBhkwQqJ1ltoEaFtiRUiqTgWaeWBt8SOz293twALFhOerFGA7x+cVixSsdyhYqtyL7Mqv
 CF7C9LGjV5SvlHg+Lwpje3ZA1XAUMZTp5OtXE0j1IyP4zIh1/as9uHd5ZJ3v61vtQUrG402l8CH
 s8U9q+8EzXXHPTTeMRS+ZvsRRVn7yVUI1Cl2EXKi7A5+a+O43AiS/Xju8rY2k7Gac
X-Received: by 2002:a17:90b:2645:b0:3bb:882c:56a3 with SMTP id
 98e67ed59e1d1-3bb882c5fb0mr2355778a91.4.1797871091819; 
 Mon, 21 Dec 2026 08:38:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com
 (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net.
 [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:38:11 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 Kaustabh Chakraborty <kauschluss@disroot.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org
Subject: [PATCH 1/2] drm/exynos: fimd: Fix runtime PM usage counter underflow
Date: Tue, 22 Dec 2026 00:37:59 +0800
Message-Id: <20261221163800.14863-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221163800.14863-1-s921975628@gmail.com>
References: <20261221163800.14863-1-s921975628@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fimd_atomic_enable() clears ctx->suspended before resuming the device.
If the resume fails, the flag still says powered, so the next
fimd_atomic_disable() drops a reference that was never taken.

Clear the flag only after the resume succeeds.

Fixes: 445d3bed75de ("drm/exynos: use pm_runtime_resume_and_get()")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 60af868ac2141..a1118a501f1af 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -945,13 +945,13 @@ static void fimd_atomic_enable(struct exynos_drm_crtc *crtc)
 	if (!ctx->suspended)
 		return;
 
-	ctx->suspended = false;
-
 	if (pm_runtime_resume_and_get(ctx->dev) < 0) {
 		dev_warn(ctx->dev, "failed to enable FIMD device.\n");
 		return;
 	}
 
+	ctx->suspended = false;
+
 	/* if vblank was enabled status, enable it again. */
 	if (test_and_clear_bit(0, &ctx->irq_flags))
 		fimd_enable_vblank(ctx->crtc);
-- 
2.34.1

