Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CDB606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 05:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NvWKpGp/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50CB410E28E;
	Sat,  2 Jan 2027 05:40:44 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E1F610E28E
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 05:40:38 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso2657583f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 21:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798868436; x=1799473236; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SG93wl4mlh6gkJ4BP8hPseQuZfU/AFlLQAOpYtMRzRQ=;
 b=NvWKpGp/1xBbp3K+J2yJeRiXi/zQlnLvqTkTo9A/zwl+Il3diiWWcIJMnUj+1+BsvJ
 peiJ7fOHyy6e4sEQJAfgyzP8zzXwah7wmEvQA4zqC0XECMnasA4EnaBJ1qtPuNwUtpQv
 eEElagZ0dIP+mp2SKW6rA5pIxyEs4f3keOwwgXl7vrxjRFLJTJvzK0Qvx9tg+oZw1s6Y
 vzbMddNtCrihgF0HrXnjXD/6LLt/ssy5aWMmOa6z5/FayZ8ixGgSo2r+/2GO5g5ON/B6
 cFNSFGfrKGtN7VaECu9cTaVr5eAZ9rIupNubkRaxRdQeqDLRX97Z6oyqDkGct7FoFc0z
 Nwzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798868436; x=1799473236;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SG93wl4mlh6gkJ4BP8hPseQuZfU/AFlLQAOpYtMRzRQ=;
 b=r9JmBAQCPRHaxeNXuiNhWcEsblm/CmNyA/ymY/qWffPh9ol7o9GuMkbcUfgGLwAYoH
 CzB28yFTxv7S7aUT30Ob6x1shL6Gse6peFnN4lS8T3/shLcNov4TNITfGfPJSdOV5B9b
 6XRBlWrRohAGPxUwizGr+RwStjD/LO1OHxfwfXoVVQ5Fl1wxkS0eMvAsytt2fBwrWvWx
 UppzdpBDLytG+kG+dO1n/N5P0pu0f0QxrXFyK2BFvajEQ83Wfn3Xd8h4w/CeGz8ix8ua
 bsSdrgFmFFBAmbXzZaaIOqBTs6hmZhAthjvhz2aKwagC9Rgo+zYxkVeXBCd+UKhNGuJn
 cO9w==
X-Gm-Message-State: AB4q+uE2TvaKMe8aHVfSrz6cRuLowyrVcjjhzWRHzqttXSji+HCpkuO6
 S3WnPVnXhXVc5TiOsnsay1skBJDrwKU2Sk09LcvPQ1FT8hRHX0czVVGE
X-Gm-Gg: AZFdTZevPx/tjWYySzNMPfOG9lQKwKhXSak2lGioQOE6J1sKOmpL/Qq3Z5rnYrfV8zK
 VDzl+9+BdIJQ2ReCydLQInITavbDnOclGW6MLFcAp79/RPSBj/y/lUA66MIPS1Ya8euCi/BlSPJ
 9K51t5+5JvSSVSUHiBZiR4pawEO+Sw+qn3gSfTv+UnTEMwGS+di+6lsvuIwKZrxHJIsNnIqUcOp
 w1tdPQ9WE7g6zjyetB2deKfdlDhBfasEv3nP2ySyU7v8eBT8Jb2rxQRXrUYI31GQaTT2+3G6n6b
 zL2CZgbgtXaV6eXANh3lJFM8/N0DsvuSus4Y+EGcyrkz1Cue2KxkbFXQF/S6b9F5YnmlQmqsfJS
 1giYhL4g5zvYMQcBVu+ZdXbOZZLv9qTxM0keYCS40eZ7Sq6y1EQkn2QdUVNfbWRrYS1bD9jiWMa
 sFyjK96fN0AO9zXNpvyzppy7R1VMQIXa6y/WzhfzUm4EbfbHSZGj5FJ8PVKhF3btveb4xZSgddE
 CUEKNR6KfKtQS1PaE1jdOQBUqqoCjVuf+Kvnut/lEXr/TG6QgJYDKXynHLpXk5cWlcj12LhFCOK
 xzhJa1Y3atO4PoxNPqSRQb2Z4PvyP2dYB4o/IxtxIerBXec0ZhyollFw0cIEN98IDHve8LuxUrM
 Eslotaw==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id
 ffacd0b85a97d-4f00e1e65efmr36491782f8f.51.1798868436375; 
 Fri, 01 Jan 2027 21:40:36 -0800 (PST)
Received: from [10.227.134.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1cd030asm83642868f8f.50.2027.01.01.21.40.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 21:40:35 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Sidharth Saha <ssaha2000@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
References: <20261230-rgb565-test-v4-0-df36eee3529b@gmail.com>
Subject: Re: [PATCH v4 0/3] drm/vkms: Add KUnit tests for packed RGB format
 conversions
Message-Id: <179886843006.28972.13337924872323212732.b4-ty@b4>
Date: Sat, 02 Jan 2027 06:40:30 +0100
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 30 Dec 2026 22:32:58 -0700, Sidharth Saha wrote:
> This series adds KUnit tests for the packed RGB pixel format conversions
> touched by Matheus's series "drm/vkms: support more formats and fix
> RGB565 regression", now in drm-misc-next as 13d8b253a899..9d3951739d71.
> 
> The RGB565 writeback rounding restored by 13d8b253a899 ("drm/vkms: make
> argb_u16_to_RGB565 round resulting values") was lost once before in a
> refactor. These tests are meant to keep it, and the new RGB332, BGR233
> and BGR565 conversions, from regressing.
> 
> [...]

Applied, thanks!

[1/3] drm/vkms: Add KUnit tests for packed RGB writeback conversions
      commit: 5ff62ad7544108622c7cee45e0364552426a591e
[2/3] drm/vkms: Add KUnit tests for RGB332 and BGR233 read conversions
      commit: a1b5a33f49f6ee708333f5f254845b8e07bb4bb9
[3/3] drm/vkms: Add KUnit tests for RGB565 and BGR565 read conversions
      commit: 623099c857fa418013d8f56a6e349d217d8892bd

Best regards,
-- 
Oarora Etimis <oaroraetimis@gmail.com>

