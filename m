Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B83606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:27:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pso0K4DE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06E9110E6AF;
	Thu, 31 Dec 2026 01:26:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F3E910F0F9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:26:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4713C60233;
 Thu, 31 Dec 2026 01:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2AF1F000DA;
 Thu, 31 Dec 2026 01:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798680410;
 bh=TxmmbTmw8CBNdCes6DExZNLbc+Dz//b+7F+Gcq+TyYA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Pso0K4DE74LQNLZK7004LDIH8smOKm1obvni8E5nH5TWBTsbKI+sUtqljgH/8X0rh
 5zILfJZk1zFKxxejouqNVCdaKPc6j3JmfU9dTAnnZ0dag6uumJNQSyI0J4WWo3/IC8
 fxqWOrEUsZqYVDjZy2Tfh7mRQPzhIOfki0yDsTRjVBTvx3uKnX1SH81Iqa37KsojZ4
 jBAW2M+9yIlQ8vcRNbrMIsNwXfshEDS+gPpaOnASspb1emT6XiDT3GhXXeTnl5GqBF
 RYrxZt/PWkRJWMpzzH+iDvty6y27IwQPOyjgIOLoNbAx2t/gLOCpV6ihTd+rnoQsew
 nb3akbcB/miJw==
Message-ID: <sashiko-outbox-293472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/11] drm/display/hdmi: Emit HF-VSIF when ALLM is enabled
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-hdmi21-allm-v1-5-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
 <20261231-hdmi21-allm-v1-5-e7318ba37732@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 01:26:49 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/display/hdmi: allm_mode changes silently ignored until
  unrelated modeset
--

commit 37db76e4e1f752666c5a9f68f3919f7dcd58f62a
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/display/hdmi: Emit HF-VSIF when ALLM is enabled

This commit resolves the ALLM state in
drm_atomic_helper_connector_hdmi_check() and emits an HF-VSIF (along with
the CTA-861-G VIC in the AVI InfoFrame for HDMI 1.4b 4Kx2K modes) when ALLM
is signalled to the sink.

> diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gp=
u/drm/display/drm_hdmi_state_helper.c
> index 40f5b76a1cf47..fc40a28c71fc6 100644
> --- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
> +++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c

[ ... ]

> @@ -918,6 +1000,18 @@ int drm_atomic_helper_connector_hdmi_check(struct d=
rm_connector *connector,
> =20
>  	new_conn_state->hdmi.is_limited_range =3D hdmi_is_limited_range(connect=
or, new_conn_state);
> =20
> +	/*
> +	 * FIXME: A change of the resolved ALLM state only requires the HF-VSIF
> +	 * to be updated, but the HDMI state helper provides no way to update
> +	 * infoframes without a full modeset, since drivers only reprogram them
> +	 * from their enable path. As userspace doesn't expect "allm_mode"
> +	 * changes to require a modeset, the updated HF-VSIF only reaches the
> +	 * sink on the next modeset, similarly to HDR output metadata changes.
> +	 */
> +	ret =3D hdmi_compute_allm(connector, new_conn_state);
> +	if (ret)
> +		return ret;
> +
>  	ret =3D hdmi_generate_infoframes(connector, new_conn_state);
>  	if (ret)
>  		return ret;

[Severity: High]
Should drm_atomic_helper_connector_hdmi_check() silently defer allm_mode
changes until the next modeset instead of updating the infoframes or
setting crtc_state->mode_changed =3D true?

HDMI state helper drivers such as vc4 and dw-hdmi-qp only call
drm_atomic_helper_connector_hdmi_update_infoframes() during enable.  When
userspace toggles allm_mode on an active display, the atomic commit
succeeds without updating hardware, even with DRM_MODE_ATOMIC_ALLOW_MODESET.

Because connector->state is still swapped, the property and debugfs
infoframe dumps report the new HF-VSIF while the wire still carries the
old frame.  Drivers like i915 and dw-hdmi set crtc_state->mode_changed
for HDR_OUTPUT_METADATA changes rather than silently deferring them.

Documenting this deferred behavior in drivers/gpu/drm/drm_connector.c
weakens the new UAPI contract.  Also, the FIXME states only the HF-VSIF
needs updating, but HDMI 1.4b 4Kx2K modes also change the AVI InfoFrame
video_code in hdmi_generate_avi_infoframe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-hdmi21-all=
m-v1-0-e7318ba37732@collabora.com?part=3D5
