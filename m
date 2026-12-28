Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A07606A683
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEgQ1RKW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 974F610F3C9;
	Mon, 28 Dec 2026 23:00:34 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6572F10F3C9
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 23:00:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 597A861359;
 Mon, 28 Dec 2026 23:00:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F114C1F000D9;
 Mon, 28 Dec 2026 23:00:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798498827;
 bh=v3NBy4E9KA9pFLf2iLvJr6aldN3+3YzC3PDZXqXwpdc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HEgQ1RKWsngZgiCXu8NKcECYx81ZRG2Uqf5BkJwrVuzJEJSeOv9IFSPZrP8xfaklV
 5pcDgdOTwKCv210SEPo+y/z/jLXUpLJjNRhwLMdKI3vaSw1Ok9U9I2x6LlnyvIDjmL
 /nu5Ug9B0cAUGZH3hNgIfMpKQiSP7OKdbZ9Gq/fIU249WHDBrBKW5V0qcftJJSosQE
 bwC+BcuqJCBGwnU8afLXlLhANpavpfxjyYwXK4LGhTIqIqslzudh5xvMzaShAddqLu
 ymj1dgzGQUaCRIBma6DsxGgKtWOWDLgItKGRB+jmobGmFX+u77QgwicTrnJD9Dvzhb
 xcX59PwibiDJA==
Message-ID: <sashiko-outbox-290973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/vmwgfx: Fix a NULL dereference when disabling
 legacy display units
To: "Zack Rusin" <zack.rusin@broadcom.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261228224846.1197321-2-zack.rusin@broadcom.com>
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
 <20261228224846.1197321-2-zack.rusin@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 23:00:26 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/vmwgfx: vmw_ldu_commit_list() writes 0x0 topology for
  disabled CRTCs
- [Low] drm/vmwgfx: double read of plane fb drops SVGA write in
  vmw_ldu_commit_list()
--

commit 23d82a2c7c6a8ca7db9c414ac8ecfa77bb838be5
Author: Zack Rusin <zack.rusin@broadcom.com>

drm/vmwgfx: Fix a NULL dereference when disabling legacy display units

This commit skips active legacy display units whose primary plane state has
no framebuffer in vmw_ldu_commit_list(), avoiding a NULL pointer dereference
when an atomic commit disables multiple outputs.

> diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c b/drivers/gpu/drm/vmwgfx=
/vmwgfx_ldu.c
> index e8c7100a3dc89..bcd467c808bf8 100644
> --- a/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
> +++ b/drivers/gpu/drm/vmwgfx/vmwgfx_ldu.c
> @@ -92,25 +92,35 @@ static int vmw_ldu_commit_list(struct vmw_private *de=
v_priv)
>  		int w =3D 0, h =3D 0;
>  		list_for_each_entry(entry, &lds->active, active) {
>  			crtc =3D &entry->base.crtc;
> +			/*
> +			 * A commit that disables several units takes them off
> +			 * the list one at a time, after all of them already
> +			 * have their new plane state, which has no framebuffer.
> +			 */
> +			if (!crtc->primary->state->fb)
> +				continue;
> +			fb =3D crtc->primary->state->fb;
>  			w =3D max(w, crtc->x + crtc->mode.hdisplay);
>  			h =3D max(h, crtc->y + crtc->mode.vdisplay);
>  		}
> =20
> -		if (crtc =3D=3D NULL)
> +		if (!fb)
>  			return 0;
> -		fb =3D crtc->primary->state->fb;
> =20
>  		return vmw_kms_write_svga(dev_priv, w, h, fb->pitches[0],
>  					  fb->format->cpp[0] * 8,
>  					  fb->format->depth);
>  	}

[Severity: Low]
Can reading crtc->primary->state->fb twice overwrite a valid fb with NULL
and skip vmw_kms_write_svga()?

Non-blocking commits run commit_tail in a workqueue after modeset locks are
dropped, so a concurrent commit disabling the last active CRTC can swap its
plane state between the check and the assignment:

CPU0 (commit_work, CRTC 0)        CPU1 (commit disabling CRTC 1)
vmw_ldu_commit_list()
  entry =3D CRTC 0: fb =3D fb0
  entry =3D CRTC 1:
    if (!crtc->primary->state->fb)
                                  drm_atomic_helper_swap_state()
                                    crtc1->primary->state->fb =3D NULL
    fb =3D crtc->primary->state->fb <-- overwrites fb0 with NULL
  if (!fb)
    return 0;                     <-- skips vmw_kms_write_svga()

That leaves the host display dimensions stale even though CRTC 0 is still
active.  Caching crtc->primary->state->fb in a local variable before testing
it avoids clobbering fb.

> =20
> -	if (!list_empty(&lds->active)) {
> -		entry =3D list_entry(lds->active.next, typeof(*entry), active);
> +	/* Skip the units that are being disabled, as above. */
> +	list_for_each_entry(entry, &lds->active, active) {
>  		fb =3D entry->base.crtc.primary->state->fb;
> -
> -		vmw_kms_write_svga(dev_priv, fb->width, fb->height, fb->pitches[0],
> -				   fb->format->cpp[0] * 8, fb->format->depth);
> +		if (fb) {
> +			vmw_kms_write_svga(dev_priv, fb->width, fb->height,
> +					   fb->pitches[0], fb->format->cpp[0] * 8,
> +					   fb->format->depth);
> +			break;
> +		}
>  	}
> =20
>  	/* Make sure we always show something. */

[Severity: Medium]
Does falling through to the display topology loop below program host display
0 with 0x0 dimensions when disabling all active units?

When drm_atomic_helper_disable_all() disables multiple units on suspend or
unload, drm_atomic_helper_commit_modeset_disables() copies the zeroed
new_crtc_state->mode into crtc->mode for every disabled CRTC before
drm_atomic_helper_commit_planes() runs.

After the first unit is removed from lds->active, this loop skips the
remaining being-disabled units because their fb is NULL, but the register
loop below iterates all entries in lds->active without checking fb and
programs SVGA_REG_DISPLAY_ID 0 with 0x0 width and height.  When the final
unit is removed, lds->num_active becomes 0, SVGA_REG_NUM_GUEST_DISPLAYS is
written as 1, and the loop runs zero times, leaving host display 0 stuck at
0x0.

Should the topology loop also skip entries without a framebuffer (or return
early when no entry has an fb), updating SVGA_REG_NUM_GUEST_DISPLAYS and the
BUG_ON check accordingly?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228224846.1197=
321-1-zack.rusin@broadcom.com?part=3D1
