Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CD8F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLW5ILqL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABC7410E1DC;
	Fri, 25 Dec 2026 17:49:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61E8710E1DC
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 17:49:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 480A160E3F;
 Fri, 25 Dec 2026 17:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2C881F000DA;
 Fri, 25 Dec 2026 17:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798220941;
 bh=Rp/u21gNI3LN4yOCl0fAwSDB5g8GF/G6nxSD6JIBhUs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oLW5ILqLnJVLVExTNhxADcgJjxiCb/FWzrUJ3nQK9WPPmy5zPgLAmfKJHiw6rtKOh
 5SOKHlJueLdKNK/FlInGFJw4ahAvVAMLaweMGUzGqiLmUr1jvTV8oEorUPANro5JKe
 ahPQAv2YxQWH2ZMZn0WJyydpMD6cuk/Jn4MIxBOxfemmNzEBpbeOlhGzegyYfA/XvP
 aQT955cQYiWm4frtdAiJqszKuwyMzsOjgHT/TwgGNmWIGhsUKLYb78DdZcORCWE7ix
 c1gQuPzj+vHK2MZ5w1tFGWg6eLGCojQXjhesVTq6D5Aw7Tf3G7HRTYnATD1mCII0E/
 9zBHUtA/R9vsQ==
Message-ID: <sashiko-outbox-288376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Preserve LAYERSEL_REGDONE_SEL on
 unchanged VPs
To: "Ruiqi Liu" <Pnut@vip.qq.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261226-b4-vop2-layersel-regdone-sel-v1-1-da94304db9cb@vip.qq.com>
References: <20261226-b4-vop2-layersel-regdone-sel-v1-1-da94304db9cb@vip.qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 17:49:00 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/rockchip: coarse cfg_done mask causes 50ms timeout on
  ovl_sel_changed
--

commit bccb519b4723c147d88ee070cbc441a0e87cc88f
Author: Ruiqi Liu <Pnut@vip.qq.com>

drm/rockchip: vop2: Preserve LAYERSEL_REGDONE_SEL on unchanged VPs

This commit preserves RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL in
rk3568_vop2_setup_layer_mixer() when neither layer_sel nor port_sel
changes, widens the pending layer-config wait to cover port_sel changes,
and skips writing RK3568_OVL_LAYER_SEL when layer_sel is unchanged.

> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c b/drivers/gpu/d=
rm/rockchip/rockchip_vop2_reg.c
> index c44648e1bc0d6..e138c6e1b1df2 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop2_reg.c
[ ... ]
> @@ -2283,7 +2283,10 @@ static void rk3568_vop2_setup_layer_mixer(struct v=
op2_video_port *vp)
>  	 *    of the new VP.
>  	 */
> =20
> -	if (layer_sel !=3D vop2->old_layer_sel && atv_layer_sel !=3D vop2->old_=
layer_sel) {
> +	ovl_sel_changed =3D layer_sel !=3D vop2->old_layer_sel ||
> +			  port_sel !=3D vop2->old_port_sel;
> +
> +	if (ovl_sel_changed && atv_layer_sel !=3D vop2->old_layer_sel) {
>  		cfg_done =3D vop2_readl(vop2, RK3568_REG_CFG_DONE);
>  		cfg_done &=3D (BIT(vop2->data->nr_vps) - 1);
>  		cfg_done &=3D ~BIT(vp->id);
> @@ -2294,8 +2297,10 @@ static void rk3568_vop2_setup_layer_mixer(struct v=
op2_video_port *vp)
>  			rk3568_vop2_wait_for_layer_cfg_done(vop2);
>  	}
> =20
> -	if (layer_sel !=3D vop2->old_layer_sel || port_sel !=3D vop2->old_port_=
sel)
> +	if (ovl_sel_changed) {
> +		ovl_ctrl &=3D ~RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL;
>  		ovl_ctrl |=3D FIELD_PREP(RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL, vp->id=
);
> +	}

[Severity: Medium]
Can widening this check to ovl_sel_changed cause a guaranteed 50 ms
busy-wait timeout on port_sel-only updates when three or more VPs are
active?

drm_atomic_helper_commit_planes() runs atomic_begin() for every active
CRTC in a multi-CRTC commit before atomic_flush() sets
RK3568_REG_CFG_DONE for any of them.  If a commit updates VP0 and VP1
while an unrelated VP2 has a pending bit in RK3568_REG_CFG_DONE:

1. atomic_begin() for VP0 updates layer_sel, sets
   LAYERSEL_REGDONE_SEL to VP0, writes RK3568_OVL_LAYER_SEL, and
   updates vop2->old_layer_sel while BIT(0) in RK3568_REG_CFG_DONE is
   still 0.
2. atomic_begin() for VP1 runs on the same thread with a port_sel-only
   change, sees ovl_sel_changed and atv_layer_sel !=3D vop2->old_layer_sel,
   and finds cfg_done non-zero solely because of BIT(2).
3. VP1 then calls rk3568_vop2_wait_for_layer_cfg_done() while holding
   vop2->ovl_lock, but atomic_flush() for VP0 cannot run until
   atomic_begin() for VP1 returns.

Because hardware will not latch RK3568_OVL_LAYER_SEL until VP0's
cfg_done bit is set, rk3568_vop2_wait_for_layer_cfg_done() spins in
udelay(10) for the full 50 ms timeout and logs a timeout error, followed
by rk3568_vop2_wait_for_port_mux_done().

Now that ovl_ctrl still holds the previous LAYERSEL_REGDONE_SEL value at
this point, checking only the bit for
FIELD_GET(RK3568_OVL_CTRL__LAYERSEL_REGDONE_SEL, ovl_ctrl) in
RK3568_REG_CFG_DONE would avoid waiting on unrelated VPs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-b4-vop2-la=
yersel-regdone-sel-v1-1-da94304db9cb@vip.qq.com?part=3D1
