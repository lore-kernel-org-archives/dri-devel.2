Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46485606A69A
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk7eGlac
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADB8110E4A1;
	Mon, 28 Dec 2026 07:17:33 +0000 (UTC)
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com
 [209.85.210.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 646CC10E4A1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 07:17:22 +0000 (UTC)
Received: by mail-ot1-f45.google.com with SMTP id
 46e09a7af769-86869a01f0dso26065a34.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 23:17:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442241; cv=none;
 d=google.com; s=arc-20260327;
 b=PS7ZNfgK5azY3hFB86ld/4JE+quVn9BdeVexoX4zGFCgu6kwWOKahYJXSxpYy9fu0J
 l7dlS1PCbsbycM+ZQlB5XXHiycea9tEa2oXxDTq/TVKBax9iSx0itSPzoCr3/j0eko21
 TFN0+fSukaBCp8k0loxG0UcyXqN2uS1fxakAW6fAPT/9iI/9mcta8vrMs9kFf7XlfK+/
 cD5Z5y26nF9/x6nhJ/5BJ1ntSyBEnO6ka90xeDSgG0chs4qPIabTfgU0485yjOGmpVCE
 YL/Y/etfxfNc8G6kVp4O1MJYz95Zxr/KTGnvPhCu1q0/h61a/XWxT52E+Qm0IdvIRBi4
 esPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
 fh=xdMbWDYqPYKwnb3fHfeaJDAU1uKEoBisM8lh86LccTU=;
 b=NZvB6sAJPd6s8/JSZ+4sw3AM2ak6wbubNaTnQ4BfMgQGRKih/odV810nZtjLptblZM
 hNTZ/lyIxRy1OVnhdtHsQde2+oDzE8WqR7piOPvyI43yBCamsvNkXoe2YV6xZ2XeiZDb
 sV+fkDFAtX6HENo/KEHIQ4HBx5/aKaM/9o9DaKPJ5ct9bkzNaJJhX7LcjJCNZ7BLfxS+
 dfbsNLfHQgEiQyo8cdoSMgDlUruBGvb7sObCxz6Tpvb8jWnf0EMxlgKnXf9QGm+zyNFR
 ZqdihwyLWUAxKKSt+6CRO2kQdeKPieNStBduLypRyBAusV5iMOwmpGM2/8x9p4nQxX3k
 ib/A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798442241; x=1799047041; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
 b=Yk7eGlac8bUmiRt9+CJhro0zbLtXVVI4+T8xprPHUf/fKkbhx4fPUopJUe4aFsKRAd
 F7rS+IE1OY8lUT9mJqUPGUhd8Q+wouhEuquP9wwNj7t3vwAsMkJSzNclP8XnnrmCxlir
 gZl6+lyR1wvRBZ+oABsiDWdMEdSQTocH+TKpXJn5t6PzJJyShbaCvxR6RML5fCp7g2yd
 1INIasrGFq6H4/0VsbhS4W/n5RsuV70duzElVGEK1oH09ug5nGXTpULn83Rx8ywHrBPX
 CznJBmQ4M0zyepjbLbHVN0lrgoJLNOdxEXbMjxnPCWHlakgT6yoOQqAC7oUM8lZDR2Xe
 2Www==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798442241; x=1799047041;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wwIaYgQJYyWJg2Pc9kMI2uIKsbKxVyDBzeqhiTQEjvw=;
 b=uEyvBFCi2i0thD3195LSD36sFX89Ot8jUibAoJ9pFVr4pgb55YSduDyEcppObLk+zI
 p0ZZOIFYJmhk3K0qO/VzwzFtQl+P3W8rALvXwULa6iQ3wZCNWu9ZKT2V1vIkSG4Nhb5R
 5c8pjWsdKIzpotJEHFcUN59XkZ9mJvWkgksSFlIlzQwwmoDJl8Suc9TCxE5om+Nq7az0
 anc91hYwZK6qpEIlow7Hm6Z6NUPH0wpTyjBCpHZsSvwV0jfP2hU9oSRh+gTmycphp7oY
 Yccy/y01SNA0JQV5mTGVIs8CErEezsFJPTDjGdckY5wjtkyuQI499U9P+hugSlEb01wc
 kBTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFAQWXsVsF6vsHJij7FFLIEdxpgZo77sIoox3fe0PAcrA/+utWAE5HmhPSRPFAhrhIG2Nm/JRxcATI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZUnYsw9dBWVEDjG/DYCF5VZzgAUkOailAzHd61ZF7iT2y/nzN
 JIX2GPHWx8WEiTHt0jumep8jNqcotVn4XzWA0IzNzcsw2EIMdiMKvA/Z4lYnVAFrOIMR1HuZeoO
 DbrwgIKonpOY9lNGBjCzFSr67jD5Hw5Q=
X-Gm-Gg: AZFdTZdJ4ZRVe9Z3JJw0cgDfHWosR74RxO8nRY+Ibfen/fyRuxnxVr7DgpHC4BCfory
 sgktS+6RUq2Y4kLdPD+aVd6xGzw1OgaHpRMnZVLzFiZZPqGqYPkc1uTvKHxC5pe1CJ8ewQ7gd0k
 2n6ypKCri1XvWpQg87bC8YMAstDHF8r7rbQfTqJE64uRTk+YbUaB1TmMPxV2YCe5yzxeKfj0MuM
 LXFg+qjS9GdYqfHUacuXlCrXjHqHuTq81Bjy2xl/GK+KM8NVkbkvlfIbeGgB1DkWGf2lfTgAW20
 RMrecH0BHELl3t5IHqqmiTk3v2t4gjfMDCRjusk1eHHmUqeIF+RnQfvsudSQCF7SiNtAptr4Vdu
 mOQ+As4NBq/AEtSHyTKZg64sy/GIshtXVj97/z/ZRYx+w54WJGAq4yacMj2I5Xdk+a3XQ8h+AJn
 Mc7CVID0XDr/sZhdKMxEqv
X-Received: by 2002:a05:6830:441e:b0:866:70d1:b92b with SMTP id
 46e09a7af769-866840931c5mr16568004a34.26.1798442241172; Sun, 27 Dec 2026
 23:17:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
In-Reply-To: <000401dd92da$3dae1e90$b90a5bb0$@onet.pl>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 28 Dec 2026 15:17:08 +0800
X-Gm-Features: Aa3M54rlezkNRWvYyhBiZd4R-sZhXUVwJGs8SZgvnbpPRZ56tcaa1h_mdfuaPX0
Message-ID: <CAKGbVbuEqSL3jV4y2Xa3BKhPtQ7niwVtmYSJ3MjT8Ozr2E2dQA@mail.gmail.com>
Subject: Re: [PATCH] drm/lima: tear down the PP entity before the GP entity
To: =?UTF-8?Q?=C5=81ukasz_Michalski?= <lukasz.michalski@onet.pl>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Wed, Dec 23, 2026 at 8:36=E2=80=AFPM =C5=81ukasz Michalski
<lukasz.michalski@onet.pl> wrote:
>
> From: Lukasz Michalski <lukasz.michalski@onet.pl>
>
> When a client goes away with work still queued, its contexts are
> released with the GP entity first and the PP entity second.
>
> When the process is exiting, drm_sched_entity_destroy() gives the GP
> entity up to one second to drain and then kills it. That signals the
> finished fences of all GP jobs that are still queued, with an error but
> without running them. The PP entity is still alive at this point, so
> the PP jobs that depend on those fences become ready and get scheduled.
> They read tile lists that were never written, and each of them ends in
> an MMU page fault:
>
>   lima f9200000.gpu: ppmmu0 page fault at 0x302b800 from bus id 0 of type=
 read
>   lima f9200000.gpu: ppmmu1 page fault at 0x302b800 from bus id 0 of type=
 read
>   lima f9200000.gpu: pp0 task error 0 int_state=3D0 status=3D1
>
> It takes a second client that keeps the GPU busy, otherwise the queue
> usually drains in time. It first showed up on Android, when a client was
> killed while the launcher was drawing.
>
> Release the entities in the opposite order. The PP jobs are then
> cancelled while their GP jobs are still pending, and nothing is left
> that depends on a GP job when the GP entity is killed.
>
> With five clients killed while another one was rendering, the
> gpu_scheduler trace events show 50 PP jobs that ran although their GP
> job never did, matching the 50 page faults in the log. With this change
> both numbers are zero.
>
> The bug was found, analysed and fixed with the help of an AI assistant,
> which also wrote the reproducer and this changelog.
>
> Fixes: a1d2a6339961 ("drm/lima: driver for ARM Mali4xx GPUs")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Lukasz Michalski <lukasz.michalski@onet.pl>
> ---
> Tested on real hardware (Mali-450 MP2) on v6.18.39. Not tested
> on mainline, where the code involved is the same. The reproducer needs
> nothing but EGL and GLES2, I can send it if it is useful.
>
>  drivers/gpu/drm/lima/lima_ctx.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_ctx.c b/drivers/gpu/drm/lima/lima_=
ctx.c
> index 68ede7a..ac4bc86 100644
> --- a/drivers/gpu/drm/lima/lima_ctx.c
> +++ b/drivers/gpu/drm/lima/lima_ctx.c
> @@ -45,7 +45,12 @@ static void lima_ctx_do_release(struct kref *ref)
>         struct lima_ctx *ctx =3D container_of(ref, struct lima_ctx, refcn=
t);
>         int i;
>
> -       for (i =3D 0; i < lima_pipe_num; i++)
> +       /*
> +        * Tear down PP before GP: killing the GP entity signals the fenc=
es
> +        * of jobs that never ran, and a PP job waiting for one of them w=
ould
> +        * then run without its tile lists.
> +        */
> +       for (i =3D lima_pipe_num - 1; i >=3D 0; i--)
>                 lima_sched_context_fini(ctx->dev->pipe + i, ctx->context =
+ i);
>         kfree(ctx);
>  }
>
> base-commit: e51ed5144bffe60cda785c4f4cf1538450211eda
> --
> 2.53.0
>
>
