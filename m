Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E20606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cgQKEE1D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F39B2112564;
	Wed, 16 Dec 2026 08:34:49 +0000 (UTC)
Received: from mail-qk2-f8.google.com (mail-qk2-f8.google.com [74.125.230.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2197310E85D
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:17:39 +0000 (UTC)
Received: by mail-qk2-f8.google.com with SMTP id
 af79cd13be357-94c6de10494so77768585a.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:17:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797409058; cv=none;
 d=google.com; s=arc-20260327;
 b=s7jKErsDc8A6gjWbQYNzGK19cg1JYorPgRGqcieOQWoIdD7u3X3jisTfKxWVg1fjIw
 saVS2BWz6eJXtOJQJBjgnt6a8ZJgCIUrd9VlkrzMkGm4WJrPUQrBnW8JzXB6jSRtbMxm
 Ekqj4u+wEmqAO1VyIOvpd9zQCaJSQO6V4NyDjCDdf3z2UulrD2F+1+L/MRbhIkUPS3Vr
 N1+usc8ZISTK3YsKpjLKrj+5Hn1Ek6CoedpSsQBgHe7zONt6v8aHAedhhNRJYFv7POON
 ul1V47w6RWBi79NoQSg6vEHsTd6bqsY0VPslH3fWY0ax1YlXjMpPuKdjl7LsA5jGx7bm
 4dSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
 fh=XlBxMrwvdFvgvYDigc7pTh9YH27O6Gjra0hDAtJ1lj0=;
 b=H8qzT02NBYxlk0AEX9zeheF3f1GGO6cTs88NykTaVYg3/FKbSeP6fRjzZ/zm+gEFHa
 itpZ9V4lzSGMmv8MkBapOS/irvu2GRcPo/pTGmYZkoxye+4uDNwS9t5D7mzhgYTxafqK
 xzMQmqP7gEC785DPM89jzxMwDKU4T3AZvZyoyWQj0vOMkD3we0IO50FnCfkeqMQID1dO
 bs8bsnt9ukomBqx58uNcebKDEaZroxm24h6bBRchimPwwkP6ZxDzUVfla/oubMlRPysY
 vYWiLJ91qJZqV/iCRc1xA8oDzpfYzl+OKprC26PirpoC1ISbqZ10WXX8ibBZ82xYLP8/
 P2Mg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797409058; x=1798013858; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
 b=cgQKEE1DJCOI4+TfSiZu+wIomvjUr2ST5cypNHs+OuiOUhcof0ae7YuYVjfTqiWVzS
 YmPW5ZK4MUntnCrRbOz+UGwqtB+uUKeTXDd8qj60hOiGuQSYGscOgDS0F1KzqcrH2hvq
 ixJUQ17IV0BrrrE9eAIDNTQK25W6C8oOG+U/IOj9pTns69h3RWhLg/YQwnWF6YJKY3l4
 ialaIjCltH4MJBpRFA5qV1OufJft1BrKzFr7wQiBBYQc0XVbmm/iDXtQ8Rzu8pD9FEx0
 MOeCEuVDSmL4zHz6Yjaj8buCwj/3/SK0lWUj7j8GEJ+Zx1LYQgcVqajbscla8x5OCnDr
 +vyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797409058; x=1798013858;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gTA4x9IIppgxvxnrndrLLYAXxPVapW1OABjUYYD9180=;
 b=FBquOGfrUolbbrKShgqfeP7+EO3yh12azAtrssH4sWuuEPKgcznsZ6gR84rhmgBozz
 MpbYKbx/pwzKg2PugP2bgl3+5BkGpZ0j0m5qjt/IPWf4GEvZ4y4TNchrDxHtgimAzSFA
 5i05Xwvgl/ltmzcHkMDyMaWkzlNTt1Z48jVQ4fNODltxf+1AUMa8WQwMbfS/k62NCdis
 KbnNvlQJsit6kt7F5svfrtXyGeCPHu94j1RruhBbXwgjbW1ekW/Eb8tLumfWBOETJ0HK
 nfRaCXxn/xuDtzk1rcYYJH2eGgaoQQIA1Xk2jZPvWGkiHbLbVLl17Jds1t2AYNVxUx70
 BoPw==
X-Forwarded-Encrypted: i=1;
 AL+hErFiZlyfnSvTOmlNGClJozIQj5xqKBRQdusG80skknGLD4gYTZYiwFxYaJdpZ4wK9DDp7LPFZfy/AhY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFzABBMhn2SGxDK6a/4K177pbeK9bFUhaSC4sVaVy3w2PB2S+Yz
 zBsiy7cTQLFznaLKU2RnEgV3/k9WQyOp+FI5iaR44zcsKYHOEZfNWsL/D0p1erY7uRb6I5gmuc/
 urNLINc3tYw2lTHTMh8MiEwiwhee5rlI=
X-Gm-Gg: AZFdTZdIonxLBY7TB20GrIE/XIML5GexBW4UeVy22U/jwVAlWv05QVrT17YF3pfbQ58
 SsGcYMNqauXDC3VdB2giP4XQWQcJDqDlzWVi9snjTmsE+MFtzS6ndsuTOII+8cZF447iNgqpEI8
 gpth+v3CAlBZpAUM0U/yk+7jiMrKzawRDYeN4LykdPQ94dKs7xhSOrYoCwFFeIdFc0UpAsrknmt
 HGW3lp4sScUdNflRxSK+/4Opc3UcBPJXxlKYSW3ZFypmCNEVn5ajrBI5FMuTCdCXhwTggXeoowG
 OJmRJglQimMwrWCOAxI5cqJWFAbYEsAJaSCU1rP2jvfYf433gXHHdagO31sFGDv5mxvkRatHnu+
 KRCTTgRDu1lCwpPn88iHOJQyzhYJ53grNiI1Ea3TPu6KYrfMu58JtKHGj60I=
X-Received: by 2002:a05:620a:4543:b0:949:caf1:48d2 with SMTP id
 af79cd13be357-94d48e6a3femr356553885a.45.1797409057902; Wed, 16 Dec 2026
 00:17:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208051021.17816-1-yigejiang86@gmail.com>
 <61150b23-cf93-4575-a7ad-2d7467eddfa8@igalia.com>
In-Reply-To: <61150b23-cf93-4575-a7ad-2d7467eddfa8@igalia.com>
From: Xuanzhe Yu <xuanzheyu6@gmail.com>
Date: Wed, 16 Dec 2026 16:17:26 +0800
X-Gm-Features: Aa3M54o4A7SyGF76ltGh9LxT2BbdJECa3JqwDIl-tMWj27NDk3nZDvxUpIwZy5U
Message-ID: <CAKW5h4U3ZK49CdiRJNYiDHCHeL0QwzEZLwsgBUp_0jx95z+uyw@mail.gmail.com>
Subject: Re: [PATCH] drm/v3d: Release out-syncs when extension parsing fails
To: =?UTF-8?B?TWHDrXJhIENhbmFs?= <mcanal@igalia.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Melissa Wen <mwen@igalia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

A MULTI_SYNC extension can allocate an output syncobj array and take a
reference to each syncobj in it. If parsing a later extension fails, the
CL, TFU and CSD submission ioctls return without freeing the array or
dropping the references.

Release the output dependencies when v3d_get_extensions() fails. Clear
the array pointer and count so the CPU submission ioctl can still run
its existing cleanup path without releasing the same resources twice.

Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
---

Notes:
    Changes in v2
    - Move out-sync cleanup into v3d_get_extensions(), as suggested by
      Ma=C3=ADra Canal. Clear the pointer and count for the CPU error path.
    - Move the discovery and testing details below the commit message.
    - v1: https://lore.kernel.org/r/20261208051021.17816-1-yigejiang86@gmai=
l.com

    The LLM-assisted refchecker static analyzer flagged the TFU path.
    Source inspection found the same cleanup issue in CL and CSD. OpenAI
    Codex used the v1 patch and review feedback to check the ownership
    paths and draft the v2 patch and commit message.

    The v1 report confirmed the TFU leak under arm64 QEMU with kmemleak on
    v7.4-rc6 and reported no leak with v1 applied. For v2, v3d_submit.o
    built with Clang 21.1.8, x86_64 allmodconfig and W=3D1 on v7.4-rc6.
    Sparse reported no diagnostics for v3d_submit.c. The QEMU test was
    not repeated for v2. No V3D hardware was tested.

 drivers/gpu/drm/v3d/v3d_submit.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d_sub=
mit.c
index fc85ad4..f8fb48a 100644
--- a/drivers/gpu/drm/v3d/v3d_submit.c
+++ b/drivers/gpu/drm/v3d/v3d_submit.c
@@ -1025,7 +1025,8 @@ v3d_get_extensions(struct drm_file *file_priv,

  if (copy_from_user(&ext, user_ext, sizeof(ext))) {
  drm_dbg(&v3d->drm, "Failed to copy submit extension\n");
- return -EFAULT;
+ ret =3D -EFAULT;
+ goto fail;
  }

  switch (ext.id) {
@@ -1052,16 +1053,24 @@ v3d_get_extensions(struct drm_file *file_priv,
  break;
  default:
  drm_dbg(&v3d->drm, "Unknown V3D extension ID: %d\n", ext.id);
- return -EINVAL;
+ ret =3D -EINVAL;
+ goto fail;
  }

  if (ret)
- return ret;
+ goto fail;

  user_ext =3D u64_to_user_ptr(ext.next);
  }

  return 0;
+
+fail:
+ v3d_submit_put_post_deps(NULL, se);
+ se->out_syncs =3D NULL;
+ se->out_sync_count =3D 0;
+
+ return ret;
 }

 /**

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--=20
2.54.0

On Wed, Dec 9, 2026 at 7:43=E2=80=AFPM Ma=C3=ADra Canal <mcanal@igalia.com>=
 wrote:
>
> Hi Yige,
>
> On 08/12/26 02:10, Yige Jiang wrote:
> > v3d_get_extensions() walks the extension chain of a submit ioctl. A
> > DRM_V3D_EXT_ID_MULTI_SYNC extension makes v3d_get_multisync_post_deps()
> > allocate se->out_syncs and take a reference on every out-sync syncobj.
> > If a later extension in the same chain is rejected, for instance becaus=
e
> > its id is unknown, v3d_get_extensions() returns an error while se still
> > holds that array and those references.
> >
> > v3d_submit_cpu_ioctl() releases them on that path through its error
> > labels, but v3d_submit_cl_ioctl(), v3d_submit_tfu_ioctl() and
> > v3d_submit_csd_ioctl() return the error directly. The array and the
> > syncobj references are leaked on every such call, so a render node
> > client can make the kernel leak memory without bound and keep the
> > referenced syncobjs alive forever.
> >
> > Jump to the existing fail_submit label instead, so that
> > v3d_submit_put_post_deps() releases them. It only touches se->out_syncs
> > once se->out_sync_count has been set, which happens after the array is
> > fully populated, so this is also safe when the multisync extension
> > itself is the one that failed.
> >
> > This was found by an LLM-assisted static analysis tool under
> > development, which reported it on the TFU path; the CL and CSD paths
> > were found by inspection. A reproducer confirmed the leak under QEMU
> > with no kernel change, and that this patch fixes it. Not tested on V3D
> > hardware.
>
> Unneeded paragraph. This information goes to the "Notes" section.
>
> >
> > Fixes: e4165ae8304e ("drm/v3d: add multiple syncobjs support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> > ---
> >
> > Notes:
> >      How this was made: the bug was found by an LLM-assisted static ana=
lysis
> >      tool under development; the patch and changelog were drafted with =
an AI
> >      coding assistant, and I have reviewed and tested them.
> >
> >      A reproducer is available and will be sent to the maintainers
> >      privately, per Documentation/process/security-bugs.rst; it is not
> >      posted here.
> >
> >      Testing (arm64, QEMU virt, device tree V3D 4.2 node backed by gues=
t
> >      RAM, kmemleak enabled; 4096 failing SUBMIT_TFU calls made by an
> >      unprivileged process):
> >        v7.4-rc6 (292ac9b693fa), without this patch: unreclaimable slab
> >          +33428 kB; kmemleak: 4086 unreferenced objects allocated from
> >          v3d_get_extensions() <- v3d_submit_tfu_ioctl()
> >        v7.4-rc6 with this patch: +0 kB, no kmemleak reports
> >        v7.3.7 without this patch: +33408 kB, 4085 kmemleak reports
> >        Control run (same multisync extension, then an invalid BO handle=
 so
> >        the ioctl fails later and goes through fail_submit): +164..172 k=
B,
> >        no kmemleak reports, with and without the patch.
> >      Not tested on V3D hardware.
> >
> >   drivers/gpu/drm/v3d/v3d_submit.c | 6 +++---
> >   1 file changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/v3d/v3d_submit.c b/drivers/gpu/drm/v3d/v3d=
_submit.c
> > index fc85ad4defb7..d46ea20f06a0 100644
> > --- a/drivers/gpu/drm/v3d/v3d_submit.c
> > +++ b/drivers/gpu/drm/v3d/v3d_submit.c
> > @@ -1105,7 +1105,7 @@ v3d_submit_cl_ioctl(struct drm_device *dev, void =
*data,
> >               ret =3D v3d_get_extensions(file_priv, args->extensions, &=
se, NULL);
> >               if (ret) {
> >                       drm_dbg(dev, "Failed to get extensions.\n");
> > -                     return ret;
> > +                     goto fail_submit;
>
> I would prefer if you call v3d_submit_put_post_deps() inside
> v3d_get_extensions(). I believe it would make the code more readable.
>
> Best regards,
> - Ma=C3=ADra
>
> >               }
> >       }
> >
> > @@ -1228,7 +1228,7 @@ v3d_submit_tfu_ioctl(struct drm_device *dev, void=
 *data,
> >               ret =3D v3d_get_extensions(file_priv, args->extensions, &=
se, NULL);
> >               if (ret) {
> >                       drm_dbg(dev, "Failed to get extensions.\n");
> > -                     return ret;
> > +                     goto fail_submit;
> >               }
> >       }
> >
> > @@ -1332,7 +1332,7 @@ v3d_submit_csd_ioctl(struct drm_device *dev, void=
 *data,
> >               ret =3D v3d_get_extensions(file_priv, args->extensions, &=
se, NULL);
> >               if (ret) {
> >                       drm_dbg(dev, "Failed to get extensions.\n");
> > -                     return ret;
> > +                     goto fail_submit;
> >               }
> >       }
> >
> >
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
>
