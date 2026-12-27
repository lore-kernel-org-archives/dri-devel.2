Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7BD606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 07:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFbdaWUr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A65710E4D2;
	Sun, 27 Dec 2026 07:38:10 +0000 (UTC)
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com
 [74.125.224.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC7FA10E4D6
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 07:38:03 +0000 (UTC)
Received: by mail-yx1-f49.google.com with SMTP id
 956f58d0204a3-68254272790so405285d50.2
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 23:38:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798357082; cv=none;
 d=google.com; s=arc-20260327;
 b=V7/FNvnuBcTaBJQORH2OM0nlWB16UrOK9S97GgHVP4llb8BT7oorVEM1Vt25ro9KmS
 yWH/ShOuLWSKgAvbL3n22Z91+DfsZyXO0R96W2BOw8xOLzsIng6rxq83OhSF8WI4wUQ2
 DbdxvDaeK8zDy9Q73wg2AmEn0yyqJhrbRZp/UKuC7TdkQRy7P/R+3QD2VwGJ+pdXAHmz
 Sbnvw1myPLZd2l8vcKwVWNsrAA/P9cJTpMlSoYOpC+4WcCY4nZjqVnt2KaAGIj6h1UFV
 ksYwZE2Imbj9yWDk4ASK0hNV6xypixD1n2r8NAD2gpBAhomGqh1hF+UIMuBpjxrGSwgh
 Incw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
 fh=jCDQRvTN1hLoFGOlTkL4vtMI6P69TE7zt3FkNsJ1lrU=;
 b=Xr3R7Tkv0iAJKm3xHKoUBte6BvZQHT93R200FOsT38E1CbIk+/G/1h3Ans58hzb8fk
 KHKgmOTBySKb8BYe4fzoxK2WrtPwK3Yp0dua9ClvKjyfwcZjWel6T3CteSIsECUsiZlO
 Nq7XIbl3UVwIIMAkNMqnRp3uuq9sLFJB6XfhcnVg5oH5mCaE7To5sPUy5EgBvbrJW4ig
 AfdCzVHpHNp/vXMFy+g0F/RZyU3QfyeNla5E9uVpFgaVSffxPkaJn1gm/hx4K34enyxy
 2MqGImw0InjcPvyuhgqBmt0d5u88Z01DpCUx9sl70ob6hGOPkZahYuda24WOvtikIOYn
 Cabg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798357082; x=1798961882; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
 b=dFbdaWUriYQ2DdvIYK1dLghwDpkV2dnvtVvkZlfJNHtqVIv8F3/qvLJGeqdKWvvHVU
 zt9M5mlledceUD1lkplismC1UiJtMtiPQsxQw2SbsOEa80hn9KePupK9ebCpTyf3exYY
 xRTeVysBkVLB2ZxWVAWKExi6yRUU4kvO57TyjlMJ336PiCHcUd5WOHWvfeNdPF4hu1m+
 LsWvZYy5V2q2wILfIeoThwU+fuSJs/obdKnUBCq4IH3ALfCWReXG0luxZyANFNjvNkPp
 /7unpESfRPyU3dcnylUgHu7bODOq0kWh/iW0PDMFL6F8nYEnq98v3OxvPTBk/KG0Mzss
 mVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798357082; x=1798961882;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
 b=f+MkHXfYJ0cSes8tWEFHJoLgWseu4sTh8pHf9RI7G3kY1R+TcQRuA/trZGAKi+goZo
 49gw1C8QDq+rwuAmKyV8o7v9r5cyelOj5tZ/hrIRIBd+H0u3hwku9B+41IdPByNhQZV7
 mQaNTJfHnAVZe4ficsYZxlWvj+bMJVtyHZlcbv2PaWbLp/Pejl99bnHAagKyNLFtXWUd
 FTa99dB28wFEkZDpq6XETPZ4kmaLO3BRo2oZU2NMq0Hvr9nlxPoMpBZhzOnL3K6rHqHO
 MnT2hd+O9qaR8Z5B+JRBdA4KpOLCwDeOCQoy2hZfCjC21nXGLLIBT0lZp1WXua8YURGY
 2hJw==
X-Forwarded-Encrypted: i=1;
 AL+hErHaZOTgg60T54mG3EekZZ3QUEYGbWfTOjaflPbVmUiYHmT47G/5KGZYHsuZvTvtxuKzI7roKWqcNBw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFVbyPLUhiqgmVvXE8LktFkheUBQgYk4G2aOCj0yfmnKDBOFCIS
 RupSPDqF4yQqxgHnYMhqIVA3K0IkKJypxgxBaCuhilUIdgX2jZakrvLCF7GwDmuDCsye7o7su94
 zLXNpGmGlDM4NMKTa/BFHHbq1mlMHeto=
X-Gm-Gg: AZFdTZdXBPDTul2Vjee4C0slGfkKaSwe/3uS0ubq2HyAAHSIcBrxt+1nqYfWMeJBRph
 kQIs6YLo2fKEN+GGTeW3xpNld3o/TnqP+txe+cga4/uMWiuu0oiN+t+3fN6kBu+abMbH043BJ3H
 3/smSWbBnkzM91tiY3+flFF1BfpAJIYTH9GuX+tIFx+VB/t+QQuPceGwl9zPP2lGvNKc26ikXP6
 ZcTqpXu9SoffKe08yE3T61Uvy85PqM8YgkLp0Gh/oyKs/TrpH5DHKgkjbUEUwG4lyO9gcf1ShcS
 rALpymVEZ3Jao6xPSkJmFVKRthczXxDOnJNXbaidvcLtmFeoLqDnPEV0yrCsneHX2JRa2/0JgiN
 3EevUDieKmacaYLI9DZ/Tow8DTaz6Qgzyvja9dMTUskOiY8ttqySjmRlU3/Oc/w==
X-Received: by 2002:a05:690e:1247:b0:682:3091:c0df with SMTP id
 956f58d0204a3-6823091c4e1mr2083516d50.161.1798357082523; Sat, 26 Dec 2026
 23:38:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 16:37:50 +0900
X-Gm-Features: Aa3M54pCDjqJ6hu_eoM7ZBXjXqrc76zgUOk7A679OBX6KE4Jv8Th0Ivoe1KqMFY
Message-ID: <CAKbEzntJZuQOsDM-pr-Q1z=CaD+r=mcxdCAET2gFh9Pnn0CQXA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/imagination: Release jobs and free lists from
 a work item
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sarah Walker <sarah.walker@imgtec.com>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>, imagination@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryan,

I have two questions about the commit message.

On Sat, Dec 19, 2026 at 2:32=E2=80=AFPM Ryan Brue <ryanbrue.dev@gmail.com> =
wrote:
>
> Releasing a job or a free list takes reset_sem and waits for a firmware
> reply. Neither works in the IRQ thread, and a job can also be released

Why don't these work in the IRQ thread? It's a threaded handler, so I
thought it would be able to sleep. Is the IRQ thread also involved in a
deadlock on reset_sem? Could you describe this in a bit more detail?

> with reset_sem held. Use a work item on sched_wq instead, and keep that
> workqueue until the DRM device is released, as jobs can live that long.

What goes wrong in that case? Is it a self-deadlock? I think it would be
nice to say that explicitly.


--=20
Thanks,
Gyeyoung
