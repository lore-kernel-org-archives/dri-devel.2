Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F566606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9d/kuJz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5219010E38E;
	Mon, 21 Dec 2026 03:26:50 +0000 (UTC)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com
 [209.85.210.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF81C10E15F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:26:43 +0000 (UTC)
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-86658ca4d68so660606a34.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 19:26:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797823603; cv=none;
 d=google.com; s=arc-20260327;
 b=iQTo2ysMFvVVU1wES+7oqAJ9+/y4/YWn+3bX3kG+xsllDPODUYGnlLaUDt4vwNqC9+
 lsgVGoowQa+VzGQbf97E3yxlnQZvwG9q0CNolgx9qeWastg9y9d4V0RWUzVD2BKYd6Ci
 2rK01tqu7RAbfcBsL6G7uigeqt8VJTgeIBJJLpj70jzFM9l6/4jTCI/9j4NvO+X4ZnaO
 pGt+6UmrOOmt01Ilggbxms0sSCQ7J1w8TTUkpz4JMuQFPyzSDi7ayiHkFCruGe+J9VL6
 8XPaB1Tqt4+nH6w3hreSZFP4tiCm7fyxyLkXVWv8EbWWnNNQng8yKr0VaETuHs9JOPgZ
 GzAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
 fh=+LRKwAdLgkOjrfiMHuqVoCtlLJy3lOVnSQyp5X5hfKA=;
 b=l0ZLYR72aQBif+cVfkK+35QMwPKLBceA3O/JbYKtZTfvJOa6l5lEMfiapaLnFG255d
 A0rric5ZoEkcOC/+Qmzq6GiMMxtsXdjDZf6/vsoIQlFIT0oc5xgD0Uc0+iMMzUjVbyAc
 TKyU6KBptk1852IXdnP/nhfNkfD0YNnIWv2Yk6PmG+1cfLjmSfKu6KigZDqathHAT3mC
 xEblEkbBytRCh5jlUFScjR4o6r3sgMnHFnGlnEO/QgdVR9IcHALb9RIZLRk6bCO5vZvC
 6C3WAE50/t1l5fJ+6yCr7VvD8QqzL8PGa7VHp2nv+6+0WnIYHr/7M9QZYWB37nXZ4pa/
 yAcw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797823603; x=1798428403; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
 b=o9d/kuJzmH1alssrxpclQs2w7K3bMpqQQ7BSD+T9jmo2tzPAEYh0gR3eqctOSl7weF
 3yG43hZCX0DfvwTV5cR8azeA4FD3Fdt57wWzVHqhDMCw658zcPQfDwiBPC+hOu/N6zwk
 EHQca55TflY4rKRJJ1x0e/fVrB/VLBjdDp+873GVBk6QR0Edfgf8xMiA3+7Blxk8Cgd4
 GpJHm/ygqRoRav1uqQtcChmrJTaQCR4mDE8n9/WTY2dL9ImgU2qRxBTdic7Jy1xpirn9
 /8xkWsinBVSk1e+azXFZzPS9ujb+MIinGanT/ocxjdYNAyiQMEFC3wo9DLbNY2WW7JqD
 FLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797823603; x=1798428403;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E+ug7vpKnJveavgD5LOelrxS5OQZ2MZ1V7rP76PrLo0=;
 b=rh38okDkcaFQ8EHQsiHSdZlP3Viaf05q5q8dRB79O/RcUn/Wh1ckbw9RJl3teojTJT
 qgafityOPCGe75tkAg8JVhjZ96WADBqwjBAADgsLdfj31+hjn5BnP3iJ6LHQZLebr2+f
 N+ZiIslam27NunoNcieJZEZjz/mzB8lPWW7pz9OhwZY1zZ9boruJldpbLKb841QfNHT7
 Xfr8hyxqm+Cga9DCwrRpp04lBP1YUevxNHkrwvZuVJpK3Xoe6fBhMPpUViJ4/CmyEMgz
 SS59B7LgEwgwTzFjjCZOvYkTZ9pMeWoAmtampWOhfRSGS70l69Z69/TK+jHNQjrsk8ey
 YzgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFhXCuyq8DmPM1itma0eZLL56sVsh64thEezkHhHtnExq5XqJup0Pq3uK/nRiKA57El311jYkRw+NI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGyAvOGFtERQXVC0fUySYeUfhMyOEH3oCJaHjmLBpJLynNuCFZT
 9YAHTelPI7X0NV5qIk9OgkykeDJSQhydTrfks4B/YlUj31R0GWPSUW4/KFv0e+0DmmYUxuSrVRY
 P7Ca58oS8d//Z6oPMgu/LwbLx24WApTk=
X-Gm-Gg: AZFdTZd+7vHlFjGGi4LMzAVWdGMDF+Z7YSFP1IyoDgW3yY94ub0/Rp8F2HzIsmSMNcd
 1U0p7E/wjX1if2wFak6db3jRQ7XqHJeYYSk0BSQFpZiJ6i7rvhpmRLtv8jU8ySLDOlxMG2aUSJu
 ERDlFuM0o4NjRtZ2MJYrkbNgUSz2xK3i09QMDXodUwzC80j4YVSzhnRvoTNYChVg2sSH1j/bT5B
 LnfoAgz3ihBevNU5uWgqjACVW2pwzD9SNySCf0HdKTMOO9p/fkzSPK8Wrl9KZ0QXVZpmJrBNFGJ
 5vrsbtPw/+xOVTjKVgcn4WhqK1Ae6lyojUiPW0Rcl3BeimdfFtU/9PXqmrnuiNc2umwyrwfv7MB
 jqy+FsSUn2636lzlKj+Y3/ubjQKhqsp+wfQu2RVaYZGJPp1jo5rQE14gmg60jLeGWRgs9jjr0Sp
 wj3NmFqp4Z7QiwQMLejeXf2LUB4JK+Q1gzcEpkgoX6
X-Received: by 2002:a05:6820:1899:b0:71a:fec1:da41 with SMTP id
 006d021491bc7-72ecad222e9mr3831327eaf.37.1797823602763; Sun, 20 Dec 2026
 19:26:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220102128.1492541-1-wirsbf@gmail.com>
 <20261220102128.1492541-3-wirsbf@gmail.com>
In-Reply-To: <20261220102128.1492541-3-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 11:26:31 +0800
X-Gm-Features: Aa3M54rPo14CrxeJFCORn_bmsbmRjhWS0he1ZNnCj3L8LQZaq7LreO4ISN5nVp0
Message-ID: <CAKGbVbvX6Wvz-V3-8HjfVRRrriyrxgcStRa4QXvd1F8cijGRrg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] drm/lima: fix integer overflow in error task dump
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

On Sun, Dec 20, 2026 at 6:21=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_sched_build_error_task_list() sums the size of all task BOs in a
> u32, which can wrap with large BOs. kvmalloc() then returns an
> undersized buffer that the following memcpy() calls overflow.
>
> Compute the size in a u64 and skip the dump if the accumulated dump
> size would exceed INT_MAX, the kvmalloc() limit. This also keeps the
> u32 dev->dump.size from wrapping.
>
> Fixes: b78edd46f6a9 ("drm/lima: save task info dump when task fail")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
>  drivers/gpu/drm/lima/lima_sched.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_sched.c b/drivers/gpu/drm/lima/lim=
a_sched.c
> index 5e418ed39..2850f75bb 100644
> --- a/drivers/gpu/drm/lima/lima_sched.c
> +++ b/drivers/gpu/drm/lima/lima_sched.c
> @@ -281,7 +281,8 @@ static void lima_sched_build_error_task_list(struct l=
ima_sched_task *task)
>         struct lima_dump_chunk *chunk;
>         struct lima_dump_chunk_pid *pid_chunk;
>         struct lima_dump_chunk_buffer *buffer_chunk;
> -       u32 size, task_size, mem_size;
> +       u64 size;
> +       u32 task_size, mem_size;
>         int i;
>         struct iosys_map map;
>         int ret;
> @@ -308,6 +309,10 @@ static void lima_sched_build_error_task_list(struct =
lima_sched_task *task)
>                 size +=3D bo->heap_size ? bo->heap_size : lima_bo_size(bo=
);
>         }
>
> +       if (dev->dump.size + size + sizeof(struct lima_dump_task) +
> +           sizeof(*et) > INT_MAX)
> +               goto out;
> +
Mali4xx GPU has VM space less than 4G. It's possible to exceed only
when a task uses ~4G
buffer and add some metainfo. If you're really afraid the overflow,
just use u64 for task_size
and mem_size too, so kvmalloc just fail by itself instead of check by us.

>         task_size =3D size + sizeof(struct lima_dump_task);
>         mem_size =3D task_size + sizeof(*et);
>         et =3D kvmalloc(mem_size, GFP_KERNEL);
> --
> 2.56.1
>
