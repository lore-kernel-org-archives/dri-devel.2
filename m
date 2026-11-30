Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862D0606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IMhTk0Zh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1E5C10ED82;
	Mon, 30 Nov 2026 08:38:58 +0000 (UTC)
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com
 [209.85.216.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C858410ED8A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:38:51 +0000 (UTC)
Received: by mail-pj1-f48.google.com with SMTP id
 98e67ed59e1d1-3b520f1604fso1494480a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796027931; x=1796632731;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
 b=IMhTk0Zh7r81eLcxbFzAWcuodP3wRhPcSHbt7aTFK5cLMAdowHdgQpImJ1I5Vw6xBG
 ypcs8PUOxIH4BXjpmxJ59qHnGFB5RVBrXyWkZnmt3QmNBD4U/7AJN6hUcwiYDBrMPkQY
 hhxHO8XniiNkuaVkFhWAwHSBYvCc1wtWuM4dM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027931; x=1796632731;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q52lyEcwZ5QbollFaTfON3RSizEKj9u+GeA7gWca1+w=;
 b=wRGQL98SPHph7SlSqqfyj+bDJV9gEArbOZ2Ha+tXTzcrrJrS+l90s2WR09oQ4WM3gA
 ewF3GofotzLU+d8dw8K+VnHaW/ds0NfjXyD4JiYmWBa/ou1FJQki2+T2+h4yhG2J7as8
 +nqXP/YSQz0L0yppbgZBWdZEEAhIH4ngQkauE7k5tEkxlY4yHNu7Mqtjvke7u9a8BXhl
 A/VOjPvmb9yNh4X8BYuh/LYiGimLi0BAz98lsLuJ9h30Ox3WWA6i1x7ilw9t2l6j61E7
 JmuZdOR+bMiUV4TFTOfCMOftKiEn2l/M5Df2LIWLFCnG2VJZzJxgNtSfsQEA20e0X35C
 bj5g==
X-Forwarded-Encrypted: i=1;
 AL+hErHLYd/hoc0HCwCc+V/Js+W19VXnd/xGM8djf7mZCLIm8+XQs9dE1bd39wFG/zYdrwmD0oqGa0DuWmI=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8z39ucK8SZXGUkWK/r7mK9QT56nM6nLIBZbSSZW3G1PXkqmAHX
 4QGFoNc1TUverEvaePncvTbTNL0Hkl33r41v82zIqOJFi2KyQ5e5mVrRt4j9xUWGVQ==
X-Gm-Gg: AZFdTZdcI5+vXbQJsdGlW94bStYKhuR2DPoBqma/fmrXucz75HiRDcU9d8kEPf0OYi9
 4RS/ptIMbNryZBJHCfIZ62yCUMcCq7QAz0CMFGhE0ST2HvqaUvl8yLWQNyyTpGjRkGEBLJBQc/s
 FKdf6tkg3ciL1wQhglTRMnKJRRlraZUAdgxia+HIztWK4usVtJMufGOCI9lvYhRVVIuOcQbEC54
 SK+cMeQcyF27EgULipojMONyKfxQ5X+cWwqbvfWJyP6ASrWdO07Mhc8l0WJKu3Lci/xLDtdJ5jB
 /e61/Q5vaiHtODUCD/mg21KjJBqwCZjzqKDkENrP/5S/VcTW+kfVq0rRVfWKOlWnhwhHW/bVjlA
 RLz5QdEzW5a+hIwuqY03gQqhYI6uYmXQtYsXa8Poyc7MGEl4k/UZnbFk2JkAuAdRlNzBONHu6mS
 dwibOt2IFIsser+SFRYsNkkMLA/L3dk1mezzAehIIWPpwGe9+0m7x1x4Kr9WwOf5rWdK1F4PuRB
 gxufyhUzf+UCRwt0ilz9p5uU0C3UnY3mLaP5utM21uRUa/7jNa3uomidT8hGWT1fxZksnynxj8K
 tRPQsUOmNHesSTyx034tN0ozgbxxFg7SpVDAe6KQNyA4UNDvwkDkFIFsN8c=
X-Received: by 2002:a17:90b:3d92:b0:3ac:7842:bd50 with SMTP id
 98e67ed59e1d1-3b41c8dd1a2mr32187751a91.15.1796027931344; 
 Mon, 30 Nov 2026 00:38:51 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-cde6cea770asm17852585a12.3.2026.11.30.00.38.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:38:51 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Liu Ying <victor.liu@nxp.com>, 
 Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>, 
 Lucas Stach <l.stach@pengutronix.de>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Chen-Yu Tsai <wenst@chromium.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-sunxi@lists.linux.dev, imx@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126071314.253890-1-wenst@chromium.org>
References: <20261126071314.253890-1-wenst@chromium.org>
Subject: Re: (subset) [PATCH RFT v4 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792598.2912928.2659530476666190290.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:45 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 15:12:48 +0800, Chen-Yu Tsai wrote:
> This is v4 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v3:
> - Expanded drm_fb_dma_get_gem_clipped_addr() kernel-doc to explain clipping
>   and added an inline comment highlighting the clipped source coordinates
>   (Thomas)
> - Collected Reviewed-by tags on patches 1-3 and Tested-by on patch 3
>   (Thomas, Jernej)
> - Link to v3: https://lore.kernel.org/all/20261124074041.115251-1-wenst@chromium.org/
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>

