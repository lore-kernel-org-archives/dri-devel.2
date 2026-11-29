Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0516F606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 06:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9wwU1HE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4752B10E1A3;
	Sun, 29 Nov 2026 06:27:47 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4BCBE10E1A3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:27:41 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b0d126f631so80464617b3.2
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 22:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795933660; cv=none;
 d=google.com; s=arc-20260327;
 b=RGy3Ia7Actr6pl1b7JOQGI/DUZuUDXigetgR27JLA6og9nW4/d1q2dtJuUf5yxBMta
 OylHRZm7c5+JDdg1nzS47UagahPNPy9xETV50TQhlLybFcYqNd5/G5QWB7X0i//hP9qK
 C38XAx+l9k5N/d4DqCS/KBaweZ/KG1pcw7RaqX2M+/WF7hRbIPUggs1X8IVRGbTnBaUe
 i1D5C6KKmBuQHO3ZauAWb1OhrM34SHQOGbq8EAjq1VQY8HgPsiGtjgML8TydXnG9xxx4
 o/9yrNMAX+fQ0Tt+OVHsnuwUV+Isu8yXMD03F7CO+7is2yAOGNaDAcTaG0VzV3W7qqx0
 RTPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
 fh=R0CO/y11Zy6837rvYbT+HGujK5nKPPR5C2X6eaM3qhw=;
 b=mRyfoFlRVMSLNP6CPclmWHBJ3FMEJc1Nvu89o/B9lww/UgXZgthrA7bZNDSMpgBAcN
 t+4oIzHhLiUfP7gVO9FBybHmiy0ccgeTYTcKQAPbMfbBve3SZp5ae3dJlMAIJHpagA15
 /PVvR1/5jtxuA7ViViZ01V2s22BpQSqOUygId0AyfyV1eXqBkMjw7iNFG8IM+M+KuoFa
 vGVVZ//FKeIJ+aW7ESXKmBOptcrGrlVoKQBjijJLE+LqsAs33/CIZmQthjb/W3D+CStK
 W6XwPvC/pJRHYH04cpJem88GsRG8GaY8fouw96lT8kWKHAt4ghoPuyOOUjRIFKYUqRQr
 6Giw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795933660; x=1796538460; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
 b=S9wwU1HEmgWBdV9i7QqmSCvwNO8aPxgoH1pcv4LVs/9Q7CLqa78BpC+T8C4ScbAuhE
 P3Rqxr9bcseaKRM2H6RL1ggypc3J98GYxDzBHlu6SvszE29KAUkHnPCRzyAIkTFIs4Lw
 aMq4cfzyH9n654/dJe6O8fFCHlH+t2ntfqNjAFnpVe5jOsdglxjXIyozs0D+zpaviWdk
 ooosBfL1kEkX8lDHmy4QrR46aos4n42xj41l5cLnJU07zkVKLPj4nmqVTDB0td4mKHJl
 SBChoMjfDRDWSPJemfR4+AgBM9bk5FEV1gENEca6th3KLgFvnp5x5cO9BTYs2hk+p+6s
 1qJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795933660; x=1796538460;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=taXm3LHXKThAybADpv1PBSnYXjhGidfGDDlYb/eLqG8=;
 b=PM3DGXyGUUvAz84n5utGMCANMSdZWB0OFE8noAA/gJqZFr+qA07qzeNhPxlkscmp0Y
 eI845+w/Y97u2yqMFfjTjJSDrrylr/npUrr3PG9IllSrrYRxlMjjS6u1aRWlJEH5pWAf
 NNPG+fz0Qmz1vMbGqOoIUAjeIc6/DwNPk2romm7pYrQ2FKY3lst50IrzJg/vyOb/084I
 3iOPkVBRrg/Al6+15TQBaY5hJBRQHQy6OEqQcnIVRqfrHr0No+0z+9RqjIymCHJWYe4z
 CaMRJDD7f7K35u7L5Y0v+z6oAYHiFjetTAeiPPru7a5EjdLmFPngGus/TeyeMwPsZCrE
 c+fw==
X-Forwarded-Encrypted: i=1;
 AL+hErHkpcjXCjIo6OcrcTd4zTkbhKgtUf+afl0F341GTFoqsYaQ4M/gHLzF8bAqrBLW03qHxSTo2f3cK4w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+fSnuYFye/bMCnwT+QkkC3POnbDkMnlT7xIoXWRImAh7A5hO4P
 QtPZOz3G6fwUQ6EIUxXGLAl8nsLypmOCkZTfMYjvYRrQSFTrUGnz6Gdd70bogBdoxhk4W341Uo+
 DYeu++75sAkUkXfpF0o8m1ysoByemd7E=
X-Gm-Gg: AZFdTZewMR6ygxXLRModAhloPF7xNXg9GFd/LYW2raqmZuAU8KHBizy3/cSjgq6R91T
 siKVX2gOy2O7RHdhSUYtKfbaRTtRUKuTu9YwiMAyZh1tYiu/sVaW0dkphpXuNl+3Qx47G05lgj2
 lNAIAZSfgrS23sJRBDCRKpV/JuAeXBbvV1T+qsB6Dv0r/OHj1XkqCUdQ87KPs5jV0cbyam2OwX3
 zQfvzVMRq0F3YygeFlPQ4aXDnvApCnIP2dkOhx4iFrQACGqYPuJ0CR0upF0e/kD5IyWWtAWDLNM
 ZpgJhkvVdY4l59yTg6mVvIMfbULqGzMjPGyUhPiEp+8Jufp4LWVNJzwaaBZwJT4oztSFn4zuj7/
 TtR4qhzc3BrnQxmY54T1pGdZTphCxsg4WThyvQ0g=
X-Received: by 2002:a05:690c:4a05:b0:8b4:f721:fd62 with SMTP id
 00721157ae682-8b5204e1c88mr115387017b3.48.1795933660072; Sat, 28 Nov 2026
 22:27:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
In-Reply-To: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 29 Nov 2026 15:27:28 +0900
X-Gm-Features: Aa3M54qeOX5tuclyubOk4Uakof7n-2ChFNHqE7JpAi5PWMMuEi9B0U-s06-96NY
Message-ID: <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
To: Baihui Liang <liangbaihui@linux.spacemit.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Yixun Lan <dlan@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, imagination@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Baihui,

On Fri, Nov 27, 2026 at 12:41=E2=80=AFPM Baihui Liang
<liangbaihui@linux.spacemit.com> wrote:
>
> pvr_power_device_idle() rejects runtime suspend while the firmware
> hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
> idle notification after rejection, so no further pm_runtime_put()
> arrives on an idle GPU and the device stays powered indefinitely.
>
> Move the idle check into pvr_power_device_suspend() and return -EBUSY
> after pm_runtime_mark_last_busy() so the PM core reschedules the
> autosuspend timer and retries until the firmware is idle.
>
> Factor the power-off sequence into a helper and call it from the
> removal path with runtime PM disabled, bypassing the idle check.
> Power off before destroying the job and free-list ID arrays, since
> the IRQ handler can still process firmware commands during shutdown
> and look up free-list IDs.
>

This looks like the right fix to me. However, testing it on J722S
exposed a separate, pre-existing issue:
- The firmware doesn't seem to report ROGUE_FWIF_POW_IDLE after boot
  until it has processed a command.
- Without this patch the GPU just stays active after probe; with it,
  runtime suspend is retried indefinitely.

I've sent a fix for that separately [1]. I think that one should be
applied before this patch. With both, it works fine on J722S.

Two minor things:
- The Fixes tag seems to be missing (as sashiko suggested)
- The reproduction steps from v1 (repeated vulkaninfo on K3) are no
  longer in the commit message. It would be good to add them back, so
  it's clear when the issue occurs.

With these addressed:

Tested-by: Gyeyoung Baek <gye976@gmail.com> # J722S
Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

[1] https://lore.kernel.org/dri-devel/20261129-pvr-fw-idle-after-boot-v1-1-=
f56572cc8f4c@gmail.com/

--=20
Thanks,
Gyeyoung
