Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4B9606A329
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1ySq+3f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FF0510E598;
	Wed,  2 Dec 2026 12:40:07 +0000 (UTC)
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A63C310E598
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:40:01 +0000 (UTC)
Received: by mail-pj2-f4.google.com with SMTP id
 98e67ed59e1d1-3b497279c25so4660740a91.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 04:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796215201; x=1796820001; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
 b=m1ySq+3fnX6+5nYgiGFjhQn1yFMaYaZSVkMpqUKG5IeIjXngJDLbEMUatYVxMV3qkL
 HV01/aMnm03sve1vY1B9yvTtS+Rl1ScBeh+MggZr9QT03jeFEcRLBiIcxJKN9xUguaDn
 VkoJN/Y/5H9pYdnmTWLhvD5GGR9UAqIkTGntURn/cktRbLlR6LDgu+bgYHA/6N0VfvUk
 XrkQC08c3kHHcGLn6kMTApKiGhYuwvpPAeCGxbxvmGXzzwMgS8M1AUPjjjrXc3yAr8li
 Iei7f4Nt81NKtLXYkMZUwcSAcCA3+SFcbqvZjeTbIf8Cp9q2uBm3ibu8KR/b/XbMqiaZ
 2L7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796215201; x=1796820001;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pirtp2n4oCZtP2NLZmz8AVk33Ab4TMLwHiVBU0sYrrA=;
 b=iTjjRNvihqCY9/uUT0/tggyKXdWjXDagjm4fIRqQhKHqmYRPdfcif5xTDT1rP6e+Uo
 QZ3dQx9ZzXb87vHSdpnn6B9v/NUA633obraEjqEkxysEGStjYJNqVk9FNtT8pb2AQHO4
 2YMdPBhWZbrZbDs7lF8ixOphrpKUXIOU7xB73V3RLMqg/X7m3xMFStnm1NxqaoI9AtTs
 5Nq0h4hIAK8DHJpCJZtXe41SVi359PMdSzoWd10Af4QMmL0nFoEMo+LmidxZJcvQzuvy
 eg+RsX4GvnR8hfkXz0psNPqiRVCyN1H1cvJ/odeKWdRa+PfWsXMKaVYRX18CcBr6dlNM
 LWYA==
X-Forwarded-Encrypted: i=1;
 AL+hErGTXIXGlUP/fNCV17wKn8dGEGGph/1pMl3WdzquKKwB2qMjlExnyMZVmU0SYrJrOCtkVMEn8PoYwi0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9IUg8h5mc8qagEGhKmallHnP+3/8x/XT8/yv8bMfyjwMLJKdji
 JSN2QwnMkRM2/GjWd0oI9feZFYxOckIUTZsOFFydU+/Vhgkf5M+hgG4q
X-Gm-Gg: AZFdTZe81jg1hU3Dm/STSIZBXkB/O47PnGZBKA9cbTmiX7GWLWvlkZjI+88jHjBdr2Z
 WBATwKyy3IbAONK/nAtEHR/bytCZ2kevwNzJdwr/REz4+6qf/801WoCeg0+Zcxn/gbvCksWJl+z
 Qe8LK0DNcKSJ5FqHkxLdgMzdt9KNNGREV0nhUjwqXftFrOcoNpJ9WudAhXwtfxUdVCdaHf/3G9r
 QKbYtEE7QlXRhkYWCwQjW5Zs13RYDQdMLVA+dj3z7HePzf5g5+ht/0fLbjcUSqjDTicVBxYYhWJ
 m1P79kOGeUin3ocm9PAmoXPM5XA59jKutEhC6/5ODE3UHaLux6WnLBVKXdlmjgviyKFvUehEnKu
 dGCJLg3v2FQYHSFF3/+g109SKH4oMh0qDfq1GVMpRJnEu5x8CVoMCFkfGZVWKjHUrGsnlgDp2gE
 eblA+EYOsUkTxhdAOgke9hswA9d7lr2tiaZ/YM6XOYRgxfosuBWiQgwzb90L5PuACt93vElgrRy
 WDrz6FB1PldibWsQCRIzMrHO6dRIunjP8bLfG3cAY6h1n70rt+kZeULRCvlF1ARQ3jGkDYh2B8c
 lzCGvZtjVApGXw83JgQwtA/vThAgnLkNKDY=
X-Received: by 2002:a17:90b:4c0b:b0:3b0:a38a:6715 with SMTP id
 98e67ed59e1d1-3b41c95dd5emr43192692a91.59.1796215201165; 
 Wed, 02 Dec 2026 04:40:01 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405ecbd0bsm65548156a91.15.2026.12.02.04.40.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 04:40:00 -0800 (PST)
Date: Wed, 02 Dec 2026 20:39:56 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, sashiko-reviews@lists.linux.dev,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 09/16] drm/spacemit: add Saturn DPU KMS pipeline
Message-ID: <e2c0b2c3-ee2a-44d6-ae2d-7e41beaee6d4@gmail.com>
In-Reply-To: <sashiko-outbox-239612@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-9-ce6cf7988202@gmail.com>
 <sashiko-outbox-239612@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Sun, 29 Nov 2026 12:54:45 +0000, sashiko-bot@kernel.org wrote:
[...]
> > +	ret = drm_mode_config_create_initial_state(drm);
[...]
> > +	ret = drm_vblank_init(drm, drm->mode_config.num_crtc);

[...]
> [Severity: High]
> Does calling drm_mode_config_create_initial_state() before
> drm_vblank_init() leave vblank enabled on the initially disabled CRTC and
> allow spacemit_crtc_enable_vblank() to race with runtime PM?

[...]

In v2 you suggested calling drm_vblank_init() after the mode config
reset [1], and v4 still has that order.

Although the race Sashiko describes won't happen, I checked the code
and this order does skip drm_crtc_vblank_reset(): the reset runs only
if drm_dev_has_vblank(), which is false until drm_vblank_init() is
called.

So before the first modeset, a vblank wait reaches the driver's
enable_vblank(), and only a check in the driver rejects it. With
drm_vblank_init() first, the core rejects it.

I tend to agree with Sashiko and swap the two calls in v5. What do you
think?

[1] https://lore.kernel.org/dri-devel/f0b2beb9-d0ad-4870-812a-fef530a964c3@suse.de/

Cody
