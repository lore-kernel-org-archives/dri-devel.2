Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841CE606A33C
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DxVa+vH+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3E5D113A18;
	Fri, 18 Dec 2026 19:18:20 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57F9F1139FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:18:09 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-55e717f7c9fso24803901cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621488; cv=none;
 d=google.com; s=arc-20260327;
 b=judddWevsbXFJXhIgcYDkiTZgAbTLqY71iY0TlJ6uGH66QZ4Y3ecXhW3HU7coHEm6m
 sx12nMCOSKWLi00dB+wJa+prnqOlgnHXWNSkrImLpDvj7jBPoPAM6lcJez2E7eiXZMYw
 dpjKcWJqhoByQyFXVpmMitATGd7D+hr2iIiA12e7UsktOBzzBZC2C53vqYWsRf/+QPVr
 5zppK0DBvq0F8/uWel4y1gqIC0e4wFItpGjJjC4+zV30P25FdRhss7J8o3vPmdSYibbA
 MKtnMZgLZPaX86OlW36y5zVGTGMjEcDWnP5tM8yay1dOx6hNvGPw00GBk0tlLziwGrT/
 /csw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
 fh=Hl6/Q6xEiV+uXhX+eCZyQ47GrvC3PaGehrEGPj9sri0=;
 b=FFgVjmTXxD7F9Bg23Mut1e5XPgBGXaOgnMYbGEGLF7XPA9z2mwraauP+5ZyWL7+xC3
 XjnpgONngHeUNISbqhUjWuskj8y+twW4JKb980ZqQ3vx0cd/3QKLHdAxzEFlRUIUSZWo
 NYwQ7wQmrAmAj2n1JtattYQkMQ9lQKTHd5vwhfwDFH5MxBIdY5zgp4r5lQ+LAhL7EU71
 LBy7wkZFsKfy5GmlmGO3bh0zYKnrlibj4byPWMQtzrHvxQ87Lj8jtanSBeFvxm02pdp5
 GUKJg7tuB0RO4akvkTVdO5Fk/J23KEESOjK5l/0+xA/vw8l23CfD2RNB7H/Rpcdlb/zr
 2pXg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621488; x=1798226288;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
 b=DxVa+vH+y5A/vE9kZdtnndfkOQWdpjzNQ3gksB9YzbcS7j9WqLPvkS7yX4DEEEeRjf
 NhMuJBdQJtXKqGIu1d8FtbL1Vtu0wJr8QoEFMnscmOduusPPUvmVwoYcfCs+q5XenD3k
 JohAVeRw+q+gycyhU6s4TzyMVcFQdllq0oNSnnM4ZIK/Ci4XvmmVkq0MsL6tUd7CASn7
 opR44s4m2jd42610ZOK0FI6aN7Rvvcz0jOQeSiJTmyTisUwjN/7fe9jyouuDje1H4uwc
 GAtu72zF2o1Qad1SHDpjtp+bNHGMZY0d/avQ5XeNG99GlGjZqoyWX0qcRCKk3qDw8b4Q
 LoWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621488; x=1798226288;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1bFO4DlJWvQszgS9dBPnXdagYG/ma4bNwLO2ZYgOgqg=;
 b=Fksm8b2xZFwod62XZ7npH5Wy9tn//EgxLq/rGVLnl5IBUe9bGOIFosd5V007vdHBES
 Adq31egb4Bq3bGMXX5+0kvJExLBlzyWmG0UWWYzMXSNb7QfX/UQ/aFP8BozscZ8IJihN
 ZvgsPLTvuNk/aqqJKx9M3CgG85mnBj8RZV967khrkMeIuvlyMm+Z95S0SI1Te27x8EjB
 yMc210SSOwqa24hkixB6keUCoeX/AcG8eWu8EnIcBB6vNl/X5PqaKqzegL1mP1vkweVJ
 3ox+8K8Qz+CidnOw2SqfQLIHLeiO3L8dBCvCTv8f0BIR5QSh+PcBCFQCe65FnNySF6fL
 rASw==
X-Forwarded-Encrypted: i=1;
 AL+hErFCid30u1SSjfgDCkXj6WYCPPPuLtlhnYamzg/8+9CbTyU3QCtbMd2DwBy/feNuDDE6U993B4xNZP0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFm/pcFAmWkgJavJIbs8KTLklNEiqCUcE4wEfyd05r9pGdWwn4m
 Jz1w3Gdscx5pdY2LBVAkaPY9nfYclPLwR9PmwVPSZ+gxYt1+KWEx0xF8bM3RLBDlqNjlV4JDigk
 yUCA/ID+Uy72fSm8LY11/WiNRCFE0JDv35j5iPsyj
X-Gm-Gg: AZFdTZe0JBm+WPITyvkaYclU7HsaA94fr5K/gx/YmQrTC8eMO6w5gZTxK0kOyXWYjeY
 UmD+q92OtHZuoU+E6KyOk8RNBGo8xWD1vh0MQNSaeD2lhB6eFau9pdnih5SnP4okWAh5LtxN9Jh
 nv084cso15J7oJXOvGx/gNoYjab6VSQVIh2RZ7JnWs/DyCpJ8p4BkNYjpVtlKQ8Semn2ORjc5tb
 63YqOsCspR2HV+cEdr1WiGaUBqUH4QxybXLwgf/x5Cza6bwa5sy3cP84pb5GflYXR85NH1yhUdS
 0Vk89NKl7zNz9UTL5w9E2tsYd8DjbgSc1WZ9rnN7mF7AUHsSTgoak4cg7FXNl0u2hWQz/PAp2Co
 zCJq4aJja17D9WH5NUHFdJ2JOM12hTGMq7SGpuIFcHuryP/yr9sjsAObNmjAL0T9ftWMANr4cm5
 yt4/cQVJwtiw==
X-Received: by 2002:a05:622a:1ba6:b0:560:3641:fbd7 with SMTP id
 d75a77b69052e-56050abba69mr103719921cf.30.1797621487465; Fri, 18 Dec 2026
 11:18:07 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:06 -0800
In-Reply-To: <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-28-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:18:06 -0800
X-Gm-Features: Aa3M54pplDKqDpHFZ_W6GZ4_TaxggFV2fwB1xPhgYbJeNLt_sIKGn4dOpupn4BA
Message-ID: <CAC0gqY6oVsvJHng65T5jZe14JbALWcYAjf5xUFSnu6zzpP1Ucw@mail.gmail.com>
Subject: Re: [PATCH v8 28/42] drm/vkms: Introduce back pointer to connector
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:17 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +	cfg = vkms_connector->cfg;
> +	if (cfg) {
> +		cfg = vkms_config_connector_get(cfg);
> +		scoped_guard(mutex, &cfg->config->lock)
> +			status = vkms_config_connector_get_status(cfg);
> +		vkms_config_connector_put(cfg);
>  	}

Minor point: vkms_connector already holds its own reference on `cfg` for
the connector's lifetime (dropped in vkms_connector_static_cfg_release()),
so taking an extra get/put inside detect() is redundant.

More broadly, with the snapshot-at-enable model from the cover letter,
vkms_connector can store its own `status` copy protected by
mode_config.mutex (which drm_mode_getconnector() already holds across
detect()), eliminating the need for `vkms_connector->cfg` and config->lock
here.

Thanks,
Mark
