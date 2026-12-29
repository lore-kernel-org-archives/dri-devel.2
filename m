Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D27606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iu6w7jPs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DCFA10F52A;
	Tue, 29 Dec 2026 10:36:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D661810F52A
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:36:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 935424063F;
 Tue, 29 Dec 2026 10:36:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6260C1F000D9;
 Tue, 29 Dec 2026 10:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540581;
 bh=bbTxdUE9a+PcUHEN9Gp56mROp0s5663dpFvAR3oqMcI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iu6w7jPskNnKGrXsfO9OTDW2C1DrjYmY8Clta2eCiPW9myyMbuRE1bBJ/888+WlSl
 Db1FyNll+vKe6kbE5FEnpCk+W6ekH5bsdyWl9gIBMLE/Z1658X8eeHjjR1rpqKJRsT
 Q6MESW9CCl256AvwHZHvMF3HIdiX2bSj0ETchsQrlMMXCBYbdg9T450gyBDrsOyceY
 0kDk/stQ2Ku3f5js7QNs7aQwnkOeh8MK3MzGO3bY1FDjkcUS7V0V4F3etVoznxo18T
 HubVDfuBMH5pq+GtknSZxYe5NBKU6qYKcZ+kU+JkgvA7EN2OvdTl8+VYj6UZDy2hbV
 fXT8vzot7osBA==
Message-ID: <sashiko-outbox-291363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/nouveau: probe the DP output first on
 DisplayPort connectors
To: "Benjamin Gaillard" <git@benjamin.gaillard.name>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261228132542.13871-3-git@benjamin.gaillard.name>
References: <20261228132542.13871-1-git@benjamin.gaillard.name>
 <20261228132542.13871-3-git@benjamin.gaillard.name>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:36:20 +0000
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
- [Medium] drm/nouveau: mstm->suspended shortcut misselects DP over TMDS
  on resume
--

commit 08c577d78f5a2a69d774041a67de54451327692e
Author: Daniele Parravicini <dparravicini@gmail.com>

drm/nouveau: probe the DP output first on DisplayPort connectors

This commit probes the DP encoder before iterating over other encoders in
nouveau_connector_ddc_detect() so native DisplayPort sinks on dual-mode DP
connectors are not misdetected as TMDS.

Link: https://lore.freedesktop.org/CA+eWHqcvKvBoW=3DpiGbbRLOMQi99Hsd_Qo3Ge+=
BGAMQ1ucOg03w@mail.gmail.com/

> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c b/drivers/gpu/dr=
m/nouveau/nouveau_connector.c
> index ebaa29fcdc9d1..b85238b18b068 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -418,6 +418,19 @@ nouveau_connector_ddc_detect(struct drm_connector *c=
onnector)
>  	int ret;
>  	bool switcheroo_ddc =3D false;
> =20
> +	/* Dual-mode DP connectors share HPD between their TMDS and DP outputs,
> +	 * so HPD alone can't tell them apart.  Try DP first, and fall back to
> +	 * the others if there's no response over AUX.
> +	 */
> +	nv_encoder =3D find_encoder(connector, DCB_OUTPUT_DP);
> +	if (nv_encoder && nvif_object_constructed(&nv_encoder->outp.object)) {
> +		ret =3D nouveau_dp_detect(conn, nv_encoder);
> +		if (ret =3D=3D NOUVEAU_DP_MST)
> +			return NULL;
> +		if (ret =3D=3D NOUVEAU_DP_SST)
> +			return nv_encoder;
> +	}

[Severity: Medium]
Can probing the DP encoder first misselect DP over TMDS during resume when
a passive DVI/HDMI sink is connected?

On MST-capable GPUs, nouveau_dp_detect() shortcuts while mstm->suspended is
true and returns NOUVEAU_DP_SST whenever connector->status is connected,
without checking whether nv_connector->detected_encoder is the DP encoder:

drivers/gpu/drm/nouveau/nouveau_dp.c:nouveau_dp_detect() {
	...
		if (mstm->suspended) {
			if (mstm->is_mst)
				ret =3D NOUVEAU_DP_MST;
			else if (connector->status =3D=3D
				 connector_status_connected)
				ret =3D NOUVEAU_DP_SST;

			goto out;
		}
	...
}

During hibernation thaw or system resume, nouveau_display_init() enables
HPD events before nv50_mstm_init() clears mstm->suspended:

CPU0                            kworker
nouveau_display_init()
  nvif_event_allow(&conn->hpd)
  disp->init()
    ...                         nouveau_display_hpd_work()
                                  nouveau_connector_detect()
                                    nouveau_connector_ddc_detect()
                                      nouveau_dp_detect()
                                        mstm->suspended =3D=3D true
                                        return NOUVEAU_DP_SST  <-- DP chosen
    nv50_mstm_init()
      mstm->suspended =3D false

Because the DP encoder reads EDID over DP AUX rather than TMDS DDC,
nouveau_connector_detect() then fails to read the EDID from the passive
DVI/HDMI monitor, clears it, and reports the display as disconnected.  On
nouveau_pmops_thaw(), that false disconnect persists until the next hotplug.

Should nouveau_dp_detect() also check nv_connector->detected_encoder =3D=3D
nv_encoder before returning NOUVEAU_DP_SST in the mstm->suspended path?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228132542.1387=
1-1-git@benjamin.gaillard.name?part=3D2
