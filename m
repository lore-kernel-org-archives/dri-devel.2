Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E56606A338
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSEphfl3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8073210F0BD;
	Wed, 23 Dec 2026 08:45:40 +0000 (UTC)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com
 [209.85.221.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42CE610F0E2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 22:51:32 +0000 (UTC)
Received: by mail-vk1-f170.google.com with SMTP id
 71dfb90a1353d-5f1d78726f5so776998e0c.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:51:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797979891; cv=none;
 d=google.com; s=arc-20260327;
 b=bjfEQFtUdlc6Dv65aW4rVWrFt9kN0ki71kTmhGq7m4VNb+ni/bnKBkRr3FBZshMCdE
 ySLXp8BdsiCC6wEG2fUOM+0y45aKselX8fF061CnSgehLxev0FUSYExUDn3k3z0DUoqv
 WON7gm9cq2GvF1OCLh6MeCDM/SOSYs4fpiWqnDJKifPwlmXs8h0RX9Otuo3JC5eKwhK1
 xiGXXZump86LlRaQGIGpTeKuC0EOru6OGlDE0F7lChO+dJJLiTV8DXiZYOkVR9/f/Lwb
 QewsMWxZpcDZXqysxeX5sEiTRP8ePmL93V4eYsT6upA6WAZuYh/f4cjtzf07ZH1w9zGA
 /LjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=p0JDKyE08aNYec1Pjj+5t8DMsy5+Vo18iSBFPO+rDOI=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=PnGcZDZANPFwh2IwFhN158Qzkvxgf6R+0Uw67C1g1m8sIsVjHuSevd0CascrnJFw1b
 R7ZiUFA1xygMvso6ejkRIyjqhYwil1O73exf/vFMyVWXecwPFisj+S68oLFr+KHCbYuv
 hF4ytPAv3maPYH2moTz7BlWy3oH0lskWqN4pfV36A23bIgNRBxPmgWF4pSGt2A4rT6bT
 RZ3VaVqAFFmBuuoNnurhVHaBzW8DWi8KMfgkNr4GSy+kdh9Y6LOzqhQLtL3MiP3Rb51p
 oBoenlAas3keArmHyNGPlng06dyyCrn3g5DQjz0X8cS9cKm2QGDl1Owz/r2Ge2YUFJB+
 b69g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797979891; x=1798584691; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=p0JDKyE08aNYec1Pjj+5t8DMsy5+Vo18iSBFPO+rDOI=;
 b=ZSEphfl3m+O8vrG3MtIGeKNbqz4pbSBc3qhf+IM/hGU+HqjE33tOQCu1vhCy04Hyx/
 YdDBZZenD5AA0fJSUHl72wd+QOPsTt9ZOQABeNavW+LvD/6hMFcHMYXMJCYGjg49Jct5
 PHVp6y4ReA6FApnXbUqNlOS4a7LNIw7GSsbLyi73kBxvW9ciwYNK81RRq6nd3XF2F4vs
 9ZWqG0AnhrmhO4fHiUZZPjOy700sTsJrOuRjB8RFOdAgeYDB5/kLGpq/rv6QlvIWOxMl
 GDnn9oCCFVaRaVI8lP0uwohxLii1a5cEjv3NGiN+znjACAUNcv/tKBP8CVoYIRwJRXI8
 iCCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797979891; x=1798584691;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=p0JDKyE08aNYec1Pjj+5t8DMsy5+Vo18iSBFPO+rDOI=;
 b=JoXMDyW+Z7wUDBhPGReb0oAjYYbbdsvUy+jn2cXxpniThofPvHzwDpHe4CHMLSCBXO
 TFT5Q462VylU1B9kVWpJ7wskfMGyR0CMmPhSwM3wUZFVOVUgp+fUfalf7m3TNecm1h9d
 F3/FMOf8fh8JYhAo9ItyCKvl9U68h98CMYlFFdfpM4k8Uz3dxyQhUmOFv6aMbc+VHMYg
 eRBONCuv314+/PY1EsOYSRIVDL1XSKIVj46lDkbLKP8eMNpogyvGdNFlcpgsqUK0q2GM
 V3dgEIe0gXX7U8egrx5knretcGrV1X4i5+nZwM+k0PyocxkxNyDTGCvD5m0V3vBE/Orf
 +3hg==
X-Gm-Message-State: AB4q+uFx1zYzOTIRonPUtkn5iiYwwG3VTUrvyUS+agfOQ2x5/QjwoJng
 yzOozFvUErn5XIpotQBa7vEMS6otDGzN1ose+uL1OfrOKoQQWM93Otnekz8DqwoGpBOpSDsYoIs
 syHZWC4FoLWYtzBS3Sh72/cSGyRVuPrY=
X-Gm-Gg: AZFdTZfVahAfJ9Q/ouvWE0CQdI37YtDP0FszPJ7RYlNpy+nQIi2HDO6cp3FerYLtkkk
 8fFbJan1B+/KrYEYSCRvqq7s6xpAJ5yHwqM1Sliis4xnlU3NZZyt2NQaEyNjN44KLqqc3UIG40z
 8AtmuY+IZ3R5NvW4jh3JvXcR8G5vX/0jbhqYUHKwXH4bUNB7GEipKMdUQdQf5mctGzdNAYQAc5a
 MOOX/kOE7i1Wl2AYQOKojiuLdnWabczTtX98yWMDxxEApsOA4zb4apew3yDosolFP90KT+8IQNv
 WG0va87UV1sXmynVod0lEKcnAHqXj0Bul1WYZYwqoK8BtCftQHoyaEygJfl6WwIgI0N21UXwBi3
 a7UlQcsfrZGy10Hcpcwhm/aE4INPJjgJO/pmwfxnPIlEmEYUlDc4b9Q2JmaMFqWJmSfY62L53D8
 +Y/ZxyFVGoN+alDbkhlO/xqAtjvqSeXR3F19FdbsTbTxLob1c1ZfaBx2IsjoNp/rVcfmNQzUNV
X-Received: by 2002:a05:6122:1c84:b0:5f0:3964:5bf6 with SMTP id
 71dfb90a1353d-5f1f4bc7b38mr1586505e0c.14.1797979890851; Tue, 22 Dec 2026
 14:51:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222222511.3490860-1-martin.minkus@gmail.com>
 <sashiko-outbox-285110@kernel.org>
In-Reply-To: <sashiko-outbox-285110@kernel.org>
From: Martin Minkus <martin.minkus@gmail.com>
Date: Tue, 22 Dec 2026 14:50:54 -0800
X-Gm-Features: Aa3M54rNuFQkd2rb2ON98rK3xDox4bgg88e_oxoO_1UQ6kquBek_WgbskJa2srM
Message-ID: <CAE4EYqNwcc_jqKdUbDeXTVt6TK3wwzqG1egQfHobmJbTWjP7yA@mail.gmail.com>
Subject: Re: [RFC PATCH] drm/vmwgfx: Add a shutdown hook to stop memory
 corruption after kexec
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000b52655066340d050"
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b52655066340d050
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The Sashiko review has a point. On -EBUSY, vmw_pm_freeze() calls
vmw_request_device_late(), which sets up the object tables again, so the
kexec would go ahead with live tables and the corruption would still be
possible. It also does not uninstall the IRQs or handle clients that are
still running.

So please treat this patch as a demonstration of the bug and not as the
final fix. The reproducer and the test results are unaffected.

I think a dedicated shutdown path is needed: block new users, disable
the display, uninstall the IRQs, then withdraw all guest page
registrations without a rollback. Does that sound right to you, or would
you rather do it differently?

Correction: the test kernel was from AlmaLinux 10.3, not RHEL 10.3.

Martin

On Tue, 22 Dec 2026 at 14:38, <sashiko-bot@kernel.org> wrote:

> Thank you for your contribution! Sashiko AI review found 7 potential
> issues to consider:
> - [High] drm/vmwgfx: vmw_shutdown() ignores vmw_pm_freeze() -EBUSY
>   rollback
> - [High] drm/vmwgfx: vmw_shutdown() calls vmw_pm_freeze() with active
>   clients
> - [Medium] drm/vmwgfx: vmw_shutdown() frees cman without uninstalling
>   SVGA IRQs
> - [Medium] drm/vmwgfx: vmw_shutdown() omits mksGuestStats PPN and
>   overlay teardown
> - [Medium] drm/vmwgfx: vmw_shutdown() leaves overlay and GMR2 mappings
>   bound
> - [Medium] drm/vmwgfx: vmw_shutdown() omits mksGuestStats PPN reset
>   across kexec
> - [Medium] drm/vmwgfx: vmw_shutdown() runs hibernation readbacks and
>   shmem swapout
> --
>
> commit 8e35a402bbec98544b5abda27e0a59458236e975
> Author: Martin Minkus <martin.minkus@sonic.com>
>
> drm/vmwgfx: Add a shutdown hook to stop memory corruption after kexec
>
> This commit adds a PCI .shutdown callback, vmw_shutdown(), that calls
> vmw_pm_freeze() to withdraw guest-backed object tables and evict resource=
s
> before kexec or reboot.
>
> > diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> > index 0f101aedb49a0..c419668bffb67 100644
> > --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> > +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c
> > @@ -1607,11 +1607,23 @@ static const struct drm_driver driver =3D {
> >       .patchlevel =3D VMWGFX_DRIVER_PATCHLEVEL
> >  };
> >
> > +static void vmw_shutdown(struct pci_dev *pdev)
> > +{
> > +     /*
> > +      * kexec does not reset the device, and the device addresses its
> > +      * guest-backed objects (object tables, MOBs) by guest page numbe=
r.
> > +      * Withdraw them as hibernation does, or the device writes to tho=
se
> > +      * pages after the next kernel has reused them.
> > +      */
> > +     vmw_pm_freeze(&pdev->dev);
> > +}
>
> [Severity: High]
> Can vmw_pm_freeze() roll back teardown and return -EBUSY while
> vmw_shutdown()
> ignores the error and lets kexec proceed?
>
> When dev_priv->num_fifo_resources is non-zero, vmw_pm_freeze() calls
> vmw_request_device_late() -> vmw_otables_setup() and vmw_kms_resume(),
> re-registering the guest-PPN object tables and screen targets.
>
> Even after userspace exits, guests with SVGA_CAP2_CURSOR_MOB hit this
> because
> vmw_cursor_mob_put() caches pinned cursor MOBs in vcp->cursor_mobs[] duri=
ng
> vmw_kms_suspend() without unpinning them.
>
> As a result, the SVGA device still holds live object tables across kexec
> and
> can overwrite reused pages in the next kernel.  Because
> vmw_release_device_early() also cleared dev_priv->dummy_query_bo and
> vmw_request_device_late() does not recreate it, a later query execbuf fro=
m
> unfrozen userspace hits a NULL pointer dereference.
>
> [Severity: High]
> Is it safe to call vmw_pm_freeze() from device_shutdown() while userspace=
,
> fbcon, and VKMS workers are still active?
>
> vmw_pm_freeze() assumes userspace is frozen, and vmw_shutdown() does not
> call
> drm_dev_unplug(), drm_client_dev_suspend(), or vmw_vkms_cleanup().
> vmw_release_device_late() frees dev_priv->cman without clearing the point=
er
> and frees dev_priv->fifo, racing with active callers:
>
> CPU0                              CPU1
> vmw_shutdown()
>   vmw_pm_freeze()
>     vmw_release_device_late()
>       vmw_cmdbuf_man_destroy()
>         kfree(man)
>                                   drm_fb_helper_damage_work()
>                                     ...
>                                       vmw_cmd_ctx_reserve()
>                                         vmw_cmdbuf_reserve(dev_priv->cman=
)
>                                           <-- use-after-free
>
> Without cman, vmw_cmd_ctx_reserve() instead hits a NULL pointer dereferen=
ce
> on dev_priv->fifo.  A concurrent VMW_EXECBUF query can also repopulate
> dev_priv->pinned_bo after vmw_execbuf_release_pinned_bo() drops
> cmdbuf_mutex,
> tripping BUG_ON(dev_priv->pinned_bo !=3D NULL) in vmw_release_device_earl=
y().
>
> Finally, the ttm_device_swapout() loop can livelock if unfrozen userspace
> or
> fbdev damage work keeps repopulating BOs.
>
> [Severity: Medium]
> Can vmw_thread_fn() use dev_priv->cman after vmw_cmdbuf_man_destroy() fre=
es
> it?
>
> Unlike vmw_driver_unload(), vmw_shutdown() -> vmw_pm_freeze() never calls
> vmw_irq_uninstall() or synchronize_irq() before freeing dev_priv->cman:
>
> CPU0                              CPU1
> vmw_shutdown()
>   vmw_pm_freeze()
>     vmw_release_device_late()
>       vmw_cmdbuf_man_destroy()
>         cancel_work_sync(...)
>         kfree(man)
>                                   vmw_thread_fn()
>                                     vmw_cmdbuf_irqthread(dev_priv->cman)
>                                       spin_lock(&man->lock)
>                                         <-- use-after-free
>
> This can also re-arm man->work after cancel_work_sync().  In addition,
> skipping vmw_irq_uninstall() leaves SVGA_REG_IRQMASK unmasked, pending IR=
Q
> status unacknowledged, and PCI MSI/MSI-X vectors enabled across kexec.
>
> [Severity: Medium]
> Does vmw_shutdown() leave mksGuestStats PPN registrations and video
> overlays
> active across kexec?
>
> Unlike vmw_driver_unload(), vmw_pm_freeze() never calls
> vmw_mksstat_remove_all() to issue hypervisor_ppn_reset_all(), so guest PP=
Ns
> registered via hypervisor_ppn_add() remain registered with the hypervisor
> after the next kernel reuses those pages.
>
> It also skips vmw_overlay_close() and vmw_overlay_pause_all(), leaving an=
y
> active video overlay BO pinned in VRAM or GMR where ttm_device_swapout()
> cannot evict it.
>
> [Severity: Medium]
> Will VMW_PL_GMR mappings stay bound in the SVGA device across kexec?
>
> vmw_release_device_early() only calls ttm_resource_manager_evict_all() on
> VMW_PL_MOB and relies on ttm_device_swapout() to unbind VMW_PL_GMR BOs.
> ttm_bo_swapout_cb() skips pinned BOs (such as active video overlays) and
> imported DMA-BUF BOs with TTM_TT_FLAG_EXTERNAL.
>
> Because ttm_bo_swapout() also uses trylock_only =3D true, any GMR BO whos=
e
> reservation lock is held by unfrozen userspace is skipped as well, leavin=
g
> stale GMR2 guest page mappings pointing into memory reused by the next
> kernel.
>
> [Severity: Medium]
> Should vmw_shutdown() call vmw_mksstat_remove_all() to reset hypervisor
> mksGuestStats PPN mappings before kexec?
>
> Both mksstat_init_kern_id() (under CONFIG_DRM_VMWGFX_MKSSTATS) and
> vmw_mksstat_add_ioctl() register guest PFNs with the hypervisor via
> hypervisor_ppn_add().  Without vmw_mksstat_remove_all() calling
> hypervisor_ppn_reset_all(), those mappings outlive kexec into reused page=
s.
>
> [Severity: Medium]
> Does calling vmw_pm_freeze() on every shutdown and reboot trigger
> unnecessary
> GPU readbacks and shmem swapout for state that is immediately discarded?
>
> vmw_resource_evict_all() runs synchronous GPU readbacks for dirty
> resources,
> and the ttm_device_swapout() loop allocates GFP_KERNEL shmem pages to cop=
y
> every unpinned BO page by page.  This adds shutdown latency and reclaim o=
r
> OOM pressure, especially after swapoff.
>
> Because ttm_device_swapout() restarts from TTM_PL_SYSTEM on each iteratio=
n,
> swapping BOs from VMW_PL_GMR or VMW_PL_SYSTEM rescans already-swapped BOs
> in
> O(N^2) time.  A dedicated shutdown path that unbinds without readback,
> evicts
> MOB and GMR managers, and takes down object tables would avoid this
> overhead.
>
> --
> Sashiko AI review =C2=B7
> https://sashiko.dev/#/patchset/20261222222511.3490860-1-martin.minkus@gma=
il.com?part=3D1
>

--000000000000b52655066340d050
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The Sashiko review has a point. On -EBUSY, vmw_pm_freeze()=
 calls<br>vmw_request_device_late(), which sets up the object tables again,=
 so the<br>kexec would go ahead with live tables and the corruption would s=
till be<br>possible. It also does not uninstall the IRQs or handle clients =
that are<br>still running.<br><br>So please treat this patch as a demonstra=
tion of the bug and not as the<br>final fix. The reproducer and the test re=
sults are unaffected.<br><br>I think a dedicated shutdown path is needed: b=
lock new users, disable<br>the display, uninstall the IRQs, then withdraw a=
ll guest page<br>registrations without a rollback. Does that sound right to=
 you, or would<br>you rather do it differently?<br><br>Correction: the test=
 kernel was from AlmaLinux 10.3, not RHEL 10.3.<br><br>Martin</div><br><div=
 class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmai=
l_attr">On Tue, 22 Dec 2026 at 14:38, &lt;<a href=3D"mailto:sashiko-bot@ker=
nel.org">sashiko-bot@kernel.org</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">Thank you for your contribution! Sashiko A=
I review found 7 potential<br>
issues to consider:<br>
- [High] drm/vmwgfx: vmw_shutdown() ignores vmw_pm_freeze() -EBUSY<br>
=C2=A0 rollback<br>
- [High] drm/vmwgfx: vmw_shutdown() calls vmw_pm_freeze() with active<br>
=C2=A0 clients<br>
- [Medium] drm/vmwgfx: vmw_shutdown() frees cman without uninstalling<br>
=C2=A0 SVGA IRQs<br>
- [Medium] drm/vmwgfx: vmw_shutdown() omits mksGuestStats PPN and<br>
=C2=A0 overlay teardown<br>
- [Medium] drm/vmwgfx: vmw_shutdown() leaves overlay and GMR2 mappings<br>
=C2=A0 bound<br>
- [Medium] drm/vmwgfx: vmw_shutdown() omits mksGuestStats PPN reset<br>
=C2=A0 across kexec<br>
- [Medium] drm/vmwgfx: vmw_shutdown() runs hibernation readbacks and<br>
=C2=A0 shmem swapout<br>
--<br>
<br>
commit 8e35a402bbec98544b5abda27e0a59458236e975<br>
Author: Martin Minkus &lt;<a href=3D"mailto:martin.minkus@sonic.com" target=
=3D"_blank">martin.minkus@sonic.com</a>&gt;<br>
<br>
drm/vmwgfx: Add a shutdown hook to stop memory corruption after kexec<br>
<br>
This commit adds a PCI .shutdown callback, vmw_shutdown(), that calls<br>
vmw_pm_freeze() to withdraw guest-backed object tables and evict resources<=
br>
before kexec or reboot.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c b/drivers/gpu/drm/vmw=
gfx/vmwgfx_drv.c<br>
&gt; index 0f101aedb49a0..c419668bffb67 100644<br>
&gt; --- a/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c<br>
&gt; +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_drv.c<br>
&gt; @@ -1607,11 +1607,23 @@ static const struct drm_driver driver =3D {<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0.patchlevel =3D VMWGFX_DRIVER_PATCHLEVEL<br>
&gt;=C2=A0 };<br>
&gt;=C2=A0 <br>
&gt; +static void vmw_shutdown(struct pci_dev *pdev)<br>
&gt; +{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0/*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 * kexec does not reset the device, and the devic=
e addresses its<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 * guest-backed objects (object tables, MOBs) by =
guest page number.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 * Withdraw them as hibernation does, or the devi=
ce writes to those<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 * pages after the next kernel has reused them.<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 */<br>
&gt; +=C2=A0 =C2=A0 =C2=A0vmw_pm_freeze(&amp;pdev-&gt;dev);<br>
&gt; +}<br>
<br>
[Severity: High]<br>
Can vmw_pm_freeze() roll back teardown and return -EBUSY while vmw_shutdown=
()<br>
ignores the error and lets kexec proceed?<br>
<br>
When dev_priv-&gt;num_fifo_resources is non-zero, vmw_pm_freeze() calls<br>
vmw_request_device_late() -&gt; vmw_otables_setup() and vmw_kms_resume(),<b=
r>
re-registering the guest-PPN object tables and screen targets.<br>
<br>
Even after userspace exits, guests with SVGA_CAP2_CURSOR_MOB hit this becau=
se<br>
vmw_cursor_mob_put() caches pinned cursor MOBs in vcp-&gt;cursor_mobs[] dur=
ing<br>
vmw_kms_suspend() without unpinning them.<br>
<br>
As a result, the SVGA device still holds live object tables across kexec an=
d<br>
can overwrite reused pages in the next kernel.=C2=A0 Because<br>
vmw_release_device_early() also cleared dev_priv-&gt;dummy_query_bo and<br>
vmw_request_device_late() does not recreate it, a later query execbuf from<=
br>
unfrozen userspace hits a NULL pointer dereference.<br>
<br>
[Severity: High]<br>
Is it safe to call vmw_pm_freeze() from device_shutdown() while userspace,<=
br>
fbcon, and VKMS workers are still active?<br>
<br>
vmw_pm_freeze() assumes userspace is frozen, and vmw_shutdown() does not ca=
ll<br>
drm_dev_unplug(), drm_client_dev_suspend(), or vmw_vkms_cleanup().<br>
vmw_release_device_late() frees dev_priv-&gt;cman without clearing the poin=
ter<br>
and frees dev_priv-&gt;fifo, racing with active callers:<br>
<br>
CPU0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 CPU1<br>
vmw_shutdown()<br>
=C2=A0 vmw_pm_freeze()<br>
=C2=A0 =C2=A0 vmw_release_device_late()<br>
=C2=A0 =C2=A0 =C2=A0 vmw_cmdbuf_man_destroy()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfree(man)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 drm_fb_helper_damage_work()<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ...<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vmw_cmd_ctx_res=
erve()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vmw_cmdb=
uf_reserve(dev_priv-&gt;cman)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &=
lt;-- use-after-free<br>
<br>
Without cman, vmw_cmd_ctx_reserve() instead hits a NULL pointer dereference=
<br>
on dev_priv-&gt;fifo.=C2=A0 A concurrent VMW_EXECBUF query can also repopul=
ate<br>
dev_priv-&gt;pinned_bo after vmw_execbuf_release_pinned_bo() drops cmdbuf_m=
utex,<br>
tripping BUG_ON(dev_priv-&gt;pinned_bo !=3D NULL) in vmw_release_device_ear=
ly().<br>
<br>
Finally, the ttm_device_swapout() loop can livelock if unfrozen userspace o=
r<br>
fbdev damage work keeps repopulating BOs.<br>
<br>
[Severity: Medium]<br>
Can vmw_thread_fn() use dev_priv-&gt;cman after vmw_cmdbuf_man_destroy() fr=
ees<br>
it?<br>
<br>
Unlike vmw_driver_unload(), vmw_shutdown() -&gt; vmw_pm_freeze() never call=
s<br>
vmw_irq_uninstall() or synchronize_irq() before freeing dev_priv-&gt;cman:<=
br>
<br>
CPU0=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 CPU1<br>
vmw_shutdown()<br>
=C2=A0 vmw_pm_freeze()<br>
=C2=A0 =C2=A0 vmw_release_device_late()<br>
=C2=A0 =C2=A0 =C2=A0 vmw_cmdbuf_man_destroy()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 cancel_work_sync(...)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 kfree(man)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vmw_thread_fn()<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 vmw_cmdbuf_irqthread(d=
ev_priv-&gt;cman)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_lock(&amp;=
man-&gt;lock)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;-- u=
se-after-free<br>
<br>
This can also re-arm man-&gt;work after cancel_work_sync().=C2=A0 In additi=
on,<br>
skipping vmw_irq_uninstall() leaves SVGA_REG_IRQMASK unmasked, pending IRQ<=
br>
status unacknowledged, and PCI MSI/MSI-X vectors enabled across kexec.<br>
<br>
[Severity: Medium]<br>
Does vmw_shutdown() leave mksGuestStats PPN registrations and video overlay=
s<br>
active across kexec?<br>
<br>
Unlike vmw_driver_unload(), vmw_pm_freeze() never calls<br>
vmw_mksstat_remove_all() to issue hypervisor_ppn_reset_all(), so guest PPNs=
<br>
registered via hypervisor_ppn_add() remain registered with the hypervisor<b=
r>
after the next kernel reuses those pages.<br>
<br>
It also skips vmw_overlay_close() and vmw_overlay_pause_all(), leaving any<=
br>
active video overlay BO pinned in VRAM or GMR where ttm_device_swapout()<br=
>
cannot evict it.<br>
<br>
[Severity: Medium]<br>
Will VMW_PL_GMR mappings stay bound in the SVGA device across kexec?<br>
<br>
vmw_release_device_early() only calls ttm_resource_manager_evict_all() on<b=
r>
VMW_PL_MOB and relies on ttm_device_swapout() to unbind VMW_PL_GMR BOs.<br>
ttm_bo_swapout_cb() skips pinned BOs (such as active video overlays) and<br=
>
imported DMA-BUF BOs with TTM_TT_FLAG_EXTERNAL.<br>
<br>
Because ttm_bo_swapout() also uses trylock_only =3D true, any GMR BO whose<=
br>
reservation lock is held by unfrozen userspace is skipped as well, leaving<=
br>
stale GMR2 guest page mappings pointing into memory reused by the next<br>
kernel.<br>
<br>
[Severity: Medium]<br>
Should vmw_shutdown() call vmw_mksstat_remove_all() to reset hypervisor<br>
mksGuestStats PPN mappings before kexec?<br>
<br>
Both mksstat_init_kern_id() (under CONFIG_DRM_VMWGFX_MKSSTATS) and<br>
vmw_mksstat_add_ioctl() register guest PFNs with the hypervisor via<br>
hypervisor_ppn_add().=C2=A0 Without vmw_mksstat_remove_all() calling<br>
hypervisor_ppn_reset_all(), those mappings outlive kexec into reused pages.=
<br>
<br>
[Severity: Medium]<br>
Does calling vmw_pm_freeze() on every shutdown and reboot trigger unnecessa=
ry<br>
GPU readbacks and shmem swapout for state that is immediately discarded?<br=
>
<br>
vmw_resource_evict_all() runs synchronous GPU readbacks for dirty resources=
,<br>
and the ttm_device_swapout() loop allocates GFP_KERNEL shmem pages to copy<=
br>
every unpinned BO page by page.=C2=A0 This adds shutdown latency and reclai=
m or<br>
OOM pressure, especially after swapoff.<br>
<br>
Because ttm_device_swapout() restarts from TTM_PL_SYSTEM on each iteration,=
<br>
swapping BOs from VMW_PL_GMR or VMW_PL_SYSTEM rescans already-swapped BOs i=
n<br>
O(N^2) time.=C2=A0 A dedicated shutdown path that unbinds without readback,=
 evicts<br>
MOB and GMR managers, and takes down object tables would avoid this overhea=
d.<br>
<br>
-- <br>
Sashiko AI review =C2=B7 <a href=3D"https://sashiko.dev/#/patchset/20261222=
222511.3490860-1-martin.minkus@gmail.com?part=3D1" rel=3D"noreferrer" targe=
t=3D"_blank">https://sashiko.dev/#/patchset/20261222222511.3490860-1-martin=
.minkus@gmail.com?part=3D1</a><br>
</blockquote></div>

--000000000000b52655066340d050--
