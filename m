Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 567EF606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gg8dzVxL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0F9810E36A;
	Fri, 11 Dec 2026 18:55:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B651310E36A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:55:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 103C360D74
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:55:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88FC1F01562;
 Fri, 11 Dec 2026 18:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797015339;
 bh=bHqEK2SNnZzY1w/2Cr1b/tZVf8PU6uGhJqrnj8GucTA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gg8dzVxLlgWwi6GXiUjQjwClV+mZe6g6kLqPF7SzzltKSpSjg6NOq6bB3APtNsNPC
 B07K+hdjU8t44UuLSt2W1pt6wlqH0djtIaYBPV2hKxbAJgo3GWc0GJ/bNDocRixnol
 kztPed3IF+kT/KSuFwxvi4agLQiAtYAuGq8l+i8U6TXTG49lCwS2NjT6s5Iue+fbY4
 VYsQZGsEf7oW/53XMJhZiuquxyVWUj/RV4/zUeAFhP0age/TE8C/+93krnJDPE9ZBo
 v+2awnoE/O4DIxNKBB467jnGh+Nr5NcsFKuUqemq5if8QKYXDSbItdUeXJk9Z00Ubl
 YTdcoyLFcGeiA==
Message-ID: <sashiko-outbox-264342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 15/30] drm/encoder: Create
 atomic_sro_get_current_crtc hook
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-15-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-15-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:55:39 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/encoder: atomic_sro_get_current_crtc() lacks error reporting
  contract
--

commit 677f919176fcd748f695051d06ea3ea278a0f837
Author: Maxime Ripard <mripard@kernel.org>

drm/encoder: Create atomic_sro_get_current_crtc hook

This commit adds the optional atomic_sro_get_current_crtc() callback to
struct drm_encoder_funcs so bridge connector readout code can query
which CRTC is currently driving an encoder.

> diff --git a/include/drm/drm_encoder.h b/include/drm/drm_encoder.h
> index eded7c34481a2..7f41ec0a68dcc 100644
> --- a/include/drm/drm_encoder.h
> +++ b/include/drm/drm_encoder.h
> @@ -89,6 +89,24 @@ struct drm_encoder_funcs {
>  	 * Allows encoders to create encoder-specific debugfs files.
>  	 */
>  	void (*debugfs_init)(struct drm_encoder *encoder, struct dentry *root);
> +
> +	/**
> +	 * @atomic_sro_get_current_crtc:
> +	 *
> +	 * This optional hook is called during hardware state readout
> +	 * to determine which CRTC is currently driving this encoder.
> +	 *
> +	 * It is needed by the bridge connector readout code to
> +	 * establish the CRTC-encoder-connector association from the
> +	 * hardware state, since the relationship between a CRTC and
> +	 * an encoder is not a fixed mapping at the framework level.
> +	 *
> +	 * RETURNS:
> +	 *
> +	 * The CRTC currently associated with the encoder if enabled,
> +	 * NULL otherwise.
> +	 */
> +	struct drm_crtc *(*atomic_sro_get_current_crtc)(struct drm_encoder *enc=
oder);

[Severity: Low]
Should atomic_sro_get_current_crtc() be able to report errors?

The SRO framework expects readout hooks to return a negative error code
when hardware state cannot be read or is in an unsupported configuration
so initialization falls back to the regular path, and pointer-returning
SRO hooks like atomic_sro_build_state() return an ERR_PTR() on failure.

With a CRTC-or-NULL return contract, an encoder driver that reads
hardware registers or encounters an unsupported mux state cannot
distinguish a readout failure from a disabled encoder without changing
this hook and its bridge callers later.

Allowing ERR_PTR() returns, or returning an int with a struct drm_crtc **
out-parameter, would align this hook with the rest of the SRO API.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D15
