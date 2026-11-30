Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D052C606A32C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LAD6+Yna
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36D5C10ED8B;
	Mon, 30 Nov 2026 08:38:52 +0000 (UTC)
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com
 [209.85.215.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BB9A10ED8A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:38:46 +0000 (UTC)
Received: by mail-pg1-f178.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so6231646a12.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796027925; x=1796632725;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
 b=LAD6+YnafOoeS30eTqptxwfkzexQnDfqk4sB8Gvb/HJoWgSE4avHxnTCBRabCaHzHI
 dlGwXJzSXRaIWfNYkflHpYMbYk0ml/C306KPGLJYVbflbvOX55cwuGWda1AWgtP3sN8B
 w6DxLkSYas/OgLXu8vbtE6ZrXyAqWs3rj1ThU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027925; x=1796632725;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M3wmQX6W3ggklxeQaCZJI+Vm2y+X3346jIWkmnUtM7A=;
 b=wzp4k987byiPH3eEo9tbsHBgc1WPu5dwkxv0X6RyjAmZGeTpWOG1Ew2Crxr1t4aJHm
 gQId02TOpwPHKGbjZuALxknNfDmMzMOHiqwBzE8vMN6uJyke8NKtEmvIgH0bx46f04zE
 AyxZ4sKXF+HmGtElOxLww6JA/5rVpDX0BvCIjjbnC8/Ai3WlMiPfmf6nhwf2QoxUO8gp
 Akl9KGgQy5HtwsFjhWXiR3SjwFm4qfCKciD0TdQ1pfaHyMrRIoqveVCshNsICZDjQCO3
 V6vTKx+aPPsbSEAqKMymn1RBz7oqZXEpu8lXzI0FZFFGcxflLiZBDAXxvxHA20Hemyww
 93+w==
X-Forwarded-Encrypted: i=1;
 AL+hErFMkXBj9c5pGorCZJm2yMKzwXxr6tNGZ/fVXGnByfVjyQaJmnJurS8kYNacZtiqxO1B0UsY/CHrlLs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8PydGlTnz+4OGAjpgr3+qN4PZ2g2NMOqN8Pmajp137J14V6KIn
 KhFRWJSllSN/NtxJ9NE0h+oJUmDYqizRSYk8xRsTQ0lTr97ArQdWWs3BIGNAWvO5HQ==
X-Gm-Gg: AZFdTZdYrW1SfmrAD2rRDPma+AwmEpEajZIqnrCbkYMohZo2lu30Fab4K30fxrJTA/J
 M9zh17axAmCFAPtajcgJ/rlKfxuExuJriBPg64yZSTt5k4iGgQ1l9fpYe5u2xZQ3HGd11kStO2i
 3eeqmdq7refXCrarIRgGWSufkp8HLj8WpJaVU6djFPkrLm01PBLnbRBgM98j7BA0IZMKv4w0CV7
 PKoWPB1jKJoM5cS9UZpkeHISqIle46XZqejlvstlXMFSfeN/sou6eJi9Opec45/pUwrxRJdgEG8
 ccvQ0R++jATFHqdrOR8p4ctmxYlRU2+PzWGxqmKqNEKChWkUbpuICSipCCgvVCbYb/BeMXJiJGf
 bj3RhOw0YAQ6sLk3m23O8Vx3XZ9Ay8IgqZKgUGeoqsNsCUIiIbPTp/i1Cvao1VFbe3riAiLYECY
 XEqhZuf3gNhnRNUqw9aDB9hlLQ5d64p1WxdhkE0aW6S/CqZx7v2o9uKWZDR1WEBAYsvxoMXDiHA
 DuZQPiKua5mzDgXMP3jWHIrtg0yL4OK6JQ1RsQLh1+vSrmeuvwtNbVmqR4peVaUdEWdCBqOxO9i
 Lrcqq6LBt1n8YtRviuirOZHWQfPfAHTShtoILeoiWSPX8d/5S92WsUGxSRc=
X-Received: by 2002:a17:90a:ec88:b0:3b4:127a:2bb9 with SMTP id
 98e67ed59e1d1-3b41c8d9275mr32150891a91.13.1796027925630; 
 Mon, 30 Nov 2026 00:38:45 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:243f:5342:2e7:954e])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-cde6cfebdbasm17436353a12.13.2026.11.30.00.38.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:38:45 -0800 (PST)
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
In-Reply-To: <20260916033327.3054126-1-wenst@chromium.org>
References: <20260916033327.3054126-1-wenst@chromium.org>
Subject: Re: [PATCH RFT v2 0/5] drm: Add and use
 drm_fb_dma_get_gem_clipped_addr() helper
Message-Id: <179602792025.2912928.9665601046842881869.b4-ty@chromium.org>
Date: Mon, 30 Nov 2026 16:38:40 +0800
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

On Wed, 16 Sep 2026 11:33:21 +0800, Chen-Yu Tsai wrote:
> This is v2 of my drm_fb_dma_get_gem_clipped_addr() series.
> 
> Changes since v1:
> - Add and use new drm_framebuffer_get_block_offset() helper (Thomas)
> 
> 
> This series adds a helper to retrieve the buffer starting address of a
> "clipped" framebuffer. This contrasts with drm_fb_dma_get_gem_addr(),
> which gives the address of the full buffer.
> 
> [...]

Applied to drm-misc-next in drm-misc, thanks!

[1/5] drm: Split framebuffer pixel offset calculation from drm_fb_dma_get_gem_addr()
      commit: cb35769bb8a68c360f4d4be4055410f44321066e
[2/5] drm/fb-dma-helper: Add drm_fb_dma_get_gem_clipped_addr()
      commit: bd97c3c02f8255ae8fa8383228da8804240bfa2e
[3/5] drm/sun4i: layers: Fix VI buffer address for clipped offsets
      commit: a3146757147e62a0385ec22d3b9006a46f9d888a
[4/5] drm/imx/dc: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)
[5/5] drm/imx/dcss: plane: Switch to drm_fb_dma_get_gem_clipped_addr()
      (no commit info)

Best regards,
-- 
Chen-Yu Tsai <wenst@chromium.org>

