Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF47606A325
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7rjeblt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB3E510E76F;
	Sun, 20 Dec 2026 11:04:35 +0000 (UTC)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com
 [209.85.128.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE89A10E741
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 22:51:19 +0000 (UTC)
Received: by mail-yw1-f174.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so15674737b3.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 14:51:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797634279; cv=none;
 d=google.com; s=arc-20260327;
 b=DSmJJOx/yG3rlX8WrLyJMj/lZF8w5x/rATs2KtF/QRY+cQtNSM8cr4mBLhtzSD91+M
 e3tSfHrI1KI19OkfUPNwoOagLCOdZ0N+p6lXVN4T/0JDIjb5TZq5CuEXMvOb61PfLSJ2
 DPdRkEOshwnxwkLcfVVIcR7xOTxHk6IR6pBJ+YaqvYJQLbpiS5sFN6fjbJcaQEG0CLds
 6voVJYQvCLq9nB4mLXrgeevlOUzQv/JoN8cKnsI9qnwdtR3wERvR+IO2UfXi5hZvAyCe
 +pzrMBOWzX5CbLIncpz+kIBR0ocbLCd19Osqsf/U2FjJcmTeMqaLQzdF84JkUVZjSP9k
 6GlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
 fh=248GQd5bnO1arI3+DSi2D/pgwXsgyXYF9J93Hj4Ce3A=;
 b=Mum7Pu3ET9uKg5NUxdJYtUljfP5ldFid1RhOosJH5X8Q0Oq5KSM1Mi4EdfO+/XE7fV
 khaIUG/+5THoHzGOdUsgPNDt0PeD2m+qCR7o5twX/WnqaKA8nsOo+ck96MvlQGdTAFHt
 DgbliG4CNsfSeyrj6cnt4BCSMJM5W2STfVr98FyuhkAek305llvKUsEpjmWunsV/hjtV
 y5CPigmW2MfZ34EEiZFmL4JqzZLczcXT7L3D5WggisgrobhVxoK9YmsTGJnIbsgKUn4S
 SM+JwDea078jgs2sxYC2fGbkyyWUp03sKWA6zl9cb6zWeuV+7LPx3Y//RA5enf3ryL/B
 mM3Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797634279; x=1798239079; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
 b=p7rjeblttjDnI66Od3G17UWHIxfgEDU83Fw7Rw9fhfsrqR5Bf7GX6BvGDKjykaTvxH
 I6cCIMtXDEThzP8pOt+XKlCI0ImkcSAnBpyp8oNutRX/hp54uInY93gynvophONuVK5p
 dveD5dSr5L7mVEC42IS33KxtZJRwXQOgbpNM+8HMgSWRQUHq60akr63WJMw+tyCijv5Q
 bYhRyTgQeUDuTImUxnsSYPQDzpDss71cOCefeKlWDVxmBO2oe99JA0ASePengkHiie3k
 7Xuq/5Su80Gl5Df0pOpAq7JOLh33EvMc03TyFL/aMjBDw/5bhhlZLA1A9qK7HShV6Y4/
 1/Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797634279; x=1798239079;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0d3KsHvYkLZek4kURn43K3EXk3+jIJIDQ/IPKtv33Ts=;
 b=sT/I8dgZvt557fZTQPAMlcXPNR2raJsJHXeqceBqNrIoCndHBBJRfq7uunuZFODiAs
 Tf6E3bDnpU77c6yZpH3wIDzQXykR767M39ap7ctqIS3c0QMCtsIU7tVCH5L327r5DyPV
 1x9XcT6n/FIr/BydKQm+p/MEVlljv/PISkHTd+nmv7/L9gQNWkMWdxQmH6hOMTulpYmO
 OgOsJMP81Tzq5W7uFu+gxhF7Zf9rTIrapTiTa1IeCiWYDxqPdvcGM1KNOdrfhhz4wAZh
 2BKgj0hZg4/YePYZl2oqfJEKB4h9TJXtp2vRZwrlAQ8uNOkWAVNpCiUD3C4dREzH2tba
 nBxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEWHUzTvc+XUOV1Hu3qNUVEYysPJpB5g3gxObWMGbFRnCzHK88C69TBrmC3M+qm1fforDmNG5eEoJI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHXuNENrQbHGgeDCVhwnlCO2wntxJS0hrgE2Luob+EEGccputo7
 v1ntNAl3R8xm60vLLOqgV9wkyCD04lRk57qNoR+WoraT3/CuayzJhd0DMOV6Tfw1xhKaiDDsACf
 UUIezXPkJJquNgODtsQZR48l8pB74tXo=
X-Gm-Gg: AZFdTZfX+wjC9e5GCpkH0yICiR2UyLcEP/XD7UCjcl1p3B7prRnBsQ25F2U9dGtlb1f
 leHo6sK8+UAQrke+8B5Sh42tPFcDBGzseqBZWQfKq50oh2J5u4Pbir7eig6Gz8XXpLowzQo3+20
 xUYbv61HayXR8sfo9dRcba8bYveC4DKiuoUaIQ4R9MugZVvzwPnN/Mt8wsWJiX0MXwZ0sLYhnD4
 6EUgFaFWYns4LDq0KKQ001ccXflF+PZK2em2Z2tWUHzydu8/LDLMgiR+6zFey8eGgzskhL9QcAd
 rbqBacKKcYqiAQrz7Oxi16BGrVioAm7f/9PXu5WD2zq81N1LPYcfuGNX2soObDtglKVkAgi9cDH
 IycZlwy54bhBW7B14FOuxI9YmMlqDQ8qyFl+t6qZGip+pBRQyeDTCq71V6ALSMxVRR5kxB8tBg/
 qQQyl1AiqeDbRmgatbpgvIpGAAnZ2jgz4+b/B3CHRqWFkVup39WSFvtRLRg8JSIEcFwDSII4FxJ
 Crt3cBv5ZclGldFWIQEuoftZ42EO+7AkJw9uubp+qQCDDQL2p+1OMliSZI=
X-Received: by 2002:a05:690c:e189:10b0:8b8:e345:7378 with SMTP id
 00721157ae682-8b8e3457563mr286237b3.35.1797634278566; Fri, 18 Dec 2026
 14:51:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218215027.21486-1-janlugt@gmail.com>
 <20261218215027.21486-4-janlugt@gmail.com>
 <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
In-Reply-To: <CAPM=9tz9hMPg1RHcvgVZuRLwvwqTWqcdcs9e=x0mwtksn24VoQ@mail.gmail.com>
From: Jan van der Lugt <janlugt@gmail.com>
Date: Fri, 18 Dec 2026 23:51:07 +0100
X-Gm-Features: Aa3M54oeoYXJRiEuNlzaMnR8NXinI3oE2tCJpk_WLbttm29i3rlnZwt1gFFxIc0
Message-ID: <CAMOYj4BttKAYVGV07EV_TsMepuGCNeF5zOcJNfV3baZTKMgzNA@mail.gmail.com>
Subject: Re: [PATCH 3/4] drm/nouveau: don't wait for idle when a BO gets its
 first backing
To: Dave Airlie <airlied@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Lyude Paul <lyude.paul@maintainer.cc>, 
 nouveau@lists.freedesktop.org, Dave Airlie <airlied@redhat.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Maxime Ripard <mripard@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Timur Tabi <ttabi@nvidia.com>, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, stable@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000009c2e320662f058c1"
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000009c2e320662f058c1
Content-Type: text/plain; charset="UTF-8"

Great! I worked on this last week, when that patch wasn't posted yet, but I
probably would have missed it anyway until it would've been merged :-)
Assuming that patch goes through, mine can be dropped.

On Fri, 18 Dec 2026 at 23:44, Dave Airlie <airlied@gmail.com> wrote:

> At least this one we've had patches on the list in the last week for this
>
>
> https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com/T/#t
>
> Dave.
>
>
> On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt <janlugt@gmail.com> wrote:
> >
> > Since commit b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI"),
> > buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM's
> > reservation object, which also holds the fences of all GPU work
> > submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()
> > unconditionally, so moving such a buffer waits for all outstanding GPU
> > work in the VM, even when nothing on the GPU can be using the buffer:
> > when it has no backing memory yet, or when it moves from SYSTEM to TT.
> >
> > ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While a
> > long-running job is in flight, creating a new buffer therefore fails,
> > and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMORY
> > in NVK).
> >
> > Skip the wait when the buffer has no previous placement, or when it
> > moves out of SYSTEM placement into TT or has no pages allocated yet. In
> > those cases the GPU cannot have pending accesses to the buffer's memory.
> >
> > Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp
> > benchmark whose compute jobs run for more than 15 seconds failed with
> > VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.
> >
> > The cause was found and this patch and commit message were written with
> > the help of an AI coding assistant; the testing above was done on real
> > hardware.
> >
> > Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
> > Cc: stable@vger.kernel.org # v6.6+
> > Signed-off-by: Jan van der Lugt <janlugt@gmail.com>
> > ---
> >  drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---
> >  1 file changed, 6 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c
> b/drivers/gpu/drm/nouveau/nouveau_bo.c
> > index 6dcb92575eb4..a5bfeac0870b 100644
> > --- a/drivers/gpu/drm/nouveau/nouveau_bo.c
> > +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c
> > @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo,
> bool evict,
> >
> >         drm_gpuvm_bo_gem_evict(obj, evict);
> >         nouveau_bo_move_ntfy(bo, new_reg);
> > -       ret = ttm_bo_wait_ctx(bo, ctx);
> > -       if (ret)
> > -               goto out_ntfy;
> > +       if (old_reg && !(old_reg->mem_type == TTM_PL_SYSTEM &&
> > +                        (!bo->ttm || new_reg->mem_type == TTM_PL_TT))) {
> > +               ret = ttm_bo_wait_ctx(bo, ctx);
> > +               if (ret)
> > +                       goto out_ntfy;
> > +       }
> >
> >         if (drm->client.device.info.family < NV_DEVICE_INFO_V0_TESLA) {
> >                 ret = nouveau_bo_vm_bind(bo, new_reg, &new_tile);
> > --
> > 2.50.1 (Apple Git-155)
> >
>

--0000000000009c2e320662f058c1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Great! I worked on this last week, when that patch wasn&#3=
9;t posted yet, but I probably would have missed it anyway until it would&#=
39;ve been merged :-) Assuming that patch goes through, mine can be dropped=
.</div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr=
" class=3D"gmail_attr">On Fri, 18 Dec 2026 at 23:44, Dave Airlie &lt;<a hre=
f=3D"mailto:airlied@gmail.com">airlied@gmail.com</a>&gt; wrote:<br></div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">At least this one we&#39;ve=
 had patches on the list in the last week for this<br>
<br>
<a href=3D"https://lore.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17=
adcaaedddc@redhat.com/T/#t" rel=3D"noreferrer" target=3D"_blank">https://lo=
re.kernel.org/nouveau/20261217-nouveau-bo-wait-v5-0-17adcaaedddc@redhat.com=
/T/#t</a><br>
<br>
Dave.<br>
<br>
<br>
On Sat, 19 Dec 2026 at 07:51, Jan van der Lugt &lt;<a href=3D"mailto:janlug=
t@gmail.com" target=3D"_blank">janlugt@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; Since commit b88baab82871 (&quot;drm/nouveau: implement new VM_BIND uA=
PI&quot;),<br>
&gt; buffers created with NOUVEAU_GEM_DOMAIN_NO_SHARE use the VM&#39;s<br>
&gt; reservation object, which also holds the fences of all GPU work<br>
&gt; submitted in that VM. nouveau_bo_move() calls ttm_bo_wait_ctx()<br>
&gt; unconditionally, so moving such a buffer waits for all outstanding GPU=
<br>
&gt; work in the VM, even when nothing on the GPU can be using the buffer:<=
br>
&gt; when it has no backing memory yet, or when it moves from SYSTEM to TT.=
<br>
&gt;<br>
&gt; ttm_bo_wait_ctx() gives up after 15 seconds and returns -EBUSY. While =
a<br>
&gt; long-running job is in flight, creating a new buffer therefore fails,<=
br>
&gt; and userspace sees an out-of-memory error (VK_ERROR_OUT_OF_DEVICE_MEMO=
RY<br>
&gt; in NVK).<br>
&gt;<br>
&gt; Skip the wait when the buffer has no previous placement, or when it<br=
>
&gt; moves out of SYSTEM placement into TT or has no pages allocated yet. I=
n<br>
&gt; those cases the GPU cannot have pending accesses to the buffer&#39;s m=
emory.<br>
&gt;<br>
&gt; Tested on a Jetson TX2 (Tegra186, GP10B) with NVK: a llama.cpp<br>
&gt; benchmark whose compute jobs run for more than 15 seconds failed with<=
br>
&gt; VK_ERROR_OUT_OF_DEVICE_MEMORY; with this patch it completes.<br>
&gt;<br>
&gt; The cause was found and this patch and commit message were written wit=
h<br>
&gt; the help of an AI coding assistant; the testing above was done on real=
<br>
&gt; hardware.<br>
&gt;<br>
&gt; Fixes: b88baab82871 (&quot;drm/nouveau: implement new VM_BIND uAPI&quo=
t;)<br>
&gt; Cc: <a href=3D"mailto:stable@vger.kernel.org" target=3D"_blank">stable=
@vger.kernel.org</a> # v6.6+<br>
&gt; Signed-off-by: Jan van der Lugt &lt;<a href=3D"mailto:janlugt@gmail.co=
m" target=3D"_blank">janlugt@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 drivers/gpu/drm/nouveau/nouveau_bo.c | 9 ++++++---<br>
&gt;=C2=A0 1 file changed, 6 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/drivers/gpu/drm/nouveau/nouveau_bo.c b/drivers/gpu/drm/no=
uveau/nouveau_bo.c<br>
&gt; index 6dcb92575eb4..a5bfeac0870b 100644<br>
&gt; --- a/drivers/gpu/drm/nouveau/nouveau_bo.c<br>
&gt; +++ b/drivers/gpu/drm/nouveau/nouveau_bo.c<br>
&gt; @@ -1162,9 +1162,12 @@ nouveau_bo_move(struct ttm_buffer_object *bo, b=
ool evict,<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0drm_gpuvm_bo_gem_evict(obj, evict);<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nouveau_bo_move_ntfy(bo, new_reg);<br=
>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D ttm_bo_wait_ctx(bo, ctx);<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto out_ntfy;=
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (old_reg &amp;&amp; !(old_reg-&gt;mem_t=
ype =3D=3D TTM_PL_SYSTEM &amp;&amp;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 (!bo-&gt;ttm || new_reg-&gt;mem_type =3D=3D TTM_PL_TT))) {<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D ttm_bo=
_wait_ctx(bo, ctx);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (ret)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0goto out_ntfy;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (drm-&gt;<a href=3D"http://client.=
device.info" target=3D"_blank">client.device.info</a>.family &lt; NV_DEVICE=
_INFO_V0_TESLA) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =3D n=
ouveau_bo_vm_bind(bo, new_reg, &amp;new_tile);<br>
&gt; --<br>
&gt; 2.50.1 (Apple Git-155)<br>
&gt;<br>
</blockquote></div>

--0000000000009c2e320662f058c1--
