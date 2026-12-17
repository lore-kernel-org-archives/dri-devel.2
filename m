Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7240606A334
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:32:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvX6bfBb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01F3F10E93E;
	Thu, 17 Dec 2026 15:32:24 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A6B010E93E
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:32:18 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so1035857c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 07:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521537; cv=none;
 d=google.com; s=arc-20260327;
 b=sHG0IdVbUOKUkK77vyiIeumislnmNUHKYJ0q3EDweosWchMkzB08WXU8J+T5kCUgU1
 pz5A9+YDU3niNhswh0b9Q//2CLnxsomESKHGx8Lbgvc8aGJksXInsrxmRlYTUfKfjVH1
 EgvWMZDneutcw1nHROXDWW5bpE8JriyUiWTXxd4DHmgXYsXkfFCKS7GESLnZU24pc8lP
 RGJ3VrFl7CnK0g6bGvoo1H3IOiUo3R2lgvIF1IEmOxZVbnJboHzvWywvyIcdILIWBP3g
 JQD7SM1CmChZfUMezTH+YG6U4VgmhaCHy9+hS9Ruw3pSxVnz5O/X26Adddh84S/cets7
 1rtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
 fh=PHfknWnNimnH3ZogwqTxI6kaUAXJKOf9Jvtcd6wzMHw=;
 b=ChbegMqcy2pfk35mVqrVyIvry7tkvDGXZB46anw7emCWoH8HEVUgi525bp/BHwcq+c
 BKwhzLbHtU+d2Z/3imM+gbwb3f8qIXt0ovW8vh9yhdUbxOyFdO+bogcd1Y1Gkd282b2F
 kG5rhy5sKb4/2HDYZgwdzibjQx4I3wqyTSorsOgk2kn3l79hKiSuLi/M4DB1anFT3Vnb
 zaJ+n82Hi8GIqGcKf4uHxbLmU3zgpo8KHXAa5ASIOdE0XB3EdoaySS31iGJ10c3Z+cKt
 cV7dEjZwRTpN+2GLiLrBtnmbRbX8m72sLoC9LYYSiq4oVP1W0WaukzM+pA/wuMMSgCeo
 /WHA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797521537; x=1798126337;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
 b=CvX6bfBbTkwQtPAtbWxitMumTSGkjWAxbYtTHtbJlD52lkfVcJTKgUzBgXrULx25Ml
 UT3yTsk2ydGuOfWExjt8vScpGLhmJba4373bzx4qBAEOfZP3p8jafElMHUJ2iWN/Fhoj
 Egz9qv6XsjP6Ya3lSAPvDyltcXp+ettv0c8C0tBwuUrIMTGxCYmwPxloRJaWKmDBVXxa
 omxFEIa4F0/+j5VcHFOQRAm42XdyZfOp6xfg0meMLrg3YW0ZIYUF0FT5Z95hcJTE+90K
 lB+PTwWnXsY3/c5zE4jkdMnOy35Jrkv7pRTukB5OvQdvSWCmmupqXdZoqt72qBAxXaUZ
 rbfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797521537; x=1798126337;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Yszv7sIbmH1n7gRVt4mnLxYlmxry2kMgt52/IspciIs=;
 b=hYhsIoUgpbnFLNjSj/1ylJSeRxPSwgUDgIzegC3MNr8tbl+kGH53Mw5DzkHwnqnziH
 MjxQWPxEu5ZwYv/h+gbyE9dC30y6LJdfiF3UalgFy70JJ5wrICaJj4c/smRDvZFehl4R
 iTXq2FdH9vy1APFtYSi3m4A7+x1P6a64Q0zKpExUoitT+L4Ird7Gnjj0ZDobklZ8rlSi
 FF3POw1uihuYhkuPJ0m68GetvmmS8DnTPKtcG2rGJ4aIyO0ccA/iCh6dTXMFFbqgjDNU
 hiom+9EyQ8wVQA47Qus85lo1zsQdoGIYTl9O66mLuXDv0aA6u92yUrgVfEaShaiPPIvR
 BxmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEZbvuGHZTu7QvGTR7vtGN3jhmmvfaVo+0bLldiPOKRtkIXNhL64aR15ySZJKI/ypC4H5U01xBFVQg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEKqKVJ6Unsav2ooXJxz1s+Ke3O7MxaLkT/B/u+OKjbSvznfwyo
 YeTTSRlIB6pDYe7y+YygesUZ1Crg7jOokf9uMMD1ZQjbQaaf8lVSJtbYBFEJDGcxOimTEWPuvZz
 FR5dPOuLK4IG+NMtu68Z/kyFdSD6dK1cnKshfGSgA
X-Gm-Gg: AZFdTZeIMrQL5o38OBjdyPt1vUV0P23RUUsOSIm4nYDsuUk6ZM7bJ3D2+40q8mksGUC
 8nTlYmb/s4ZeDX5hQApD6pQs5PWhS0B2cEdXoBUjCmUo1dH6uRFUy30qNF9Hcc1euPNsYTtBCx/
 ByBdNOEBEfhYSuYm9t8F5jaAZjatSm3ZmZZY5fzST7jVsWsE36MBM6V1eRdXtfgNwbbVHzt1nkM
 d+c4TM0kAWrPn5ir9S5eQkOhT80gej/MHyprVhPLM7EGRA3IXd3kynuo6wCfJd+qn9MJOwRfBtC
 PMt4AvWdInMmUchIeSyiNNLJ02yhBzR/MdlkCy5hqNy/MExdstcX2UGEuwnxc46uRAzWoMyU8f4
 oLCNEoCamD2EH7nTUizsNNQQQDiKbI8TGcyRihK//6btYnUO4qntZHKttUL5CuwRlABzOocIQYV
 k=
X-Received: by 2002:a05:701b:4512:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1bc09e49fd4mr1845612c88.30.1797521535598; Thu, 17 Dec 2026
 07:32:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207133807.3175503-1-matt@readmodwrite.com>
 <20261207133807.3175503-10-matt@readmodwrite.com>
In-Reply-To: <20261207133807.3175503-10-matt@readmodwrite.com>
From: Alexander Potapenko <glider@google.com>
Date: Thu, 17 Dec 2026 16:31:37 +0100
X-Gm-Features: Aa3M54oW-PplB7I6UxhD9_s_YjqRdE1JvKVYTuEZMUxmiNNVmIMFbis0Z84zliQ
Message-ID: <CAG_fn=Whhh-CZu3qZEgDE6GwEuPRgK4w8HBAnqPABH407pTWMA@mail.gmail.com>
Subject: Re: [PATCH v5 09/10] stackdepot: Store compressed frames in stack
 records
To: Matt Fleming <matt@readmodwrite.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>,
 Oscar Salvador <osalvador@suse.de>, Vlastimil Babka <vbabka@kernel.org>,
 Harry Yoo <harry@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@intel.com>, Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Omar Sandoval <osandov@osandov.com>, 
 Caleb Kan <calebkan1106@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org, 
 kernel-team@cloudflare.com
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 7, 2026 at 2:38=E2=80=AFPM Matt Fleming <matt@readmodwrite.com>=
 wrote:
>
> From: Matt Fleming <mfleming@cloudflare.com>
>
> On KASAN machines stack depot can exhaust stack_depot_max_pools. On
> 64-bit kernels, kernel and module text addresses can be losslessly
> stored as signed 32-bit offsets from _stext, thereby reducing the
> number of pools and saving memory.
>
> When every frame of a persistent record is within +/-2 GiB of _stext,
> store the 32-bit offsets in a new 'compressed_entries' union member and
> mark the record STACK_RECORD_COMPRESSED. Narrow 'size' to u16 and add a
> u16 'flags' field so the 32-byte header size is unchanged
> (CONFIG_STACKDEPOT_MAX_FRAMES is at most 256). A record with any frame
> that cannot be compressed keeps all its frames uncompressed.
>
> Evictable records (saved with STACK_DEPOT_FLAG_GET) are not compressed
> because those records always allocate the maximum size anyway and
> compressing frames doesn't shrink the allocation.
>
> The hash is still computed over the uncompressed frames, so identical
> traces deduplicate regardless of representation.
>
> Record sizes for common frame counts:
>
>   frames   uncompressed   compressed   reduction
>   ------   ------------   ----------   ---------
>        8           96 B         64 B       33.3%
>       16          160 B         96 B       40.0%
>       28          256 B        144 B       43.8%
>       32          288 B        160 B       44.4%
>       64          544 B        288 B       47.1%
>
> On production KASAN hosts this reduced the number of stack depot pools
> per 1000 stacks:
>
>   arch     uncompressed   compressed   saving
>   ------   ------------   ----------   ------
>   x86-64          15.80         9.25    41.5%
>   arm64           15.97        11.64    27.1%
>
> arm64 saves less because we run a lot of BPF programs whose code
> addresses can't be compressed.
>
> Suggested-by: Marco Elver <elver@google.com>
> Signed-off-by: Matt Fleming <mfleming@cloudflare.com>

Please address the Sashiko finding and the KMSAN nits below.

Reviewed-by: Alexander Potapenko <glider@google.com>


> @@ -833,9 +907,15 @@ EXPORT_SYMBOL_GPL(stack_depot_put);
>  void stack_depot_print(depot_stack_handle_t handle)
>  {
>         struct stack_record *stack =3D depot_print_fetch(handle);
> +       unsigned long frame;
>
> -       if (stack)
> -               stack_trace_print(stack->entries, stack->size, 0);
> +       if (!stack)
> +               return;
> +       for (unsigned int i =3D 0; i < stack->size; i++) {
> +               frame =3D depot_stack_entry(stack, i);
> +               kmsan_unpoison_memory(&frame, sizeof(frame));
> +               stack_trace_print(&frame, 1, 0);
> +       }

Nothing poisons `frame` between the loop iterations, so it's okay to
only call kmsan_unpoison_memory() once before the loop.

>  }
>  EXPORT_SYMBOL_GPL(stack_depot_print);
>
> @@ -843,9 +923,23 @@ int stack_depot_snprint(depot_stack_handle_t handle,=
 char *buf, size_t size,
>                        int spaces)
>  {
>         struct stack_record *stack =3D depot_print_fetch(handle);
> +       unsigned int generated, total =3D 0;
> +       unsigned long frame;
>
> -       return stack ? stack_trace_snprint(buf, size, stack->entries,
> -                                          stack->size, spaces) : 0;
> +       if (!stack)
> +               return 0;
> +       for (unsigned int i =3D 0; i < stack->size && size; i++) {
> +               frame =3D depot_stack_entry(stack, i);
> +               kmsan_unpoison_memory(&frame, sizeof(frame));

Ditto
