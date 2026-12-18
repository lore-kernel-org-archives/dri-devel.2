Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AA6606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JSiHK7rX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 77F2C10E68C;
	Sun, 20 Dec 2026 11:04:23 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3174911387E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:11:09 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so1339383a91.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797621069; x=1798225869;
 darn=lists.freedesktop.org; 
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WOrREr6oKKNct44oalpNbldyhF449SSlSAjTjsNM6Io=;
 b=JSiHK7rXvkYTTqaXt6dlyx471cLICAy6QS9VF4+KnzGY5b8FG31BAlh+59Ysev6gKp
 nhfueHWmToZZVpyulXppMLiMSC1AwL7bhhFPijhYNJY1cTHEwCD/7biS9lipJOV5PkAX
 iP2BhP8Tvz84vig/ueybXDyRBdj3dkWYGhAO03vi1KTsxssEob/7Y7R2i8MEsel7IdUB
 PWUyze+zXxjP/fLlM8QZObGegVdKNdF9hsH1vu3e+IzMZTy7fSG+LtHTkvyytTuZO+RV
 N73tT/3OxeFD2hDWqKHucJZLY5F4LOd8FgrWnQ1NG6drRRD4vZaDMZTosOtV/10zvywp
 +9Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621069; x=1798225869;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WOrREr6oKKNct44oalpNbldyhF449SSlSAjTjsNM6Io=;
 b=q6a6SMEOfoR178qCDAai/hZrvgoDQcwp/aUpxcz7g+7ctoBAUEyhVIftvhS/vzRDps
 HSNGPdnyJfhQ1y5ZcRoIzSRo2GByyCxuWvoTAxD0su47S6y7ByR7oxUZX9IRxOgZRnOt
 dbPmTuJMQ3JQOXOfDuqTfcfeP9O+msbqgKUIIcciofT/A03n3b6QRjtj8nV2zpZ917W6
 0KNDUzpGQbXXyZ1S5q4wVgGAiYEUJ4ekQP6M/n3MXWUS27yx66CCRWC47L2B/HwjpQ5r
 QVndWYrslC54Y0Fo8dLqZ1SJVO4gGMWZqGFpM+3km1zdheTn3US3aMo4pCs/RuJjQMBg
 gkqg==
X-Forwarded-Encrypted: i=1;
 AL+hErEDqNpXv/GTKnfDVZR0K4p6X80F1ns15G+O5v0thNsXqvuHi+pX8k1DFRFK5/TTW+5C0mIylYqnFQM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHkvkp5y/Pnj4wHH9V4vYLsri0qlprhI0olLeQx6TTqNcjagDhf
 d9ladEtu7zvZh89q3onO/a8acv4FnQclofjNYjJygK5OUNk332yXBMT2347Hk09NlEg=
X-Gm-Gg: AZFdTZf9d9bXZUR/ai5k3zpJig7HtXUFdUed0Jv2NG/InFxkmKkWLRO4N2S58xTHlLY
 xK/V5/EuTPVsam7ueksURxfNZHnVuprrO3tH/MhU695IOumgyHFJnzKvs+8WGORQZOeC6VKj40c
 +7H4kDIlD2J+/lcmP9PA5QuuYKN+VWwGD1a12Cb1fnjMos0fmIm+bH4+diFtBDCoStTt0pE1ZQv
 2OvoEhN1EpSABjM2dB91sYMmyRdQZ5OgWCL0d0wXbC6zQG4tMBQitvSJlDAzOVJpVsN4XvExH2S
 bbg16nQHgguZApptBPkuxuYrJVyykzCiIZzR8emx2JKjzleKSOKHk2gzTIpQmnO9vYE+x+/62ik
 wvGZa83iQXxO7p9nUreHNu+HMH4JJOFkOs2qlo86tapCe41dYNdAzaMpQHjg5payU+9gXjFmDV6
 kQKUObhQ4KZinwrm7Nxxz0IOP76RM1CgWfH7ax6Xkem06Pd9s50lpjt8PVVntA4yL3vIn/kczfn
 pIdVXtqil+/vHLHNQYCYr+4ykuFBRy23TfT8LguGpCKBZPws25+AaQRcTeg1AQGIomAqSKq7edc
 fF/2B4Ur2wWwnjIlckRiRDu9wkJ1HOu1/kXM/YoO0znnOcDp
X-Received: by 2002:a17:90b:1d05:b0:3b8:ba9b:d4ce with SMTP id
 98e67ed59e1d1-3b98f6e5511mr2090267a91.58.1797621069281; 
 Fri, 18 Dec 2026 11:11:09 -0800 (PST)
Received: from localhost ([71.212.200.170])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-3b9893a2793sm3300055a91.1.2026.12.18.11.11.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 11:11:08 -0800 (PST)
From: Kevin Hilman (TI) <khilman@baylibre.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Neil Armstrong <neil.armstrong@linaro.org>, Benoit Parrot <bparrot@ti.com>
Cc: Andreas Kemnade <andreas@kemnade.info>, dri-devel@lists.freedesktop.org,
 linux-omap@vger.kernel.org
Subject: Re: [PATCH v2] drm/omap: reassign hw overlays left stale by
 suspend/resume
In-Reply-To: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
References: <20261218-omapdrm-overlay-resume-v2-1-5a2ed1d7f3da@baylibre.com>
Date: Fri, 18 Dec 2026 11:11:08 -0800
Message-ID: <7h4icajtf7.fsf@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026, "Kevin Hilman (TI)" <khilman@baylibre.com> wrote:
> drm_atomic_helper_suspend() saves the plane, CRTC and connector states,
> but not omapdrm's global state.  Suspend's disable commit releases the
> planes' hw overlays from the global overlay map; resume restores the
> saved plane states, which still point at those overlays, and
> omap_plane_atomic_check() keeps them since nothing seems to have
> changed.  The map now says the overlays are free while planes use them,
> and the next suspend warns when it releases them again:
>
>   WARNING: drivers/gpu/drm/omapdrm/omap_overlay.c:123 at omap_plane_atomic_check+0x3c4/0x470 [omapdrm]
>
> Drop the hw overlays from the saved plane states before resuming, so
> that the resume commit assigns overlays to the visible planes again.
>
> Fixes: 2e54ff0e5430 ("drm/omap: dynamically assign hw overlays to planes")
> Reported-by: Andreas Kemnade <andreas@kemnade.info>
> Closes: https://lore.kernel.org/r/20261111224015.2003c9ba@kemnade.info

Oops, I forgot:

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
