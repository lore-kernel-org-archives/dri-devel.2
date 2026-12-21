Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A0F606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 12:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmHbsXC1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 210C710E461;
	Mon, 21 Dec 2026 12:16:49 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9C6410F5B5
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 12:16:42 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c525b413cceso745756666b.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 04:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855401; cv=none;
 d=google.com; s=arc-20260327;
 b=HwpM0hvmVxnREo+hQJiLT8T1L8G3DxUdpD5eL6+Mbzg94MJutnUVxDKsU1isZ0u571
 s/lQoAbqhottaVF9VefkaHGXHcZWTu/joEHK0z4eWY6Hk9+J0k9TcVAJ3EuakM/r7lj4
 yURhq4CYz9CD+ES2fm2TLKC8vKk+iVKPMQQ+bnmzncHmj/Qi+JJpAd7n8j0PiXV+4W6m
 wxDB4tyTqE9quyuhuap3kFs6ZmiafRn+XmhCJqKJ9hYgPxl2O7SdDAMTJYe+VsK0EGPZ
 gOL2hB9xBWqgKV4aApFGabB3xVwAP/U8sarlhVD3naplb6U0oalpMMhOqegJcq87kOwA
 W04Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
 fh=OK8y3dZ9JgWO35vlszAq0AS7koWmHbHE5V0YMiTL5Do=;
 b=T+TAh7mA0YBGInaqEcyDeYc0Y3NCpfnNyHM/Ak0Yvwml/GSeCrbtB48iuOx/HHkUMt
 BI1LXWPH8DS+bqS6Lz0ceIoYHHHjyHvWIRLTt3S+MBxg8LDtiBHl4D1OqV8jRrffeqrj
 XhYCpYVV1/7GMePT/1vBaViolcP4qOd4tEvItx0jD/2CTllbrNF6/8t8Sr4WWiGyAiig
 S2i2y2hE4fHqFJYvEakxtUsA52HoPbiqyWP9eTLrdBFjrmjnnVAcw3Akf4h20LiogK4k
 TSSPkVNHxqGphAfoX3YhstO0PcXnNc/Hr/I7gMslb/d66Gt7f8clvqJmNDSM9QOxhpGB
 q/7g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797855401; x=1798460201; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
 b=zmHbsXC1oTxnjP+WkRyw2ET3mU08rHZjRy6ZtkgEGZcJMit3JIxxVxXQoikWumBCcz
 QkEcRB1tGGrBGAeR8gxifiepHv6qGsGeNo21bJpM3gDDga9kOqqyOVeoNZr71GK2800k
 8i7pRY/yyEO8QKbs+4nv2EbrTvbbiy1jk9dI38rnpJwFvghPd1plMd6W9wU+vGVei5TY
 qQeeFueCJhPp3/x7iHARHkehaV7CRvUe9MIDFyCTJJLjfV0CFu03jc1WmU3YqammfXtl
 Hjv+NXvyYvrUGOb0aCrt7g1Y8XJVCDUkrFeWhq/6JubXOrlCICanKHrHAP/QRQ0Rp9Zs
 5N9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797855401; x=1798460201;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6w005wNrywXjxFeJNkVEpIqMQR1bw2qhsMSWqUDSIEg=;
 b=fkAbu8wOwM6U8B4axLuSHe5qfNBZJMvVF2G7aRNew+p4ooYeBOCbwT9d3JCemHNdFL
 a/iJqoikhg13SeNAwVS1rUb1qnEinMXNLh+JewPjGN4rfMJoibTPpeIZ/qIZ4ttk0xbA
 JhfGFuVM3h0M+Xz1QIxNcKR9IWab6wjN33R0IaK3fGKEZz4WsDsdNqp+6+9DgnRJ/Ao5
 7+8musEehMRu0vHdxXABzi51RnQNh9U9aokr7NLGyRVO3kI5bsDYzwqjpO7ydRsbM06H
 z6fWHXK8EV3gNqtLHdbC4KowUjPLHZuTQ7SPyGyC3G4rngu77Iak4Zfnbc3m0ar5cTK+
 gHBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGoZeYXoKx4RtLVpjHxVK+oMsyjN9PoGrJei4ACPpg1y+P7IMCNQ6vrXeuamtp1HjPSveZYtVAAJeU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHJxN84MyJCyuzIyDQpK+ceOb1NzrIbNju24N4Z0FGQWmbk3BlH
 f0kbc4wAaNcnB/aB9WLWQLKKk2MXcABEOzl6CUEZROkdjm6OrHPzfb59/Lf3Qm5mJ1jr7DMiSFP
 wHl2cEKI8Dwa5FeGosu14MXS9aQ8IBw==
X-Gm-Gg: AZFdTZduzb1ta5WvCWWGzcD3oc3Ncled7NZMws5ABylDrUCpJchmVjCTVQ25PpWoYGs
 vB0zBDRJqFh8H1mgZTgEHcfibN5R2SyxbWlUWfwaEW9hnze/i7VmVrupHsRGigsefMeoIGWz5oy
 EPhedrZb5VFDA16HcSY1pKkwhgrMDTvllzND4UHRcw19eObozeKUGr37ahXnXALX7rBw8d5vWj2
 NfSsj2GhMQYtKALZ9PFW/SS1mQODY7qOikdEyHWphqGGIDJMaIfQBIC51EJdPWm3IshHFbDM4RP
 8nctr7qucfiIHGkJZmp2wMpeTUYq88AmQV8UnFt+Jfu1L+7TjNfrXa3+Rkf78tpsUEUBSw2Taqb
 qp8oHuo/RbAehXIy9wpuehrnZ2sZdfKrTuLgKPL+gzU9e44mfMxjKo77+GbE6GFNaJDkcJXpqq3
 kYxipUZqNlKlRlO7R4+mo=
X-Received: by 2002:a17:907:3f28:b0:c56:7578:fc8 with SMTP id
 a640c23a62f3a-c599c656a5dmr424749166b.19.1797855400878; Mon, 21 Dec 2026
 04:16:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209024615.80090-1-phomes@gmail.com>
 <sashiko-outbox-259136@kernel.org>
In-Reply-To: <sashiko-outbox-259136@kernel.org>
From: "Thomas H.P. Andersen" <phomes@gmail.com>
Date: Mon, 21 Dec 2026 13:16:29 +0100
X-Gm-Features: Aa3M54pQoRmdd7T3pWRl5faAn4rNlEQBEAfCqQ-2By3gYvAwvYlkrEgFNp2e9no
Message-ID: <CAJ+BJszqWuVM9swtGJUKoaVfWrK-4=92XuXR07MKkRiRuoj87A@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau/kms/nv50-: don't truncate the cursor offset
 to 32 bits
To: Lyude Paul <lyude.paul@maintainer.cc>, Dave Airlie <airlied@redhat.com>, 
 "Thomas H.P. Andersen" <phomes@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org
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

On Wed, Dec 9, 2026 at 5:06=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/nouveau: missing Fixes trailer for curs507a_prepare() bug
>   fix
> --
>
> commit 2dfbfaef49dbd454909ecb7ae64d7446c1c6b976
> Author: Thomas H.P. Andersen <phomes@gmail.com>
>
> > drm/nouveau/kms/nv50-: don't truncate the cursor offset to 32 bits
> >
> > curs507a_prepare() stores the cursor surface offset in a u32. When the
> > cursor buffer is placed above 4 GiB in VRAM the cursor is scanned out
> > from the wrong address, and shows a 256x256 square of whatever other
> > buffer is there.
> >
> > This happens in games that fill up VRAM.
> >
> > Use a u64, like the rest of the offset handling.
> >
> > Signed-off-by: Thomas H.P. Andersen <phomes@gmail.com>
>
> [Severity: Low]
> This fixes a 32-bit truncation introduced when nv50_curs_prepare()
> (later split into curs507a_prepare()) stored the cursor offset in a
> local u32.  Should this include:
>
>   Fixes: e6db95799b1b ("drm/nouveau/kms/nv50: skip core channel cursor up=
date on position-only changes")

yes that is correct:

Fixes: e6db95799b1b ("drm/nouveau/kms/nv50: skip core channel cursor
update on position-only changes")
Cc: stable@vger.kernel.org

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209024615.80=
090-1-phomes@gmail.com?part=3D1
