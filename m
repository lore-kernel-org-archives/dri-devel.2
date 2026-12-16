Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D2D606A322
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sSmuz7mb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C17E111291D;
	Wed, 16 Dec 2026 13:57:33 +0000 (UTC)
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com
 [74.125.224.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2CA510E28A
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:57:27 +0000 (UTC)
Received: by mail-yx1-f51.google.com with SMTP id
 956f58d0204a3-67dae7d3f7dso1819326d50.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:57:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797429447; cv=none;
 d=google.com; s=arc-20260327;
 b=ZqKVVwcd7ZhG5khKFwE7FEILzf/3rVnqpW7IADXRhgQ0IvnYq6PRUtEoma1B8ky3Ft
 C57rzVG3OlGeZrS49+vbOHSj9/Jd40DMJrtI2K6Ze+a+MHbR3NtUfsa5WGjAkq52dqMu
 6TmXrMnYRrpiGKGzkUFU8Kd13qsQphnaE+DqDCqL665FzD/4JSr+ulnYDV4ZXsLGCEyq
 c/59xmtK2kSsyIDaCIBUSKRfFQAhx/8xv7TQYCoxY3a1dZbkywgDCW9V0rsyJ00+1Sng
 5JqXugACa+fp4WBmBE3IPZdRWLoCfFE3YTyHLTubErIeWBPFA3UsAKS9dL+BM1feCNEj
 /Cpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
 fh=4XuLcyZe2D7tkAO615x0dAV0pdpz0xB1fbuKzZaOu4s=;
 b=ZlfEteeMXyoKNS1KS+Dr2SD5EfxTpZG+FdusZQf7wzbarANa8sM0wvgyrs5kM+ri4B
 fr96dJPJWsSCYx2V4vmGKLoTCrpgTMo9UbbBGSa2xUtwXal0Dg76GGB5+VI2R+Hl1MWv
 8IePoaSiG/dSs89f+fFEnbzxHA3U73ABr6jDIvbS9l0UvjLocDp6oylqU/uFXuWnZgBb
 spPHOUGy/GnWv0W72DftWcRrc/09MnWUdGDmdJuw6YPO5pKXHfSruJ18ZpZuXDQrCvB/
 WcPbwtRTj6R2mzhff/UOOJPtFw3nW0egiTotyQ1abzhz5YYAGj6Vmc/iQ+dN35FdaCYW
 mxkw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797429447; x=1798034247; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
 b=sSmuz7mbzU8BFm0DyhjE3fgftP4tjt29lW9WjsskMsLXHfcnBovaInu+Jt3u6R0vnK
 6vIUYA/rGxC+JRcxD0i6ZsXSHyFRP/auyd/+5Cyl14v0pe5dvjJRbjffpF3Sn3ABKuw/
 XA5WoEoI1bs1POSQMsufYkIbFJ71jiz+r53MpboOWqrOlTLuVm6JvE3HnHxAaWU0mBqQ
 WIjQ+S+XVDBq8ZPhbseJFzoFbqiN99hY/n1EQzWhW92diIl0H+Fo5YdWKChCiQYPSM28
 6uSGtfVZRiPzF+jT2vftbUoQ8DhncwUbTkYTiO+U/lBvH7pXY5PIb7Jbf3lopYhXDR27
 wByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797429447; x=1798034247;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LWqn8PBZH88mpZOCJBRq6V2xFGZjuv5QqkB05SrlRM4=;
 b=GcNlBHzEfB0y9VkONOLY8DBf4Jo32rAhfccAFnB4tE7GfbKjnCQjslGLYr8/ad2e3I
 RmOu+vdMeKTmGxdP344WFFeSZo9N6/1yYOKNHwXJbptbRhqeHStG13jeFkA02QPGstx5
 6j8Rk9L8G/kDtWPxuvAI6yM9A9cgyOL+YSYoxNUWDKd9pD/a6syMmyn6NKdPE5L355+r
 rC+iHE8Q1be13Ns5/oa1nKelppcVqhnhOqAgbZGC0232fyqfSEIto6f1unukac2OTkqe
 aIsO45Y9AIhtX7FMpmupH41DxHyTO22/g+gFIdBU/VOOKBuK4x617mepeWD/7AYtlMqD
 Fjag==
X-Forwarded-Encrypted: i=1;
 AL+hErHsVdllfHW/grQP6EygxTCQdYDEM8bCIeUVzPaXqRqK4a2TaJMJ+rh/BQDExXOAZAAqlMR3vvOIso8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG63lqOhe22oRgjsE1hLc8M/g/PCMv/8/pZklXQfVMyucRHTqe8
 KLQMeIlH5AGpO4vf2nSpVieE06j8apOKN3Wz+ze/6OeIM3GslZODDj1hNiNGm73vOP6/o1xL/z2
 Ch310Speba+2Vfkh/sacTaRncMhTJvgM=
X-Gm-Gg: AZFdTZdYtR/nw+RRX/XaAYW3X9byMWVHL7mWMt3c1Lgjdy/RUCfe+6w66a6WOOYa9ge
 2gBH0svhGU2LbXOCji1Q+FpRrzWgXYiRPOFoWALdNmau9+0eAOrrb8PEAtkp9XrxpRiXotTtQNJ
 gTEZ68AypAgGhmN7Rw9WeuTphQXNqTlwgbMgkKXoIVL4HkNf+OHRvNGddB26x6aIhgz/tj2YMfw
 FeQGkDvIDxtJLkAKGMNrTm03uOWybBPNqlCAGhVOOkTb7iSxoGgO68ySaRQlFxW+UN0xElmNnuV
 gP8dh5TduBqA/QrDILUhfd4Hjq5rqeYzYLZbrjx4WjnS356Z5oCvRzG9UIevsnJnRnXb5fP5hq0
 F0tcUgOA9d64csAInRwlfuJKUf2BgDmDk6e3niUaephuGwdADSmDk/2SLpmOy8Jpmbssxt6OaL+
 rChSBcPSQq9AxNOfpBohzbHjoA+PPS1RigQt8D
X-Received: by 2002:a05:690e:4395:b0:680:b379:a4c9 with SMTP id
 956f58d0204a3-680b379acd8mr105550d50.4.1797429446700; Wed, 16 Dec 2026
 05:57:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com>
 <07adec98-ea1b-45f0-b55f-3f69b8d3444f@suse.de>
In-Reply-To: <07adec98-ea1b-45f0-b55f-3f69b8d3444f@suse.de>
From: jim.cromie@gmail.com
Date: Wed, 16 Dec 2026 06:57:00 -0700
X-Gm-Features: Aa3M54r0Es9LyGWhIKxqPo0_JArvgrdChHnhviH1cxj3N3mdXe5_v4DFdNC2qKw
Message-ID: <CAJfuBxx_p-TOXtDVteWpODfKXQic8JaD46m+5aZkgY97GY-Q+w@mail.gmail.com>
Subject: Re: [PATCH] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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

On Wed, Dec 16, 2026 at 1:23=E2=80=AFAM Thomas Zimmermann <tzimmermann@suse=
.de> wrote:
>
> Hi
>
> Am 15.12.26 um 23:46 schrieb Jim Cromie via B4 Relay:
> > From: Jim Cromie <jim.cromie@gmail.com>
> >
> > Measured before/after on x86_64 (v7.4-rc7, b0-dd config:
> > CONFIG_DRM=3Dy, CONFIG_DRM_I915=3Dy, CONFIG_DRM_BOCHS=3Dy,
> > CONFIG_DRM_VIRTIO_GPU=3Dy, CONFIG_DYNAMIC_DEBUG=3Dy,
> > CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=3Dy, CONFIG_DRM_AMDGPU=3Dn,
> > CONFIG_DRM_ACCEL=3Dn):
> >
> >    vmlinux `size`:
> >      text: 28486961 -> 28484136 (-2825)
> >      data:  8749366 ->  8667494 (-81872)
> >      dec:  38458635 -> 38373938 (-84697, -82.7 KB)
> >    vmlinux ELF .rodata: 7202894 -> 7121006 (-81888, -80.0 KB)
> >    drivers/gpu/drm/built-in.a (433 objs):
> >      .rodata: 771011 -> 746618 (-24393, -23.8 KB)
> >      .text:  2992038 -> 2993516 (+1478)
> >    drivers/gpu/drm/i915/built-in.a (323 objs):
> >      .rodata: 611184 -> 592366 (-18818, -18.4 KB)
> >      .text:  2379174 -> 2380368 (+1194)
> >
> > In non-debug DRM logging (drm_info, drm_notice, drm_warn, drm_err,
> > their _once and _ratelimited variants, and DRM_DEV_ERROR), the
> > preprocessor prepends "[drm] " and "*ERROR* " to the format string at
> > every callsite. Because concatenation happens at compile time, those
> > prefix strings are replicated across object files. Across
> > drivers/gpu/drm/, there are 2,432 non-debug callsites, with 656 (27.0%)
> > in drivers/gpu/drm/i915/.
> >
> > Eliminate compile-time prefix concatenation by passing raw format
> > strings to a new __drm_dev_printk() helper that omits the caller origin
> > and calls __drm_dev_vprintk(). Prepend "*ERROR* " once at runtime insid=
e
> > __drm_dev_vprintk() when the level parameter is KERN_ERR. Add
> > __drm_printk_once() and __drm_printk_ratelimited() wrappers, update
> > drm_warn_ratelimited() to use the ratelimited wrapper, and adapt
> > DRM_DEV_INFO() and DRM_DEV_ERROR() (dropping its now-redundant error
> > prefix) as well as __drm_err() to avoid duplicate prefixes.
> >
> > This preserves existing "[drm] " and "[drm] *ERROR* " dmesg formatting
> > without adding caller symbol suffixes.
> >
> > Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
>
> I was skeptical at first,  because turning RO data structures into
> Turing complete code is usually a bad idea. But this change looks good.
>
> Acked-by: Thomas Zimmermann <tzimmermann@suse.de>
>
> Best regards
> Thomas
>

    Thanks Thomas.

    Note that after addressing sashiko.dev's v1 review comments (marking
    __drm_dev_printk() __cold, keeping DRM_DEV_ERROR()/DRM_DEV_INFO() on
    drm_dev_printk(), adding printk_index_subsys_emit() for
    CONFIG_PRINTK_INDEX, and adding !CONFIG_PRINTK stubs) and rebasing
    onto drm-misc-next (a7adef83e9f8), the net size reduction is smaller --
    mostly because __cold moves callsite setup into .text.unlikely:

      b0-dd (x86_64, CONFIG_DRM=3Dy, CONFIG_DRM_I915=3Dy):
        vmlinux ELF .rodata: -12,288 B (-12.0 KB)
        vmlinux ELF .text:    +8,192 B
        vmlinux `size` dec:   -2,231 B (-2.2 KB)

      b0-dd-drm-all (drivers/gpu/drm + drivers/accel, 2,804 objs):
        .rodata:        -36,016 B (-35.2 KB)
        .text:          +24,595 B (+24,033 B in .text.unlikely)
        net (.text+.ro):-11,421 B (-11.2 KB)
          (i915.o .rodata -10,564, xe.o -10,376, amdgpu.o -5,904,
           intel_vpu.o -2,680)

    I will carry your Acked-by into v2; please let me know if you would
    prefer to drop it given the updated numbers.
