Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8BC606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l3cQVDqA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD0E9112292;
	Tue, 15 Dec 2026 21:10:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2522210FF6D;
 Tue, 15 Dec 2026 21:10:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5042560F8B;
 Tue, 15 Dec 2026 21:10:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D267B1F00936;
 Tue, 15 Dec 2026 21:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797369002;
 bh=r1NlkyUBPIrXoJA306KOZMicV7ZLOAAsSWI9LcNubhI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=l3cQVDqAvwYF6SwBAJAzJeJp/RJ7MVsTORICNBZmaIV4C35rrkry0phHm0eyDmEnj
 MdTc9bcSDQ5aJBPicqT6jpn+CGQmitgyycEwXWUjogYKqKqrovIbWRFw9FsHwML/n8
 IqqHr9ZBKLbTo2EHzHPYB6j1JAGxvXOTq5e81cKZRVeklR7lYpMdWX0elQ5o9A067t
 5p6qYCMq1KWpfzEujmIp1iTlV1EiPoLJKprOTQOB/LVMQGEW5cHZhATqrmtoURtuIi
 IAYrFU1xBWGpsKXT3OhXuQ7DL36iB1+ChZdFtyhtpThtz+/lwC+BJrzgwgc8pex6w1
 RbX0uqVEMSxMg==
Message-ID: <sashiko-outbox-271455@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] drm/i915/display: Reset DPCD quirks on re-detection
To: bitey <s.mavlenkov@mail.ru>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org
In-Reply-To: <20261215210122.12329-2-s.mavlenkov@mail.ru>
References: <20261031182948.5605-1-s.mavlenkov@mail.ru>
 <20261215210122.12329-1-s.mavlenkov@mail.ru>
 <20261215210122.12329-2-s.mavlenkov@mail.ru>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 21:10:01 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/display: unlocked quirks.mask reset races with AUX
  readers
- [Low] drm/i915/display: missing Fixes trailer for commit b3b91369908a
--

commit 37f20f2b50e04e9e742c1ccdd394e1eedfae0361
Author: bitey <s.mavlenkov@mail.ru>

> drm/i915/display: Reset DPCD quirks on re-detection
>
> intel_dp_get_dpcd() reads the sink identification and calls
> intel_init_dpcd_quirks() on every probe of a non-eDP connector, but
> intel_init_dpcd_quirks() only sets bits in intel_dp->quirks.mask and
> never clears them. A quirk added for the previously connected sink
> therefore remains in effect after a different sink has been plugged
> into the same connector.
>
> Reset the mask before matching the quirk table, so that the quirks
> always correspond to the currently connected sink.
>
> Signed-off-by: bitey <s.mavlenkov@mail.ru>

[Severity: Low]
This looks like a bug fix for stale DPCD quirks on re-detection.  Should
this include:

  Fixes: b3b91369908a ("drm/i915/display: Add mechanism to use sink model w=
hen applying quirk")

> diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/dr=
m/i915/display/intel_quirks.c
> index ec3a79c87e73d..4c9ba3887bf29 100644
> --- a/drivers/gpu/drm/i915/display/intel_quirks.c
> +++ b/drivers/gpu/drm/i915/display/intel_quirks.c
> @@ -358,6 +358,8 @@ void intel_init_dpcd_quirks(struct intel_dp *intel_dp,
>  	struct pci_dev *d =3D to_pci_dev(display->drm->dev);
>  	int i;
> =20
> +	intel_dp->quirks.mask =3D 0;
> +
>  	for (i =3D 0; i < ARRAY_SIZE(intel_dpcd_quirks); i++) {
>  		const struct intel_dpcd_quirk *q =3D &intel_dpcd_quirks[i];

[Severity: Medium]
Can clearing intel_dp->quirks.mask before the quirk loop race with
concurrent DP AUX transfers?

CPU0                                   CPU1
intel_dp_detect()
  ...
  intel_init_dpcd_quirks()
    intel_dp->quirks.mask =3D 0;
                                       auxdev_read_iter()
                                         ...
                                         intel_dp_aux_xfer()
                                           intel_dp_aux_fw_sync_len()
                                             intel_has_dpcd_quirk()
                                               <-- reads 0 (data race)
    q->hook(intel_dp)

intel_dp_detect() holds mode_config.connection_mutex, while
intel_dp_aux_xfer() holds aux->hw_mutex and dig_port->lock, so nothing
serializes this plain write against the plain load in
intel_has_dpcd_quirk().

During non-eDP re-detection on DISPLAY_VER >=3D 9, a concurrent AUX transfer
can observe quirks.mask as 0 and miss an active quirk like
QUIRK_FW_SYNC_LEN, programming the wrong Fast Wake sync pulse length in
DP_AUX_CH_CTL.

Building the new mask in a local variable and updating it once with
WRITE_ONCE(intel_dp->quirks.mask, mask), paired with READ_ONCE() in
intel_has_dpcd_quirk(), would avoid both the transient zero window and the
data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215210122.1232=
9-1-s.mavlenkov@mail.ru?part=3D1
