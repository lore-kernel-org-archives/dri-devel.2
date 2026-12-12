Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022B7606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:29:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMZ3kn+g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7889310EA83;
	Sat, 12 Dec 2026 00:29:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 291C910EA83
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 00:29:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A21E460252;
 Sat, 12 Dec 2026 00:29:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 468CB1F00936;
 Sat, 12 Dec 2026 00:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797035375;
 bh=IC61RXe3+q6YCc+UlJPPQhndgg/jMrfgAmtIpfBHTrw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gMZ3kn+gjdUtJumaWm2d2Bmlp/GBz1eT050uCNCi0dy2UazLsEEkvJ58xBv0tO5o/
 fLvqjUSe1Cng0BnYg1UJu6G+qlmnHMDsv9oj3lldRPWPhVU4FVjcK5Cd5X/CK2Uf7B
 Q5kHfIyM8RqLZ4UuL3rzWcQtLpC7cWERZXUkdfvf9qmTZa/wHQjTqOpEAcZOTSDMML
 2pGkOzbBjVexdV3mFXd72eOGinj3D3IJW5AQaX0c9gyPoGrBfoWH/N6ruA7Dq6lJRh
 i//lA0F+VBtyLSDBSLsXqBwJin5Dz/dkgwDzH9XvAznPU10B/kV7THCIQTFvBoHJer
 R8DzmYmkmkuQA==
Message-ID: <sashiko-outbox-264812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] drm/imagination: Support open-source firmware under
 powervr/libregpu/
To: =?utf-8?b?QWxhc3RhaXIgRCdTaWx2YQ==?= <alastair@d-silva.org>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261212-pvr-libregpu-fw-rfc-4500aedd@d-silva.org>
References: <20261212-pvr-libregpu-fw-rfc-4500aedd@d-silva.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:29:34 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/imagination: pvr_request_firmware() masks non-ENOENT
  primary load errors
- [Medium] drm/imagination: firmware_request_nowarn() stalls probe on
  sysfs fallback
- [Low] drm/imagination: pvr_request_firmware() omits primary path in
  error log
--

commit c1588414a66536076abf6f757a3155f329eeafb4
Author: Alastair D'Silva <alastair@d-silva.org>

drm/imagination: Support open-source firmware under powervr/libregpu/

This commit adds a second firmware lookup path under powervr/libregpu/
alongside the existing powervr/rogue_* path, with a prefer_open_fw module
parameter to control which path is tried first.

> diff --git a/drivers/gpu/drm/imagination/pvr_device.c b/drivers/gpu/drm/i=
magination/pvr_device.c
> index 992509d95d289..11fc34d53f1b1 100644
> --- a/drivers/gpu/drm/imagination/pvr_device.c
> +++ b/drivers/gpu/drm/imagination/pvr_device.c

[ ... ]

> @@ -373,35 +380,44 @@ static int
>  pvr_request_firmware(struct pvr_device *pvr_dev)
>  {
>  	struct drm_device *drm_dev =3D &pvr_dev->base;
> -	char *filename;
> +	const char *const bases[2] =3D {
> +		pvr_prefer_open_fw ? "powervr/libregpu/rogue" : "powervr/rogue",
> +		pvr_prefer_open_fw ? "powervr/rogue" : "powervr/libregpu/rogue",
> +	};

[ ... ]

> +		/*
> +		 * Avoid noisy warnings when the first candidate is absent and
> +		 * the fallback succeeds.
> +		 */
> +		if (i =3D=3D 0)
> +			err =3D firmware_request_nowarn(&fw, filename, drm_dev->dev);
> +		else
> +			err =3D request_firmware(&fw, filename, drm_dev->dev);

[Severity: Medium]
Can firmware_request_nowarn() stall probe for 60 seconds when only the
fallback firmware is installed?

Unlike request_firmware_direct(), firmware_request_nowarn() omits
FW_OPT_NOFALLBACK_SYSFS.  With CONFIG_FW_LOADER_USER_HELPER_FALLBACK or
force_sysfs_fallback enabled, a missing primary file blocks in
firmware_fallback_sysfs() for the 60-second timeout before trying bases[1].

Using request_firmware_direct() for the first candidate avoids the
usermode-helper timeout while still allowing the final request_firmware()
call to use sysfs fallback if needed.

> +
> +		if (!err) {
> +			drm_info(drm_dev, "loaded firmware %s\n", filename);
> +			kfree(filename);
> +			pvr_dev->fw_dev.firmware =3D fw;
> +			return devm_add_action_or_reset(drm_dev->dev,
> +							pvr_release_firmware,
> +							pvr_dev);
> +		}

[Severity: Medium]
Should the fallback to bases[1] happen only when err is -ENOENT?

If the primary firmware exists on disk but fails to load with an error such
as -EIO or -EACCES, firmware_request_nowarn() suppresses the loader warning
and the loop silently falls back to the non-preferred firmware, or
overwrites the real error with -ENOENT if bases[1] is absent.

Returning immediately and logging the error when err !=3D -ENOENT would
preserve the failure and respect prefer_open_fw.

> =20
> -	return devm_add_action_or_reset(drm_dev->dev, pvr_release_firmware, pvr=
_dev);
> +		if (i + 1 =3D=3D ARRAY_SIZE(bases))
> +			drm_err(drm_dev, "failed to load firmware %s (err=3D%d)\n",
> +				filename, err);

[Severity: Low]
Will this error message omit the primary firmware path when neither file is
present?

With the default prefer_open_fw=3D0, bases[0] (powervr/rogue_*) fails silen=
tly
under firmware_request_nowarn(), so only bases[1] (powervr/libregpu/rogue_*)
is logged on failure.  Reporting both attempted paths when all candidates
fail would keep the diagnostic message accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-pvr-libreg=
pu-fw-rfc-4500aedd@d-silva.org?part=3D1
