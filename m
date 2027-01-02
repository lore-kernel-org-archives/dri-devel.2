Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC954606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0yr5aS7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F70910ECDD;
	Sat,  2 Jan 2027 10:59:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84B7610ECDD
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:59:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 55923406AC;
 Sat,  2 Jan 2027 10:59:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239221F000D0;
 Sat,  2 Jan 2027 10:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798887573;
 bh=B34mfVb2l5JUrAhg/P8Ca/cC2w7YAyS7fvLmF7I17PA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=H0yr5aS7YtAw040afF1S76fdi95ltB2OvuJD3YnyiUY9OlvkINtR4lhp1mNpBU15Y
 ycehgVqxDJdWlIhKQkUvKJ8Ff8pd3RAc2xaMRe7R8d/PZLXe7n+m7+8RGxxZb6oSQ0
 paJrTGnKL47SQ5cax4RSwep5JC6rMlGg0483S+oTxy1veAM4SSB7kaVuvnUayiTRcq
 bSepWHnRyZ6YgWRl3E8eF1fnGnlQwRjSBIPLhIlSj92Kl53Jjuekhi04QrM2wJ08K0
 WINeLIcc+bPI4xnu2E8gjtO3QlmT+lORKhN6vAjlyOq0SHquPCWzwprqBpYlGu7t21
 OO5IufNQsI04A==
Message-ID: <sashiko-outbox-295341@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: lt9611: report unknown on HPD read error
To: "Jiawen Liu" <liu1298662399@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101074557.464-1-liu1298662399@gmail.com>
References: <20270101074557.464-1-liu1298662399@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:59:32 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/bridge: lt9611: unknown detect triggers uninit temp in
  lt9611_read_edid()
--

commit 5f40f7f64ecc514c6503c7f64da7fd914fbeafa5
Author: Jiawen Liu <liu1298662399@gmail.com>

drm/bridge: lt9611: report unknown on HPD read error

This commit checks the regmap_read() return value in
lt9611_bridge_detect() and returns connector_status_unknown on error
instead of updating lt9611->status to connector_status_disconnected.

> diff --git a/drivers/gpu/drm/bridge/lontium-lt9611.c b/drivers/gpu/drm/br=
idge/lontium-lt9611.c
> index 619ee6e95c512..58cc51f0ac663 100644
> --- a/drivers/gpu/drm/bridge/lontium-lt9611.c
> +++ b/drivers/gpu/drm/bridge/lontium-lt9611.c
> @@ -564,8 +564,12 @@ lt9611_bridge_detect(struct drm_bridge *bridge, stru=
ct drm_connector *connector)
>  	struct lt9611 *lt9611 =3D bridge_to_lt9611(bridge);
>  	unsigned int reg_val =3D 0;
>  	int connected =3D 0;
> +	int ret;
> +
> +	ret =3D regmap_read(lt9611->regmap, 0x825e, &reg_val);
> +	if (ret)
> +		return connector_status_unknown;

[Severity: Medium]
Can returning connector_status_unknown here cause lt9611_read_edid() to
read the uninitialized stack variable temp?

Because lt9611 sets DRM_BRIDGE_OP_HDMI, drm_bridge_connector_detect_ctx()
passes the status to drm_atomic_helper_connector_hdmi_update(), which only
returns early for connector_status_disconnected.  Returning
connector_status_unknown now falls through to lt9611_read_edid():

drivers/gpu/drm/bridge/lontium-lt9611.c:lt9611_read_edid() {
	unsigned int temp;
	...
		regmap_read(lt9611->regmap, 0x8540, &temp);

		if (temp & KEY_DDC_ACCS_DONE) {
			for (j =3D 0; j < EDID_LEN; j++) {
				regmap_read(lt9611->regmap, 0x8583, &temp);
				lt9611->edid_buf[i * EDID_LEN + j] =3D temp;
			}

On a persistent I2C failure, regmap_read() leaves temp untouched, so the
status checks evaluate uninitialized stack data and can fill
lt9611->edid_buf with uninitialized stack bytes while returning 0.

lt9611_bridge_edid_read() also ignores the return value of
lt9611_power_on(), powering on the chip on a transient HPD read error or
continuing into DDC reads after power-on fails.  Checking the return
values of lt9611_power_on() and regmap_read() would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101074557.464-=
1-liu1298662399@gmail.com?part=3D1
