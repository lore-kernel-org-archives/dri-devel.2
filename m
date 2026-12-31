Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3D6606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYfiBIFK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72A1F10EE53;
	Thu, 31 Dec 2026 01:25:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5781710EE53
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:25:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 32F1B4227B;
 Thu, 31 Dec 2026 01:25:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045EA1F000DA;
 Thu, 31 Dec 2026 01:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798680353;
 bh=d54IPBA2iwL2+UhXMFzv1LeoQpVR9jg7fZb/gq+20hY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VYfiBIFKHEsRt/Eb5/6z0LI9sNIbwGVF9orv2QFyMm0upH8af5xg77M+0NQ7Eqfwj
 ryQijznTn5CyTaql1XiIqZ/xP0Z7V3sP9MS7adgqnc8ulDqJVehC1BDHMqiXz6q6BE
 MqPIMT6Aoo4TLHy/41nXITeI6+KCbm/Rsg9VKKaQkVAB42FOnJpNtVbuNCKKFf0x4g
 lDS/KCyjjuaJALso4z99yq1miMu0twpEwBrKVZD0fXyxV3EAYlfntb44BRSp4BvKdE
 fZx4kMgtRWeqwJy+tzLWYo7v9K6SvjhSYPYDex+zHeC8R+Y/IQTVK+7+ltgEkOHhGk
 OA5bqnDdX60SQ==
Message-ID: <sashiko-outbox-293471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/11] video/hdmi: Unpack HF-VSIF in
 hdmi_infoframe_unpack()
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261231-hdmi21-allm-v1-7-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
 <20261231-hdmi21-allm-v1-7-e7318ba37732@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 01:25:52 +0000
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
- [Low] video/hdmi: vendor infoframe unpack mutates output frame before
  validation
--

commit fca002246b332481797c94fa0a9fe037190d4b87
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

video/hdmi: Unpack HF-VSIF in hdmi_infoframe_unpack()

This commit extends hdmi_vendor_any_infoframe_unpack() to decode HDMI Forum
Vendor Specific InfoFrames (HF-VSIF) alongside legacy HDMI VSIFs, factoring
both payload decoders into separate helpers and raising the accepted payload
length limit to HDMI_MAX_INFOFRAME_SIZE.

> diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
> index 874ad6a045a08..1b0b31df6ec17 100644
> --- a/drivers/video/hdmi.c
> +++ b/drivers/video/hdmi.c
> @@ -2006,9 +2006,140 @@ static int hdmi_audio_infoframe_unpack(struct hdm=
i_audio_infoframe *frame,

[ ... ]

> +static int
> +hdmi_forum_vendor_infoframe_unpack_payload(struct hdmi_forum_vendor_info=
frame *hfvf,
> +					   const u8 *ptr, size_t length)
> +{

[ ... ]

> +	ret =3D hdmi_forum_vendor_infoframe_init(hfvf);
> +	if (ret)
> +		return ret;
> +
> +	hfvf->ccbpc =3D (ptr[4] >> 4) & 0xf;
> +	hfvf->allm =3D !!(ptr[4] & BIT(1));
> +	hfvf->s3d_valid =3D !!(ptr[4] & BIT(0));
> +
> +	if (!hfvf->s3d_valid)
> +		return 0;
> +
> +	if (length < consumed + 1)
> +		return -EINVAL;

[ ... ]

> +	if (hfvf->s3d_dispdata_present) {
> +		u8 dlen;
> +
> +		if (length < consumed + 1)
> +			return -EINVAL;
> +		hfvf->s3d_dispdata_version =3D (ptr[consumed] >> 5) & 0x7;
> +		dlen =3D ptr[consumed] & 0x1f;
> +		hfvf->s3d_dispdata_length =3D dlen;
> +		consumed++;
> +		if (!dlen || length < consumed + dlen ||
> +		    dlen > sizeof(hfvf->s3d_data))
> +			return -EINVAL;

[Severity: Low]
Can hdmi_forum_vendor_infoframe_unpack_payload() leave *hfvf partially
populated on error?

hdmi_forum_vendor_infoframe_init() sets type to HDMI_INFOFRAME_TYPE_VENDOR
and writes fields (including unvalidated s3d_dispdata_length and
s3d_metadata_length) before the length checks return -EINVAL.  The same
applies to hdmi_vendor_infoframe_unpack_payload() for lengths up to 27.

Other unpack helpers validate inputs before calling *_init(), and
intel_read_infoframe() passes a persistent &pipe_config->infoframes.hdmi
without clearing it on error.  With type left set, intel_dump_infoframe()
and pipe_config_infoframe_mismatch() log bogus partially decoded fields.

Unpacking into a local struct and copying into *hfvf and *hvf only on
success would leave the caller's frame untouched on error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-hdmi21-all=
m-v1-0-e7318ba37732@collabora.com?part=3D7
