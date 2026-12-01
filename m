Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC13606A338
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAtYXaJT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0027D10E8CD;
	Tue,  1 Dec 2026 09:07:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C77510E376;
 Tue,  1 Dec 2026 09:07:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 40D1F61F87;
 Tue,  1 Dec 2026 09:07:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2A631F000C1;
 Tue,  1 Dec 2026 09:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796116033;
 bh=HHkfQXpsJPEIynBkDIfoRkIYclOhp8MDy8e5yzh3g3A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bAtYXaJTBUk0Eh9maVMwdjZ9mJEofqyP4Z7MUw5zD18nrdgbwxWDs9nJvo0GrPtvi
 M3Cxhm9tfQEiDaasdxO0DHXn+2Wk99ENWasf+Ow8sFX46hrUT7S7cyQUvTv4hjoutJ
 2EXSI0zmqS9nUPQ0FroxV2hV9eLl6YoW9SWIpLAhR5jV8PmQlCqAWmPy/NZjTlCD0g
 jQM/Xe4NzNR7ZPVTJ2lUgfOGplKEwNJhmKNKA+bxZkzqsk321cMa/yByhz1NiUKJU6
 pXIUs5BAevX2DZED+N9XkYF3PPHjVxAg7U3ekdeLFUpU/SQ2pCMDeO+czPXL2DlGCU
 g+pD3CziG8e3g==
Message-ID: <sashiko-outbox-242910@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915/hdcp: Call drm_connector_list_iter_end() on
 early return
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261201085340.1471343-1-tzungbi@kernel.org>
References: <20261201085340.1471343-1-tzungbi@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 09:07:12 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [Critical] drm/i915/display: null pointer deref in
  intel_hdcp_required_content_stream() [1]
--

commit dc9e0e29bf2443e79a6b1bc4bcb651f3727d0798
Author: Tzung-Bi Shih <tzungbi@kernel.org>

drm/i915/hdcp: Call drm_connector_list_iter_end() on early return

This commit ensures drm_connector_list_iter_end() is called before
returning -EINVAL when the streams[] bounds check triggers in
intel_hdcp_required_content_stream().

> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/=
i915/display/intel_hdcp.c
> index dad0c854e4fa6..2c1ce65e7f9ad 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -145,8 +145,10 @@ intel_hdcp_required_content_stream(struct intel_atom=
ic_state *state,
>  		if (!new_conn_state || !new_conn_state->crtc)
>  			continue;
> =20
> -		if (drm_WARN_ON(display->drm, data->k >=3D INTEL_NUM_PIPES(display)))
> +		if (drm_WARN_ON(display->drm, data->k >=3D INTEL_NUM_PIPES(display))) {
> +			drm_connector_list_iter_end(&conn_iter);
>  			return -EINVAL;
> +		}
> =20
>  		data->streams[data->k].stream_id =3D
>  			intel_conn_to_vcpi(state, connector);

[Severity: Critical]
This problem wasn't introduced by this patch, but earlier in this loop in
intel_hdcp_required_content_stream(), can intel_encoder_is_mst() trigger a
NULL pointer dereference [1] when evaluating a connected but inactive
MST connector?

drivers/gpu/drm/i915/display/intel_hdcp.c:intel_hdcp_required_content_strea=
m() {
	...
	for_each_intel_connector_iter(connector, &conn_iter) {
		if (connector->base.status =3D=3D connector_status_disconnected)
			continue;

		if (!intel_encoder_is_mst(intel_attached_encoder(connector)))
			continue;
	...
}

An inactive connector in an MST topology has no attached encoder, so
intel_attached_encoder() returns NULL and intel_encoder_is_mst()
unconditionally dereferences encoder->type.

[1] https://sashiko.dev/#/bug/linux-e7eb43c9-05b7-4152-87a3-a523da195086

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201085340.1471=
343-1-tzungbi@kernel.org?part=3D1
