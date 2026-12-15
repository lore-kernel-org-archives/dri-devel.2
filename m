Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA799606A329
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bkUc3j5P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26E3511200D;
	Tue, 15 Dec 2026 15:11:24 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8728710FFE8;
 Tue, 15 Dec 2026 15:11:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7E2E062543;
 Tue, 15 Dec 2026 15:11:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673F41F01564;
 Tue, 15 Dec 2026 15:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347476;
 bh=Z9butDY6LZQH2taXRTkKv3W2Yp3KtGzqXh0Ref+6uk4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bkUc3j5PPG1yzbY4xCKQsnIiVHIr5m+BKlrYY+M0X4L+aVTXBzI3/2iXyHacw/mbr
 qaqrePtY0o8lJUn4ifOLRJl6JJVeCpgelVqpkx1NOSC5sMX1NuLl77ZRSCDI+h2ssb
 pBUQOT/ZO1Lsbq/meMXm0R7sBGxuOdE78ma7w/INr449JfOYh/APtCf9cYiQ+LDtoH
 fTp05u5Qapbg20AZMwWCb/ds0hTr3ErHDQdecmN+ubAzoTczwU7UdXT4mGbNhvTcug
 WNHdZWkUPgy1m/CVanSND1fnWFgmNrfNlDf3ziH+y7Ck8Y3Xd0qfRPzMuWvuKPJtdr
 rzdpuD7Lin3yA==
Message-ID: <sashiko-outbox-270913@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 06/11] drm/i915/cursor: Program the cursor 3x3 CSC
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-7-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-7-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:11:14 +0000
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
- [Low] drm/i915: signed int shift overflow in
  intel_color_load_cursor_csc_matrix()
--

commit 73e35c8d682dfafecf76314a5304bf18c4620dda
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/i915/cursor: Program the cursor 3x3 CSC

This commit adds programming for the cursor 3x3 CSC matrix coefficients
from the plane color pipeline state and enables the cursor CSC in CURCNTR
when a CTM is configured.

> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm=
/i915/display/intel_color.c
> index e4e0d550495d5..97ec07ae6d89d 100644
> --- a/drivers/gpu/drm/i915/display/intel_color.c
> +++ b/drivers/gpu/drm/i915/display/intel_color.c

[ ... ]

> @@ -3970,6 +3971,35 @@ xelpd_load_plane_csc_matrix(struct intel_dsb *dsb,
>  			   ctm_to_twos_complement(input[11], 0, 12));
>  }
> =20
> +static void
> +intel_color_load_cursor_csc_matrix(struct intel_dsb *dsb,
> +				   const struct intel_plane_state *plane_state)
> +{
> +	struct intel_display *display =3D to_intel_display(plane_state);
> +	enum pipe pipe =3D to_intel_plane(plane_state->uapi.plane)->pipe;
> +	const struct drm_color_ctm *ctm =3D plane_state->hw.ctm->data;
> +	u16 coeffs[9];
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(coeffs); i++)
> +		coeffs[i] =3D ctm_to_csc_coeff(ctm->matrix[i]);
> +
> +	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 0),
> +			   coeffs[0] << 16 | coeffs[1]);
> +	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 1),
> +			   coeffs[2] << 16);
> +
> +	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 2),
> +			   coeffs[3] << 16 | coeffs[4]);
> +	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 3),
> +			   coeffs[5] << 16);
> +
> +	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 4),
> +			   coeffs[6] << 16 | coeffs[7]);
> +	intel_de_write_dsb(display, dsb, CUR_CSC_COEFF(display, pipe, 5),
> +			   coeffs[8] << 16);
> +}

[Severity: Low]
Can shifting coeffs[] left by 16 cause a signed int shift overflow?

coeffs[] is declared as u16, so integer promotion widens the left operand
to signed int before << 16.  Whenever userspace supplies a negative CTM
entry (standard in 3x3 gamut conversion matrices), ctm_to_csc_coeff()
sets bit 15, shifting into the sign bit of int.

Under CONFIG_UBSAN_SHIFT, this triggers a shift-out-of-bounds splat (or a
trap under CONFIG_UBSAN_TRAP / panic_on_warn).  Declaring coeffs as u32
or casting the shifted operand to u32 avoids the undefined shift.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D6
