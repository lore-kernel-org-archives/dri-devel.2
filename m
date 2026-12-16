Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B93C606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 06:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDFRKXFm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF29210E0D3;
	Wed, 16 Dec 2026 06:55:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5157D1121E1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:55:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7D4D260F98;
 Wed, 16 Dec 2026 06:55:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23D001F01562;
 Wed, 16 Dec 2026 06:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797404124;
 bh=bVDbUUfVj/3yjdvU16nSNWBzENIC6dSZ9JO0C8P380k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EDFRKXFmeYM9zWmbfIo3FAXO1gMOFXPJeMbGsw3Vx6SjTldvXOSjMqZjsth5ZiATn
 +fAtCPNp2JzbT36w9HJYFjpvSDWFo0KV6qVDTISXqlYinp2OmMFrNEWdAtNqOj15X2
 gckoaC/PADrF6aM0jawNDp/fLknqoYi1e+M5LqwMeeFSOiyfRaLnjqObKcaCTbILc0
 s7pZ/FqQgtFJT1nFQM8Pqog9ofqnMgikGIYGEZxFS5VSpMhf9Xxrzp9b5Zyur28AJR
 h8kix+pQMJOvl9Eq/LFfFwK7ctLapS9TOv9pDxaWJst7mXPcJTDb0/hWRPsscQ50Rr
 GAwKS6tILRtZA==
Message-ID: <sashiko-outbox-272343@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/bridge: lontium-lt8713sx: fix firmware update error
 handling
To: "Linlin Yang" <yanglinlin@kylinos.cn>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216064645.412657-1-yanglinlin@kylinos.cn>
References: <20261216064645.412657-1-yanglinlin@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 06:55:23 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/bridge: lt8713sx: fw size check orphans < SZ_64K path in
  firmware upgrade
--

commit daf5819e49bc286d245a6a7be83c99369f60ee2e
Author: Linlin Yang <yanglinlin@kylinos.cn>

drm/bridge: lontium-lt8713sx: fix firmware update error handling

This commit rejects firmware files smaller than 64 KiB in
lt8713sx_prepare_firmware_data() and clears lt8713sx->fw after releasing
it on the error path.

> diff --git a/drivers/gpu/drm/bridge/lontium-lt8713sx.c b/drivers/gpu/drm/=
bridge/lontium-lt8713sx.c
> index 18696b75bec10..6037bb4b34fe8 100644
> --- a/drivers/gpu/drm/bridge/lontium-lt8713sx.c
> +++ b/drivers/gpu/drm/bridge/lontium-lt8713sx.c
> @@ -110,16 +110,22 @@ static int lt8713sx_prepare_firmware_data(struct lt=
8713sx *lt8713sx)
> =20
>  	dev_dbg(lt8713sx->dev, "Firmware size: %zu bytes\n", lt8713sx->fw->size=
);
> =20
> +	if (lt8713sx->fw->size < SZ_64K) {
> +		dev_err(lt8713sx->dev, "Firmware size too small\n");
> +		ret =3D -EINVAL;
> +		goto err_release;
> +	}

[Severity: Low]
Does rejecting firmware smaller than SZ_64K here contradict
lt8713sx_firmware_upgrade()?

lt8713sx_firmware_update() is the only caller of both functions and bails
out when lt8713sx_prepare_firmware_data() fails, so the < SZ_64K branch
in lt8713sx_firmware_upgrade() becomes unreachable dead code:

drivers/gpu/drm/bridge/lontium-lt8713sx.c:lt8713sx_firmware_upgrade() {
	...
	if (lt8713sx->fw->size < SZ_64K) {
		ret =3D lt8713sx_write_data(lt8713sx, lt8713sx->fw_buffer, SZ_64K);
		...
	} else {
		ret =3D lt8713sx_write_data(lt8713sx, lt8713sx->fw_buffer, lt8713sx->fw->=
size);
		...
	}
	...
}

If main-only images smaller than 64 KiB (such as SZ_64K - 1 bytes without
the CRC byte) are valid, lt8713sx_prepare_firmware_data() should handle
them instead of rejecting them.  Otherwise, the now-dead < SZ_64K branch
in lt8713sx_firmware_upgrade() should be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216064645.4126=
57-1-yanglinlin@kylinos.cn?part=3D1
