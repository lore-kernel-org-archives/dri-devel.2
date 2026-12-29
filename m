Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74490606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCm6Tuaz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0CDB10F5B2;
	Tue, 29 Dec 2026 13:07:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B30F410F5B4
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:07:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9CAAB43659;
 Tue, 29 Dec 2026 13:07:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7001F000D9;
 Tue, 29 Dec 2026 13:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549629;
 bh=uLl4xs9MS9WRYw01496O8PwyjTcZdP70JZVTcK58fKs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SCm6Tuaz6p4jYdOPNBNFLV2b9HM60AtDy+wq4neg8OO+P2dVWDIJBYIm9VbfGGI4M
 wVKaCjQvZqial47WHgUJYp43muffOa2FZNFPhGjfD06YW9brYfVpRNgk0nv/7RwLV3
 y9YznljqitrJQJS5Ge7Z1uvf57rFyMZgmBMoVFnZmNandaDzZ38ASl0zxIsGNU9Tuh
 kUE7qDFBVx1vTZJdaeDCBta78SOCa3v6AIUhFpSut/BalM88a2idL1g+m1hg9H1URa
 289vRR1fKgRcXGJw++XFQ6LD5jWgkRLbdHuGnbN5hlSh/S0Ib5YH/WJaTu1iFGtXm1
 vjEwAAHLSjomQ==
Message-ID: <sashiko-outbox-291567@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau: check push buffer range before writing the
 return jump
To: "Shahak Morag" <smorag@akamai.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-p-16-v1-1-b2867d778b6c@akamai.com>
References: <20261229-p-16-v1-1-b2867d778b6c@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 13:07:09 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: check push[i].length < 8 instead of end < 8 in
  pushbuf
--

commit b0293efc3c7a974f3872d3e75633e0daf844402b
Author: Shahak Morag <smorag@akamai.com>

drm/nouveau: check push buffer range before writing the return jump

This commit validates each push buffer entry's offset and length against
the buffer object size in nouveau_gem_ioctl_pushbuf() on pre-NV25
chipsets before writing the return jump.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouv=
eau/nouveau_gem.c
> index 51188be57221f..5648da5c3c55c 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_gem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
> @@ -895,6 +895,21 @@ nouveau_gem_ioctl_pushbuf(struct drm_device *dev, vo=
id *data,
>  			PUSH_DATA(&chan->chan.push, 0);
>  		}
>  	} else {
> +		/* The return jump is written at the end of each push buffer. */
> +		for (i =3D 0; i < req->nr_push; i++) {
> +			struct nouveau_bo *nvbo =3D (void *)(unsigned long)
> +				bo[push[i].bo_index].user_priv;
> +			u64 end;
> +
> +			if (unlikely(check_add_overflow(push[i].offset,
> +							push[i].length, &end) ||
> +				     end < 8 || end > nvbo->bo.base.size)) {
> +				NV_PRINTK(err, cli, "push %d outside of bo\n", i);
> +				ret =3D -EINVAL;
> +				goto out;
> +			}
> +		}

[Severity: Medium]
Should this check push[i].length < 8 instead of end < 8?

If userspace passes push[i].offset =3D=3D nvbo->bo.base.size and
push[i].length =3D=3D 0, end >=3D 8 still holds.  nouveau_bo_wr32() then wr=
ites
the return jump before push[i].offset, corrupting earlier data, while
PUSH_JUMP() jumps past the end of the buffer object and risks a GPU hang.

Checking push[i].length < 8 still implies end >=3D 8 and keeps both
push[i].offset and the 8-byte return-jump suffix inside the push range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-16-v1-1-=
b2867d778b6c@akamai.com?part=3D1
