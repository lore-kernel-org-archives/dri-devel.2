Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FAB606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:35:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AK2zJNRw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0CAE10F50E;
	Tue, 29 Dec 2026 10:35:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34D4C10F50E
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:35:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7200C609E4;
 Tue, 29 Dec 2026 10:35:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F41D1F000DA;
 Tue, 29 Dec 2026 10:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540501;
 bh=n43rBcKprFXpm4azmbk5g4eu8zaaaFxtVynYZXUVmm0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AK2zJNRw170Mnrc8S3V30rPDTIZp50jHazsaDh5pbdQTf5qfpmX6aKF16m6K0gmgM
 Zpw8sgTbmvmYQe9EBlqP0QMkpLV7/HL4aFAT7H08WsH01AmgcPeCDZUa91zA9SzO3s
 OLWXbVIVRMMItpsWA0PR06X/CCQ0LPemf1MGxt4mH9RnxdpbmjsUm5M9J74vpVI8uV
 IcEOhSmkYnVokpTW7GImTL1sTbZXp8lHZejeSDhM2FjkRyXdO2J1K9rLk2eBUTGkXM
 K3OkihlyesSdawhNRxFY1OagobucG9qg7MnccWGvIus3LJRjmt8XvfZIx54+R9N2yG
 hAr98dqlJ3RVw==
Message-ID: <sashiko-outbox-291361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/nouveau/nvkm: pick an AUX-capable output for
 DP IRQ events
To: "Benjamin Gaillard" <git@benjamin.gaillard.name>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228132542.13871-2-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
 <20261228132542.13871-2-git@benjamin.gaillard.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:35:00 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: split GPIO HPD and AUX DP IRQ routing in
  nvkm_uconn_uevent()
--

commit 027cba0714d217b88aff6193620ff2e8462af10a
Author: Daniele Parravicini <dparravicini@gmail.com>

drm/nouveau/nvkm: pick an AUX-capable output for DP IRQ events

This commit updates nvkm_uconn_uevent() to keep scanning outputs for an
AUX-capable DP output when NVIF_CONN_EVENT_V0_IRQ is requested, falling
back to the first matching output if none is found.

Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=3DpiGbbRLOMQi99Hsd_Qo3Ge+=
BGAMQ1ucOg03w@mail.gmail.com/

> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c b/drivers/g=
pu/drm/nouveau/nvkm/engine/disp/uconn.c
> index 23d1e5c27bb1e..84a6c750657d0 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uconn.c

[ ... ]

> @@ -110,12 +110,27 @@ nvkm_uconn_uevent(struct nvkm_object *object, void =
*argv, u32 argc, struct nvkm_
>  	if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
>  		return -ENOSYS;
> =20
> -	list_for_each_entry(outp, &conn->disp->outps, head) {
> -		if (outp->info.connector =3D=3D conn->index)
> +	/* Dual-mode DP connectors have both a TMDS and a DP output path, in
> +	 * whichever order the VBIOS lists them.  DP IRQs need the one with an
> +	 * AUX channel, anything else can use the first match.
> +	 */
> +	list_for_each_entry(outt, &conn->disp->outps, head) {
> +		if (outt->info.connector !=3D conn->index)
> +			continue;
> +
> +		if (!outp)
> +			outp =3D outt;
> +
> +		if (!(args->v0.types & NVIF_CONN_EVENT_V0_IRQ))
>  			break;

[Severity: Medium]
Should PLUG and UNPLUG events also prefer the AUX-capable DP output instead
of breaking out on the first match?

nouveau_connector_create() registers PLUG | UNPLUG (kmsHotplug) and IRQ
(kmsDpIrq) in separate calls.  When the VBIOS lists TMDS before DP,
kmsHotplug stops on the TMDS output (outp->dp.aux is NULL) and falls through
to raw GPIO interrupts, while kmsDpIrq binds to PMGR AUX.

Unlike PMGR AUX, which separates short HPD pulses into NVKM_I2C_IRQ without
raising plug or unplug events, raw GPIO reports every falling and rising
edge on the HPD pin as NVKM_GPIO_LO and NVKM_GPIO_HI.

On a DP short-pulse IRQ, the GPIO edge fires first in IRQ context via
nouveau_connector_hotplug() -> nouveau_connector_hpd() and sets
drm->hpd_pending without NVIF_CONN_EVENT_V0_IRQ.  When nouveau_dp_irq()
later runs in irq_work, nouveau_connector_hpd() drops the IRQ bit.

nouveau_display_hpd_work() then skips nouveau_dp_link_check() and runs a
full drm_helper_probe_detect() reprobe instead of retraining the link.
Dropping the early break so PLUG and UNPLUG also pick the AUX-capable DP
output keeps both events on PMGR AUX, while PIOR DP still falls back to GPI=
O.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228132542.1387=
1-1-git@benjamin.gaillard.name?part=3D1
