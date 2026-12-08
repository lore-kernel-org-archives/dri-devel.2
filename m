Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A9B606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrgQKfLN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD06910F9DB;
	Tue,  8 Dec 2026 11:47:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4047810F9DB
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:47:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0F9B9411C9;
 Tue,  8 Dec 2026 11:47:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7EC91F00936;
 Tue,  8 Dec 2026 11:47:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796730456;
 bh=to4Ryg5E/QfVykG525nLJZ3oFvz+MEhpD0mMmqv8oKM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CrgQKfLNmlSuL40ka/HTVP79iwTGjx6+kKJb+8QX+Uj0M/+63S/CT9c/U9Q+UdDpH
 2g2TA/f1lKb6npEdTQIa/PX1sqtUgDUDt8FHWJR9Kb4y40wnbcEGPUMwL7yqrGSUOq
 tsQy8bIk/s5Q1phzINu8wZY++O2Kl0GPimPsk7ybFksGt5ioUIUZZBfc7tQC9slbcw
 wFxZkjuXM2AIc7Iyk22Xj/KYwFKRqs7j9jkUy205CLhshfWmI+hjujG84YW7U/+aNm
 6l3vBLNkv17fACYPmW9EM+3GFpiBACMhsDWPLN5tlX7WobwB6J/SLG3iTOKg57koBK
 YT4K1fnDOCtyA==
Message-ID: <sashiko-outbox-256319@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 28/31] drm/msm/dp: select MST stream bpp during
 atomic check
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-28-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-28-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:47:36 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dp: msm_dp_mst_select_bpp() ignores slots used by
  active MST streams
- [Medium] drm/msm/dp: msm_dp_mst_select_bpp() rejects unplugged MST
  sinks with -ENOSPC
- [Medium] drm/msm/dp: unlocked link_caps read risks divide-by-zero in
  MST atomic check
--

commit ccadb3fd0a79dfe24ca9566943371ed7ae9112dc
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: select MST stream bpp during atomic check

This commit adds bpp selection (trying 30, 24, and 18 bpp) during DP MST
atomic check and carries the selected bpp in a connector state subclass so
commit programs the same bpp that time slots were reserved for.

> diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp=
/dp_mst_drm.c
> index 0347a9456d62d..a551602a8b728 100644
> --- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c

[ ... ]

> @@ -143,6 +193,42 @@ static int msm_dp_mst_connector_atomic_check(struct =
drm_connector *connector,
>  	return drm_dp_atomic_release_time_slots(state, &mst->mst_mgr, mst_conn-=
>mst_port);
>  }
> =20
> +static int msm_dp_mst_select_bpp(struct drm_atomic_commit *state,
> +				 struct msm_dp_mst *mst,
> +				 const struct drm_dp_mst_topology_state *mst_state,
> +				 struct drm_dp_mst_port *port,
> +				 const struct drm_display_mode *mode,
> +				 u32 max_bpp, u32 *bpp)
> +{
> +	static const u32 bpps[] =3D { 30, 24, 18 };
> +	unsigned int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(bpps); i++) {
> +		int pbn, slots;
> +
> +		if (bpps[i] > max_bpp)
> +			continue;
> +
> +		pbn =3D drm_dp_calc_pbn_mode(mode->clock, bpps[i] << 4);
> +		if (pbn > port->full_pbn)
> +			continue;

[Severity: Medium]
Can checking port->full_pbn here cause a regression when an MST sink is
unplugged while its CRTC is still enabled?

When a sink is disconnected, drm_dp_mst_handle_conn_stat() clears
port->full_pbn to 0 and sets port->pdt to DP_PEER_DEVICE_NONE.  If userspace
then issues a DPMS off commit (active_changed with enable still true) before
detaching the connector, msm_dp_mst_stream_atomic_check() still calls
msm_dp_mst_select_bpp().

Because every candidate bpp has pbn > 0, all candidates are skipped and the
commit fails with -ENOSPC, whereas drm_dp_mst_atomic_check_port_bw_limit()
explicitly allows commits on DP_PEER_DEVICE_NONE ports.  Skipping the
full_pbn check when port->pdt =3D=3D DP_PEER_DEVICE_NONE (or skipping bpp
selection on pure active_changed commits) would preserve the previous
behavior.

> +
> +		slots =3D drm_dp_atomic_find_time_slots(state, &mst->mst_mgr, port, pb=
n);
> +		if (slots < 0)
> +			return slots;
> +
> +		if (slots <=3D mst_state->total_avail_slots) {
> +			drm_dbg_kms(mst->msm_dp->drm_dev,
> +				    "[MST] bpp=3D%u pbn=3D%d slots=3D%d\n",
> +				    bpps[i], pbn, slots);
> +			*bpp =3D bpps[i];
> +			return 0;
> +		}
> +	}
> +
> +	return -ENOSPC;
> +}

[Severity: Medium]
Does comparing slots against mst_state->total_avail_slots account for time
slots already used by other active MST streams?

drm_dp_atomic_find_time_slots() returns only the slots needed for this sing=
le
port, while mst_state->total_avail_slots is the fixed full link capacity
(63 for 8b/10b).  If another active stream on the link already uses 40 slots
and a second stream needs 30 slots at 30 bpp (or 22 at 24 bpp), this check
sees 30 <=3D 63 and selects 30 bpp without trying lower bpps.

Later, drm_dp_mst_atomic_check() sums all non-deleted payloads in
mst_state->payloads and rejects the modeset with -ENOSPC instead of stepping
down to 24 or 18 bpp.  Subtracting time_slots of other non-deleted payloads
in mst_state->payloads handles an already active stream; handling multiple
streams enabled in one commit or shared upstream branch limits would also
require coordinating bpp step-down with drm_dp_mst_atomic_check().

[ ... ]

> @@ -355,10 +445,15 @@ int msm_dp_mst_stream_atomic_check(struct drm_encod=
er *enc,
>  						 mst->link->link_caps.num_lanes);
>  	}
> =20
> -	slots =3D drm_dp_atomic_find_time_slots(crtc_state->state, &mst->mst_mg=
r,
> -					      mst_conn->mst_port, pbn);
> -	if (slots < 0)
> -		return slots;
> +	max_bpp =3D clamp(conn_state->connector->display_info.bpc ?: 8, 6, 10) =
* 3;
> +
> +	rc =3D msm_dp_mst_select_bpp(crtc_state->state, mst, mst_state,
> +				   mst_conn->mst_port, &crtc_state->adjusted_mode,
> +				   max_bpp, &bpp);
> +	if (rc)
> +		return rc;

[Severity: Medium]
Is reading mst->link->link_caps without dp->plugged_lock safe against a
concurrent HPD replug, and what happens if mst_state->pbn_div.full ends up
zero?

CPU0 (atomic check)                  CPU1 (HPD replug)
                                     msm_dp_hpd_plug_handle()
                                       mutex_lock(&dp->plugged_lock)
                                       ...
                                       msm_dp_panel_read_dpcd()
                                         memset(&link->link_caps, 0, ...)
msm_dp_mst_stream_atomic_check()
  drm_dp_get_vc_payload_bw(0, 0)
  msm_dp_mst_select_bpp()
    drm_dp_atomic_find_time_slots()
      DIV_ROUND_UP(..., 0)           <-- divide by zero
                                         link_caps.rate =3D ...
                                         link_caps.num_lanes =3D ...
                                       mutex_unlock(&dp->plugged_lock)

msm_dp_mst_stream_atomic_check() holds only DRM modeset locks, while
msm_dp_hpd_plug_handle() holds only dp->plugged_lock.  The same zero pbn_div
can also persist if msm_dp_panel_read_link_caps() fails after reading an
invalid DPCD rate or lane count.

In drm_dp_atomic_find_time_slots(), dividing by topology_state->pbn_div.full
triggers a divide-by-zero (oops on 32-bit ARM, or a UBSAN splat and
req_slots =3D=3D 0 bypassing slot limits on ARM64).  Synchronizing the link=
_caps
read with dp->plugged_lock and rejecting a zero mst_state->pbn_div.full
before calling msm_dp_mst_select_bpp() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D28
