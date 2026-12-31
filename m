Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BFF4606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4qcUrlX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9200510E80D;
	Thu, 31 Dec 2026 20:32:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66FF810E80D
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:31:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5C3F960616;
 Thu, 31 Dec 2026 20:31:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84541F000C4;
 Thu, 31 Dec 2026 20:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798749112;
 bh=DUCB+Sk9MmdOL7GKy0oDnJ11Uu+JhpOYgt1A6JlrKvE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R4qcUrlXa2BdQonytr0p1rdS3ZI/JPCATGX43pKwHvBB3IaHsGmO7EbdNouMkLIsa
 F48G9fmcrg4m8QZsB56SLxp3F47ZnXCXyD3nABpQfJzprULctohIXAZ7G3Y4T/Ke7A
 Q85CDflXFVgNprvSBoxhqaLjJv8h/da1hNldWO0Z/fRhLr24S7TUzKjqby6WLSz+mB
 3tWyARo7sWUKrgFA8Y9NuVJSMneEXOptPXj0vdbd4CfvouI2PXuxg9doN/nXutpT4n
 vq/lBn1oy2OYb618erZDBJsKBKz1BZxg98tehRioOGkF7IXezHTJYC4iG7dV+sSbl2
 iTRfgjhIACv8w==
Message-ID: <sashiko-outbox-294243@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] accel/qaic: bound attach-slice entry processing
To: "Hao Liu" <15515732093@163.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <d1f717f4337f41808bcfb22e82d99d05.v4.15515732093@163.com>
References: <d1f717f4337f41808bcfb22e82d99d05.v4.15515732093@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 20:31:51 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] accel/qaic: unlocked dbc->nelem read and copy before ownership
  check
- [Medium] accel/qaic: -EINVAL instead of -ENOSPC for slice count
  exceeding nelem
--

commit 3f68d3c55fbd3cebbaf5ee1ea39620c245269e2c
Author: Hao Liu <15515732093@163.com>

accel/qaic: bound attach-slice entry processing

This commit rejects attach-slice ioctl requests whose count exceeds
dbc->nelem before copying the slice entries with vmemdup_array_user(),
prechecks each slice's SG range against remaining DBC capacity before
cloning, and frees the copied entries after releasing the SRCU read locks.

> diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_dat=
a.c
> index 9ae0a822db3c0..cc1b5e91ecc5b 100644
> --- a/drivers/accel/qaic/qaic_data.c
> +++ b/drivers/accel/qaic/qaic_data.c

[ ... ]

> @@ -1037,18 +1073,23 @@ int qaic_attach_slice_bo_ioctl(struct drm_device =
*dev, void *data, struct drm_fi
>  		goto unlock_dev_srcu;
>  	}
> =20
> -	user_data =3D u64_to_user_ptr(args->data);
> -
> -	slice_ent =3D memdup_user(user_data, arg_size);
> -	if (IS_ERR(slice_ent)) {
> -		ret =3D PTR_ERR(slice_ent);
> -		goto unlock_dev_srcu;
> -	}
> -
>  	obj =3D drm_gem_object_lookup(file_priv, args->hdr.handle);
>  	if (!obj) {
>  		ret =3D -ENOENT;
> -		goto free_slice_ent;
> +		goto unlock_dev_srcu;
> +	}
> +
> +	if (args->hdr.count > qdev->dbc[args->hdr.dbc_id].nelem) {
> +		ret =3D -EINVAL;
> +		goto put_bo;
> +	}

[Severity: Medium]
Should this return -ENOSPC instead of -EINVAL?

Previously, a request on an owned DBC with count > dbc->nelem failed with
-ENOSPC in qaic_attach_slicing_bo(), and exceeding dbc->nelem through
multi-segment SG expansion still returns -ENOSPC.  Returning -ENOSPC here
(after checking DBC ownership) preserves the existing UAPI behavior.

> +
> +	slice_ent =3D vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr=
.count,
> +				       sizeof(*slice_ent));
> +	if (IS_ERR(slice_ent)) {
> +		ret =3D PTR_ERR(slice_ent);
> +		slice_ent =3D NULL;
> +		goto put_bo;
>  	}

[Severity: High]
Can reading dbc->nelem and calling vmemdup_array_user() before acquiring
dbc->ch_lock race with DBC lifecycle changes and bypass ownership checks?

dbc->nelem is read outside dbc->ch_lock, while release_dbc() synchronizes
only on dbc->ch_lock before zeroing dbc->nelem and save_dbc_buf() writes
it during activation.  Because count > dbc->nelem is not re-checked after
taking dbc->ch_lock, a concurrent teardown and reactivation can slip by:

CPU0                              CPU1
qaic_attach_slice_bo_ioctl()
  read dbc->nelem (large)
                                  release_dbc()
                                    wakeup_dbc()  /* sync ch_lock */
                                    dbc->nelem =3D 0
                                    dbc->usr =3D NULL
                                  save_dbc_buf()
                                    dbc->nelem =3D small
                                    enable_dbc(..., usr)
  srcu_read_lock(&dbc->ch_lock)
  dbc->usr =3D=3D usr  /* passes */   <-- count > nelem not re-checked

Because dbc->usr !=3D usr is checked only later, any unprivileged user with
access to the accel device can probe another user's DBC with a bogus
args->data pointer and distinguish -EINVAL (count > nelem) from -EFAULT
(count <=3D nelem) to detect active DBCs and binary-search their nelem.

Switching to vmemdup_array_user() also lets a non-owner targeting an
active DBC trigger unaccounted vmalloc allocations and stall
copy_from_user() while holding usr->qddev_lock and qdev->dev_lock SRCU
read locks before being rejected by the ownership check.

Taking dbc->ch_lock and checking dbc->usr =3D=3D usr and
dbc->id !=3D qdev->ssr_dbc before reading dbc->nelem and copying slice_ent
(or re-checking count > dbc->nelem under dbc->ch_lock) would address
these issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/d1f717f4337f41808bc=
fb22e82d99d05.v4.15515732093@163.com?part=3D1
