Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069C1606A338
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ooH1gQJU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0807C10F240;
	Mon, 21 Dec 2026 09:14:33 +0000 (UTC)
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com
 [209.85.161.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32F6410F25A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:14:25 +0000 (UTC)
Received: by mail-oo1-f54.google.com with SMTP id
 006d021491bc7-71ad5f20016so2711341eaf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797844464; cv=none;
 d=google.com; s=arc-20260327;
 b=ktlxbX1W35SZWM3hkzXLDCmB62RCDDwDSKCWqejbPaT0zBe513LUfyxP9dHJ2bc5iM
 l76oUQ06bMbavfWmbuBY4ltOYUaQxobVtygXm1gHoP6Jp/a0Lh/m2429TGCmzIPNo/+N
 u7j3kq/+lhR3meczjr53GTJDvRgiH7EX22QrZzvbvwmUiCl4WSlxZCErEP96+HYFOMmb
 Oarm3vJNccje298+Lhw0LY+VJW4ka1t0tiNQuXVMRNsWhYu7psCCwiS6Mnmsh/k63oGA
 gWdKC90qe8yH88ArXFQEpDU/PhQsJFS4l31WhSHoe5i7CU98+si4y94zSpHxk46ANNBj
 BlnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
 fh=rCmFnDG4+jRM6BZ+OuewKuTM+TDHi59S5fhZgsUwVy4=;
 b=D3gk+Gw8cUHEcFwhkUYbzCGlfgDdusJmCuVSNacu2p5QEZoMQUzZi3BNuJTk5wWl9S
 qQL4Hd85bCWnfTFeSw7LG/zqphcj9qUvR1tmpwxU9nFTN2LE/KO1gcaUB9ca1H9fOcR7
 hDIQHgb7KmcKk6be3APgCiN+gM/CknYvwJku1ASwgiVmV94ex4YI1rfQchvWb7kQlk9b
 NdZS8lQ3Ra4Uqx2PdwKwfofI3sLAWHiJfdghFDycgtg1UTQr+XCQmUrYnvjJVbSP4tko
 jszY17OMzXQsKvPu/m9phQp6wKJva8FYQ1TFcztA/GmGkr21MMpBeIJoEkrXwoZX0wmO
 xSxA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844464; x=1798449264; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
 b=ooH1gQJUSUblycQQuHD7RrRiZymGNWnGRWRcTd4BSrhtvJ1zgLRUmn5xTAycieMQNt
 LtA0ewTxYHA7rgiXhfwtMlbUpx3T6wWbcaK72XU9ghSWX0QJLqL3sSPCHhM6LUG+2WFo
 p1GBkH1o1rEpCwEpTyNKbGkN+nUCz1+Q27WmzUW4JiCzSVZXmI+5XSlwVSoUbSiY1zxp
 hmcS7eUAZXp+A2m5DsYFxsnqArsj4t0r7mfgDoDE+8NlXR6v5eR1J08U4RfYCBTlHsYL
 HMWFZpkFejECHU06GbNM25NyuHUf4Gy5LEUsQsSlxsX7lux1T0DF7CJ9nrGcVdvv71nA
 JMAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844464; x=1798449264;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iGtkbRagATPw1shFLQL1BFBXr+GHKRssXCg9Kl+o3Ps=;
 b=rnJBfXNspakwHXML+e4CAIS6YNuXwqX1DO+WhBTSMF1ILE7+AlosOPWNctqWuMgdFe
 K3uuPJHw9pPFAUeM7ckyraYMxpJR64+09XF4/Sqeuv3QnCdA711Yx7St86WNRScQ8lIQ
 KI/VGc1eSthWITMvzjn1KqWTpCx+ZTfWWNkFqXUywaI7ih3IUqgEnS1rgjWdGLJt9mWl
 MqTGMvnObpJAc5Jq10ZUHSGEtWn7tjpU8QRRuhxZdZZVxtpnpu2UJq6HuuYoUJjbVTgT
 f0cSxeHNkWJPb96zAShZUyk4abV69PKT+qD/SM6NsNcQBHpMXGWNDMIc7yW45dqA91Oa
 /fQA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZfkNdq6T786M+rDTJuUia7fyKd/yhOEGIVWjwVbv2FqtrubUgzF6NTwFHw8Tb2ClcNWeNckARG2I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXBuXA9Cg6YQvS3DG3f7d5FNYv9BqczxzgVZCI2jw5Jg1C27o7
 8MikyOW8b6WXWa5ZEi06INFW4ruFHk3NyZkxz3gZhYQJK43Wg0pf2cOTce9wqBHtegIHv5MQONk
 OB+uhDljxSQqXalgqky5sDj2a44DtRZ0=
X-Gm-Gg: AZFdTZfRyiBCmsVYfQ3p5ebHt5+l8w2gKzoJcK6Y6+HofLMwOXMH+djx402eGfk5yIU
 F5hPMXRWbdcNaPMHUt/uczjZcrWX2Kz0l8CUdxV2ofF30o/wC+vhpbjKIFdsiW9jkB0zFbRO0PX
 BKgSmWFVqVjV4TvKn1A+PbuiqOGpZydkrnWWtCzy+P9qPCvDZnSyKOAByO1QcWMWmLfOki8NsbC
 GO8YMPQOBQOKoX2pSH8RDALkDFNwXSWWijdVzqGIWui77WKUoVASwMufpqw4WBkD/b+g32Na2qW
 2bLEVWU1xGFpRd3alJVsp5tqquw/HIEtW4fteWfrUdzCJqvGshTKyfPHjg8GbjRT/6y5GRDS4YY
 Whs1oazmaXog6G2g0CoSMJdHSJofSFyZ8/slgicy13vFyfBc3MESCLwwYLNdCbo/gis02FRVDVE
 Stp1VUo/46Gc6ep1wxc21MPE5sR3C/V6ivd+8=
X-Received: by 2002:a05:6820:2019:b0:72b:2fc8:134e with SMTP id
 006d021491bc7-72eca935201mr4598460eaf.37.1797844464011; Mon, 21 Dec 2026
 01:14:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261220105010.1509884-1-wirsbf@gmail.com>
In-Reply-To: <20261220105010.1509884-1-wirsbf@gmail.com>
From: Qiang Yu <yuq825@gmail.com>
Date: Mon, 21 Dec 2026 17:14:12 +0800
X-Gm-Features: Aa3M54oqG-FWcrAdFDo0AOAmd4FeLPkX7nG_RMtp89sYeNKa7WZH6ckZBlO0WpA
Message-ID: <CAKGbVbstg7tuMYO=84Ep6b8skpua0_nEpcz6yDGAembqiEhUvA@mail.gmail.com>
Subject: Re: [PATCH v2] drm/lima: serialize heap buffer expansion with bo->lock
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

On Sun, Dec 20, 2026 at 6:50=E2=80=AFPM Li Sheng <wirsbf@gmail.com> wrote:
>
> lima_heap_alloc() replaces bo->base.sgt and updates bo->heap_size
> without holding bo->lock, while lima_vm_bo_add() and lima_vm_bo_del()
> on another VM sharing the heap BO (e.g. via PRIME import) use them
> under bo->lock. This can result in a scatterlist use-after-free, a NULL
> pointer dereference, or stale GPU MMU mappings.
>
heap buffer is not supposed to be shared across different process and VM.
It's only used by a single task stream.

> Hold bo->lock across the sgt replacement, the GPU VM mapping and the
> heap_size update, and make lima_vm_map_bo() expect it to be held. Also
> make lima_vm_bo_add() fail if a previous expansion left bo->base.sgt
> NULL.
>
> Fixes: 6aebc51d7aef ("drm/lima: support heap buffer creation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> v2:
> - Resend after v1 was not received by the maintainer.
> - Keep lima_vm_map_bo() name instead of renaming to lima_vm_map_bo_locked=
(),
>   since it has a single caller and asserts bo->lock via lockdep.
>
> Note: separately, if a shared heap BO grows across a block-table
> boundary in one VM, lima_vm_bo_del() on another VM can dereference a
> NULL vm->bts[pbe].cpu. I'll send a follow-up once you indicate a
> preferred approach (guard bts[pbe].cpu, track per-VM mapped size, or
> disallow sharing heap BOs).
>
>  drivers/gpu/drm/lima/lima_gem.c |  3 +++
>  drivers/gpu/drm/lima/lima_vm.c  | 17 ++++++++---------
>  2 files changed, 11 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_=
gem.c
> index 97e1dc541..7c075a773 100644
> --- a/drivers/gpu/drm/lima/lima_gem.c
> +++ b/drivers/gpu/drm/lima/lima_gem.c
> @@ -69,6 +69,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm =
*vm)
>         if (ret)
>                 return ret;
>
> +       mutex_lock(&bo->lock);
>         if (bo->base.sgt) {
>                 dma_unmap_sgtable(dev, bo->base.sgt, DMA_BIDIRECTIONAL, 0=
);
>                 sg_free_table(bo->base.sgt);
> @@ -93,6 +94,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_vm =
*vm)
>         }
>
>         bo->heap_size =3D new_size;
> +       mutex_unlock(&bo->lock);
>         return 0;
>
>  err_out2:
> @@ -101,6 +103,7 @@ int lima_heap_alloc(struct lima_bo *bo, struct lima_v=
m *vm)
>         kfree(bo->base.sgt);
>         bo->base.sgt =3D NULL;
>  err_out0:
> +       mutex_unlock(&bo->lock);
>         sg_free_table(&sgt);
>         return ret;
>  }
> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c..fe904f9fd 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_b=
o *bo, bool create)
>                 return -ENOENT;
>         }
>
> +       if (!bo->base.sgt) {
> +               err =3D -ENOMEM;
> +               goto err_out0;
> +       }
> +
>         bo_va =3D kzalloc_obj(*bo_va);
>         if (!bo_va) {
>                 err =3D -ENOMEM;
> @@ -287,13 +292,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_=
bo *bo, int pageoff)
>         int offset =3D 0, err;
>         u32 base;
>
> -       mutex_lock(&bo->lock);
> +       lockdep_assert_held(&bo->lock);
>
>         bo_va =3D lima_vm_bo_find(vm, bo);
> -       if (!bo_va) {
> -               err =3D -ENOENT;
> -               goto err_out0;
> -       }
> +       if (!bo_va)
> +               return -ENOENT;
>
>         mutex_lock(&vm->lock);
>
> @@ -308,15 +311,11 @@ int lima_vm_map_bo(struct lima_vm *vm, struct lima_=
bo *bo, int pageoff)
>         }
>
>         mutex_unlock(&vm->lock);
> -
> -       mutex_unlock(&bo->lock);
>         return 0;
>
>  err_out1:
>         if (offset)
>                 lima_vm_unmap_range(vm, base, base + offset - 1);
>         mutex_unlock(&vm->lock);
> -err_out0:
> -       mutex_unlock(&bo->lock);
>         return err;
>  }
> --
> 2.56.1
