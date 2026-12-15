Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48B3606A683
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ht+yYAWt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24B1811200F;
	Tue, 15 Dec 2026 15:06:02 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67F7F110000;
 Tue, 15 Dec 2026 15:05:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2307F42A9A;
 Tue, 15 Dec 2026 15:05:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4DC31F00936;
 Tue, 15 Dec 2026 15:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347155;
 bh=SJKIBKlGZ2i4Yv3hoR8rTiI7lU97TvhbjrdSzySWRkk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Ht+yYAWtjxzQ0CkWL0sScUENG5SDZLUiEjrcnhbItEt4mQk/6dWrGzNT/vIuJUpSM
 MYSM4qmC4leJMEe/QKYuf5SXS41qHwS9BUQpQbBSKWRs/vnNINl09FznxjaWaW88kW
 Rj7tOJlwuJHteYE0qSoz2nY07Mg1uAfIGbRAB5IA8riTcKu73RkJUEJNO2zMiYpant
 7RVMIrhm6UXTw5uFy/vsE8gsmPjtt+r+Yak/eUwy52U7HcKpbX81cIkEhwq2jltzUo
 12lHbqnynnu4MtRluAOpKVfQbedtXBrYyg02rH0fDDsK+TFH+6Jqt4ccqngdFKHLub
 Dl3mJt3NYhKvQ==
Message-ID: <sashiko-outbox-270907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 05/11] drm/i915/color: Factor out the plane CSC
 coefficient conversion
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-6-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-6-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:05:54 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915: ctm_to_csc_coeff() misses ilk_csc_convert_ctm() and
  CTM_COEFF_ABS()
--

commit f5a842ff6a59fab96776c2fb55ecf957b18d29bb
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/color: Factor out the plane CSC coefficient conversion

This commit extracts the single-coefficient S31.32 to hardware CSC format
conversion from xelpd_load_plane_csc_matrix() into a new ctm_to_csc_coeff()
helper.

> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm=
/i915/display/intel_color.c
> index cd611593277dd..e4e0d550495d5 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c
> @@ -3867,6 +3867,42 @@ static void icl_read_luts(struct intel_crtc_state =
*crtc_state)
>  	}
>  }
> =20
> +static u16 ctm_to_csc_coeff(u64 input)
> +{
> +	u64 abs_coeff =3D ((1ULL << 63) - 1) & input;

[Severity: Low]
Could ctm_to_csc_coeff() be moved above ilk_csc_convert_ctm() so both
callers can share it?  ilk_csc_convert_ctm() in the same file has an
identical copy of this conversion loop, and placing the helper alongside
ctm_to_twos_complement() would eliminate that duplication.

Also, abs_coeff open-codes ((1ULL << 63) - 1) & input instead of reusing the
existing CTM_COEFF_ABS(input) macro already defined in intel_color.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D5
