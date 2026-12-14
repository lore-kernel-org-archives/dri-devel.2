Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8D6606A32E
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K10NcMfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 060FB10F8EF;
	Mon, 14 Dec 2026 17:31:13 +0000 (UTC)
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com
 [209.85.167.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 372CC10F8EC
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:31:06 +0000 (UTC)
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c39cf38c31so2130442e87.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 09:31:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269464; cv=none;
 d=google.com; s=arc-20260327;
 b=Yh2pylkheWEhVHTkOPP2QP/pUrEhyJe6rsBeHjYAXxYuMV5e2UHhfoVHoyI/kkuEfi
 RWNjvvpZ3Huu3XTB5BvksJ1KNP3rwtG4OYhCAsE/QxmGnauT6+y/b5LaZWcaxAV/gsDt
 VLOBxg5e6jnDNqREeUKEyAgySFMCKdhiqENShqNL4GlYFsnmrNO2hC3T74AwRRRoZWwD
 gx7dRr13oX0mFVazbXYWuIO+Qcf0MkHS4qFjWn5v5QVmJaAbHjBtgxsyUYS3nUtXgEL5
 lpEbkX7YMg2V4q27qJ6Zq3q+CC28GZMz+0dANbFCSLbiStgsAaG+Tfqgqtk06NcXHwC8
 wqlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
 fh=IvlFb/7k5qKk6R8j8oEvtrfqq3f7xAcnFthTs3Maj80=;
 b=cVH3Y8sxkGF5mA3F18oj+q1tmCG1Lz3nWyI3nbKezGVOVBNkEATmmjWlq2r8oi4Kzr
 apAFSgJzzhoCkuQ9OscNRQ7HIMtXX9cF3otTFqH+dE+w+dOcQ4cWAVGSU8kLzDtmLkNS
 QLImaOzbuVm9rAX+yU7VeTC3799DPA0ffsUFjUGMn4b5bucCi0l8Z6DPJSgKWpnu6Ys9
 LnvKt6PmrAQBIgbxI/qGFNcqgWNY8IiMezynZFTmcPrA9N6txE3TPVxhhuxjYv5BBUPG
 DPgCdMiNOBAvFByg5jWaQscpxLN1PjjYAT+yXybYgTkXtGblWZRe4kRAVHxaIeMbCN+A
 sEuQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797269464; x=1797874264; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
 b=K10NcMfiVjASFB+2K2CXCH7JhwZCrq7fO/SUxY2Ewp3ZR7h9ZSXVazAGYDULrR7egx
 3rQpFfmpJ3LWhWDBhyKzgncNGEAPJ5jTNwT1NsbLGuplmLqRMVT1Ahdo9NmXHCigu45b
 vyh4oicDrL+eL1b3jp4pJ8uHixV2d9KH7docmj658gOl3JVDGHFTW+bYrQgziLnOTRtm
 Xp15WT3WVXQVM7g0POFBsJmJE3OKOgZpG44pnkgkt1YHRU/8YeLqPdN1FSh7clFfKyA9
 X0XLLaptky1Ln86unnXoQyZP9+uJ37qE/R8PRrsTcl1tYZegDhE3TVTG2vSP1B9f2l3t
 V/rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797269464; x=1797874264;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t53CrOVMqckw8R/N75/GdEq43vI8XmCxbHSnTYTH6/4=;
 b=AzJh7m3m5ye70XC+iUepU0BGhCtwmjLE4DMVICXPAkNhwAA8vuNvgcU+gW/xAFz9OX
 QTF6Ka1IYhWZFY2P0NeNBQVIZ4xVJD5kalLNxyvjSqjPm1GkPFvz1qPKhnTHADZU34En
 sIo6pHVfFuyGfMNsVS5K+/gf/i+s7lM54NScq8Kn5B1ESkbDwm5MffqKpEeLctYOcDKa
 5VaYLQ+7nSYytiNF7MJD/Y2L9q2S8hLo+14SgYDaxFXPbOH+GLuR0sqgiT5kw4JSb3Ma
 RlSx00EJMEh3Mjl6zHR8Zb9YgeB8EX50iowlApS8pYUwCj5hFAiAd99eGZpKBEY1wjEh
 AdWA==
X-Forwarded-Encrypted: i=1;
 AL+hErG7BPwZ4qyVNkQDjiyzjhpWSjcQ+0gL9YMRCqVxTYHm0r7O+T4e7DSSOZMh4Nf2ahG/nfOKe9oPLO4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHlMQrZIRY7QsyW1LJz1rvQlnf79tyvS38ChGc7mLhFkhmbALaW
 NQCjvXkzQSBLd0A5fFFrnCwqdWZq1L1yZSkuqG9vkWpl9dwtqveBRMsKGSm88N+5tnghIUVDNuR
 sgcwcR2GPzcg2J6VHWOdAoMfSgx75Veg=
X-Gm-Gg: AZFdTZewDZrHXLJb1ErWGcZu7+I3m1ASfXId9xzbuyVnY64+pVCrmols7lfG56B4G4s
 4LyEZc8gF9pAP6yLWVTgjhNo6T1hDLnNLEhVdYeBnqhOh+S0Y8/+omvHF5dIRrCs/q4A4ruB+8u
 5lTI6EyoSlyjeFEZNPHDkWfZrsY61vr0QAYnSMDblgVTEZzVzWmuezb3UR9a1QV5gvILDgrZKPt
 mg/Jcgg6Zl/E4iddJzfFvhwDuErvNaybLd09zX9Rd8Rr/jtYCo0h7Nx/Gvfis3wtRil/DTg5Ntt
 Lc5qOtuzyscTaUNEh2BYC377Q41bM5fOMRZ4zoSaUjdzAgQMdjxa0IfBhiUispHXlql1V+sWVjR
 QVzzCp7hsvWO8kCHJdrSI8NgYh59zGDNM1qgtKe/0aCOkRY28RgmuVtEI0rUlsljyq3PWFgC2+p
 vPVRWIJ+MRrQ3KoNrX0Q/jcZoLOpPvRLBDA/GXG557WQBFJw90cKKmipywI2m7weTyzzdt5AclH
 ZfDxm+dqLuV
X-Received: by 2002:a05:6512:2209:b0:5c3:7b2a:f83d with SMTP id
 2adb3069b0e04-5c5160e5301mr1798287e87.47.1797269464325; Mon, 14 Dec 2026
 09:31:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
In-Reply-To: <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 12:30:52 -0500
X-Gm-Features: Aa3M54o0ONwE41sLzf5qiCgGaqCZ4Xkref9zB3-aH_quSRdHGUI8y2-pWnOLDhA
Message-ID: <CAEdQ38HkW4TEnfGnKxacFG8jRXYp=HwwEg2wauZNShrcWrNavA@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 12:05=E2=80=AFPM Matt Turner <mattst88@gmail.com> w=
rote:
>
> amdgpu_coredump() queues the coredump worker right before
> amdgpu_device_gpu_recover() takes the reset domain lock, so the worker
> reads the IBs from VRAM while the GPU is being reset. Through the CPU
> visible aperture that reads the BAR, and writes the HDP invalidate
> register, in the middle of the reset, and through MM_INDEX/MM_DATA it
> programs registers of a GPU that is being reset. Both trip the lockdep
> assertion in amdgpu_device_skip_hw_access(), and a reset that loses
> VRAM leaves nothing worth dumping anyway.
>
> Wait for the reset to finish before reading. This has to happen before
> the reservations of the VM and the IB BOs are taken, since the reset
> can need those, so take and drop the reset domain lock first, and then
> only trylock it around the VRAM read, skipping the read if another
> reset has started since. Skip it as well if a reset lost VRAM since the
> hang, which the VRAM lost counter recorded in amdgpu_coredump() tells.
>
> Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")

Signed-off-by: Matt Turner <mattst88@gmail.com>
