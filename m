Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA7A606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:44:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSjsFbMW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05B2110E28B;
	Mon, 21 Dec 2026 08:44:42 +0000 (UTC)
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com
 [209.85.210.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2DA9610E061
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:44:35 +0000 (UTC)
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-8654be80da9so2741574a34.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 00:44:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842674; cv=none;
 d=google.com; s=arc-20260327;
 b=BjBetgza9Vb2C1SKLhpFrTJjTGLz0H2H6mZw/eWqDVvVg7G6YrTgFA+h9izocMynNX
 El4C/mgREnVdoP1UbPfTStEtGBqDCL2GwdhC5ge17UpKcz7fHarhoNKIG9UR8w0SeVFb
 ayD4M8snuACUNVFypRh9WEvubeP7Uky9Xpzk8tw+/TzIEErHK48c08hgqZCixj/3ATwO
 +IjhECynCdkbg88ujy0L9ArcIjA7wzH7loYj5+2UXpcWDOw9DlVDgeVDBNRnPS1N0lsr
 Hrp7EjtMaX44X+ZFhlBiYAUDAHrzI7wflRNNyscn1fwlCG7h65NcPpr9HczMvsgkqQBC
 B7yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
 fh=k7cyVbCWsS59Rzd664z/xDKu3gL4Dq1C+9kYqfCf+Ps=;
 b=b4PL6OM639xQQkLkvZkAMlrLM1m8xvdvexYMkOn/ZiXQGuzF382RD+r8TxqStC2cO8
 EFoXuG5COXfBcI6SZ/r/uG5DJaUMDWEPyYnJJhLaUC0dKJore73Be7rx6V35ifNpa+y0
 sJvWW8MX1fuZF4v6udw0dPGKTkDnm61o2xKmmZYKldkr3aPxUOUNP1SAZvTghmwD0Ek1
 /ciKQGacRjIOpkboy3B+F3uvkqpklzoDXlgMcVmN/4XUg61E1ZAT/p+0WmbYq8NhmK7L
 6+MtU0hGcSxGlrd4OLmK+0ZMRDQMsDUXqeRFEQ0WW7mrwibykVAOKkVIbxN5qDqIyaXq
 Px1g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797842674; x=1798447474; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
 b=ZSjsFbMWcT82bhwSDvNTKnGhazJ1DNLzLOswcl2NB4YnrUqFADIUUgdwPcjwu1VyqB
 XeHqvtKYdLsLdKyXx8Tbm1Md19g62JL+xg/5ND7rUpAe51ZlEZNYD3d7jyNVr2RZw9a9
 F/tPxYkd8hYBvq0e2CC8LE42+VmTXoYnp0EPRawqTVcbcKbfGhgJlESoXEyYDUG/s1jN
 J2MW+rVoQmn/GVoc6PxRSmLPc3KEfmfnpE01t8UPv4sAboeTUSgXw5ClZvElYLJ1Z+e4
 2QOT6z8Tj+MG82I5zjSMRzndtQA9q1lKpeivweX/W9w/MapSrZhTVkE0njGbBQ9Di4lW
 KUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797842674; x=1798447474;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MYDqH1dRt30uAsjOsrfAlptiUZCrmW3LLI80He4jQWg=;
 b=Nw9cfNbLslp8nTmWfOq5a4aSHHKZ/ER3TDpnvCJvYP/gR1xX1JR8sBl9fy8X0y6+Fi
 vVPArtnG+GA6i5sJKqfrHJls5ZsKtxnX6QWHQ8paUMMiCiQnQetGc5/Q2JaibJyzg1dl
 /tgFRCkdltRxhghHRIRnwjUtqWo5q2ZqfH64FXiwwMD4CwQnm6pXnxDlZUmw6mvL/Bqo
 G8bjNZXf9rV8Y9XnUTfqWNi3pczrd2YzY40NFUb0XRBmZ4CHHBXQbUv3LaRdayKyq4q7
 /u6b/o27UNlTwIPMUZpsq6CKOYm9nKGqYAXMg8lW/RR4P8LDmB5ufmllvAJJ3egz3PHe
 SWYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFrJ4RlA+2xlbO00Ppc/2XBiSqjQE9R5WWGcG4xJ35s0oq6nLEnLFYbqe5qTzU0fKbM/4aX0htUvtQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE2S9hF7910XK1lG8zZGdmiAtIdt/beOlP0qjlT2HbIt9etG3t/
 HM1zpjErjies5PxwNl6bQ7cHNFtQj/9W6ndIYAF0t6QMwwnrUxd2umMfzzpzJq/a9zUNX4SSdBQ
 6IRhAMFlrGQuPrEqpDlmDZs12fmqR9VE=
X-Gm-Gg: AZFdTZe6vm2CE7QZ4N1tyXO+s53CrLKred9qSMDs8Yg6Q/KF9MynELo6h/UsEfi7NOo
 ow+x5IFWftxNChRhw7VDZpl+mf7iCn9zyBPPbw+ljwKSk77MRGZr2m0L9dK2/JHT00D80SYWdG/
 VzHef3WPxChwdRVi9fPa75BHHLpPmbvqQsLC37fxH8LePLTi6NKjZFmyAUmKga2CmbBwIWL4t7B
 KpbQEHx0K+ObCf3iSU5NoV50eaXtbLAcYlRyJVSZ2FURWDQglYsLXtVaMe2A29DGn16MWpVWx0W
 +j/WQUmDiwl+XD0PzNlaGLHzAenPqoUp/qoATa+f5YrKf4YU1UDc5WiRZRaMdgmqjuUJnTDv8gm
 DZe09pZsA6Bvk+ZuzW+L6zoRrAKrYtXi+XVf8kkjTV3UN12xzlueBb1etyVvWcYugh9Ou9uWOY/
 o28xSEPd6NlBXPeDkSqVQ=
X-Received: by 2002:a05:6830:2b0b:b0:865:c65:42b5 with SMTP id
 46e09a7af769-8664ba8c4ffmr5729614a34.27.1797842673948; Mon, 21 Dec 2026
 00:44:33 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221044404.1858030-1-wirsbf@gmail.com>
 <20261221044404.1858030-3-wirsbf@gmail.com>
In-Reply-To: <20261221044404.1858030-3-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 16:44:21 +0800
X-Gm-Features: Aa3M54pDfJzSVdt1AIbaUDQ7NPw3weofUx7aukDessdXzXbqhTTzom2gANdo-vk
Message-ID: <CAKGbVbshUk6WD=Oc-bC3PcZjC5-nteS2LcwkncOmsvm_=Qvruw@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] drm/lima: fix integer overflow in error task dump
To: Li Sheng <wirsbf@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, 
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Qiang Yu <yuq825@gmail.com>

On Mon, Dec 21, 2026 at 12:44=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() sums the size of all task BOs plus
> the dump chunk headers in a u32. The BOs are bounded by the 4G GPU VM,
> but the chunk headers can still push the sum past U32_MAX, so
> kvmalloc() returns an undersized buffer that the following memcpy()
> calls overflow.
>
> Compute the sizes in u64 and let the allocation fail for anything
> above INT_MAX, the kvmalloc() limit. The bound is still needed because
> kvmalloc() takes a size_t, which would silently truncate a u64 on
> 32-bit ARM, and on 64-bit platforms kvmalloc() warns for sizes above
> INT_MAX.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Suggested-by: Qiang Yu <yuq825@gmail.com>
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v3 -> v4:
> - Use u64 for task_size and mem_size too and drop the dev->dump.size
>   check (Qiang Yu).
> - Keep a single INT_MAX bound at the kvmalloc() call: a u64 would be
>   truncated to the 32-bit size_t on arm32, and on arm64 kvmalloc()
>   warns for sizes above INT_MAX.
>
>  drivers/gpu/drm/lima/lima_sched.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 2457286f1..4dac72f85 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -282,7 +282,7 @@ static void lima_sched_build_error_task_list(struct l=
ima_sched_task *task)
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
>         struct lima_dump_chunk_buffer *buffer_chunk;
> -       u32 size, task_size, mem_size;
> +       u64 size, task_size, mem_size;
>         int i;
>         struct iosys_map map;
>         int ret;
> @@ -311,9 +311,9 @@ static void lima_sched_build_error_task_list(struct l=
ima_sched_task *task)
>
>         task_size =3D size + sizeof(struct lima_dump_task);
>         mem_size =3D task_size + sizeof(*et);
> -       et =3D kvmalloc(mem_size, GFP_KERNEL);
> +       et =3D mem_size <=3D INT_MAX ? kvmalloc(mem_size, GFP_KERNEL) : N=
ULL;
>         if (!et) {
> -               dev_err(dev->dev, "fail to alloc task dump buffer of size=
 %x\n",
> +               dev_err(dev->dev, "fail to alloc task dump buffer of size=
 %llx\n",
>                         mem_size);
>                 goto out;
>         }
> --
> 2.56.1
