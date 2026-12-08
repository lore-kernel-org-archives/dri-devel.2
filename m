Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B9C606A33C
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 16:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JOO1+lse
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A16210E7C4;
	Tue,  8 Dec 2026 16:38:26 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E9F210FD18
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 16:38:20 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb6c7b6dbdso48202895e9.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 08:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796747898; x=1797352698; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9sX7yX37fWDOFvfn55P/CPjjg2xOI7cIh0MU2sOdBHk=;
 b=JOO1+lseMmS6UrzsXXFBZJ9vDneRPrP9daL2hAwBdSLcFMo3w2FvX7tmykYzKQC89U
 n8Qno5uWggSLP0jZN1wYgzOy/RbS+P1C25fXGo+mNn5KbpVyr1i7MysG9VXD9KRiijWM
 31/Gt5L+TFhCOx8UksMrpEUImgCaupPtfDfwMxiJ4+I4P6MkhXa5oQzeYIb2+67NPl3R
 R9M/K2+vqHxBLk+lnPbIUkUPWbRnY/ShKQ1OQ+S/L31aApNKGaRaXMGSz3VQWeNMcCbP
 Yra6Ac5fO24MHOxic7WSu2fuwTIUkOUwG2RhCqHOKqCnU+KGXCUn+UprhWgEJP7F/JdF
 Owfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747898; x=1797352698;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9sX7yX37fWDOFvfn55P/CPjjg2xOI7cIh0MU2sOdBHk=;
 b=C8AQuUkLDXQ6dNJUzOnBzDcCAi9lLo2P5wP+eqg1mQOh3FqAYRGi7/w3Lhowa1/aFy
 CJEmCxXDBmpj0ZoaRdIc/mKwI4bsrCG6hUfijoaoFHSIkn6veH39gaV9c7h6ocQEos2H
 pDkWpYm6UN53am1mefWLIo2ZNa43stWql2kidN33bJPy2fQSCmAv2AkRjazhawh+zgAV
 W5oS32S3TrkLMYzvEifAMdTRSQhCceZEVXIa1CnKMoGG0R+IZr2aVANullH+qYrVU+gm
 h0TA/WLByIV3A6nAf4vsYXO4OwIu6yktVtRMwJcLrCiLOOl9uoW4lhC1tkgREWF+fh10
 QrRA==
X-Gm-Message-State: APuU4Z/FBOGlLoc9onPK7W65Zy6r3rDMYffzvrrEJ+Qa1tQc8Ydxs94/
 60daYTRlryecWVS9dLHXPsHS+4Bh0W4RgGP8Yw5yU50BluZGfQ1IQBLzB9D4E2YHNRo=
X-Gm-Gg: AZFdTZfFrv7V9aylNT8jiszi36ZESrIriYfMa5Pvu71vopPzpO9w+hFvEWHplchFvWl
 PW08HlSvuKuEirhF637XXcpsXxqCnYxVdtAd5dijxCbQm7Lk9IA//Px5c6nQVif4SEExJwJ++m2
 G9pB6s0bp/v+Lwle45+IeEf/FjPJFx05wZvnqKS7hctE+efglg5+cUGX+IMvA6g2ctuttxMmv5T
 KUeh2JI6neQ4aQScLEBERG8E3w33/ck56pPyUqIhh1Bl+RsgUon8plRgTV1vKfpjNAyDnKPIo02
 9BX6oMLstsH2SW3Bt2/pvEWk14D+it4joWiBquI/6246ssF3H0LlVyIVRREq0HqG20Vu90KLT//
 LPnNWko+c7sGGKNPXvBMt/3XMdQKvezC7AVwue732+8HVQN6cuoINIV48VClUypNjW48gfvkvwA
 V73kAIp3dpiflIV7cXx2gC2pC+ZK89RccmS/0eCOU0prrOkYl+guHirKl2yOzw2sThpRF7OLv0G
 Bumm0VbTzfECJFTKRDdkXh7IprgI0FdYrInL3oZQNHjnU1AQhRxAiTaSMfEtNBFGHUC32bYBq6v
 vPqeBocfN5iDzjuwHVV/dMcsvZha+6DxT9lEOyklbXPGT7Li/6A=
X-Received: by 2002:a05:600c:8484:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bbeb6030b4mr311910985e9.0.1796747898185; 
 Tue, 08 Dec 2026 08:38:18 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06bd2e70sm82805995e9.8.2026.12.08.08.38.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 08:38:17 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
Message-Id: <179674789747.2690485.14154802167031861824.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:38:17 +0100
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 03 Dec 2026 20:21:46 +0100, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
> (1000,600) was checked against a border drawn by the primary plane.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/9] drm/meson: honor framebuffer offsets for the primary plane
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/73a6f441e946b586dbe9862896f5575ddcf601f5
[2/9] drm/meson: isolate primary plane scaler setup
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/929ee42f26ced226416456e10e649759e687d577
[3/9] drm/meson: keep RGB scanout state per OSD
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f73d19c83a67eda148846c75814fcaa28256a80e
[4/9] drm/meson: parameterize the G12A OSD color matrix setup
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bbca4ffeaa05994d1091c7970125dd0d2a2c07b9
[5/9] drm/meson: handle primary plane zpos allocation failure
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3e6d94ed89f061eb589d862bf417019c5611082
[6/9] drm/meson: select RGB plane registers by OSD index
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/81033b5f59b47d7f57a1c6a7b62d76f3edeaf3c0
[7/9] drm/meson: serialize OSD state updates with the IRQ
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/28eb538a479aa18706aa7e773a143615c934dce8
[8/9] drm/meson: clear pending primary updates while disabled
      (no commit info)
[9/9] drm/meson: add a linear RGB overlay on G12A OSD2
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1fc19b0580073a577dd996939b57365958ce7354

-- 
Neil

