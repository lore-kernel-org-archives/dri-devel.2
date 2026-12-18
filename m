Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C99F606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lACbnr+7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A025610E5F7;
	Fri, 18 Dec 2026 12:06:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 540DC10E5F7
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:06:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB63C43843;
 Fri, 18 Dec 2026 12:06:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCCE31F000D9;
 Fri, 18 Dec 2026 12:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797595567;
 bh=6szIruktt6gDITRJd92qYGdUYGEwK+H1ae4ICkdG+to=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lACbnr+7HIwCQu9NJx///eVGo1gXVNigRNKNsn2m+ppdxFNlWZAyGjggPtK7yNaMV
 rUntHgs88t2L7WshIak2t2i/k6hP0MCAEOMj0RziNkX9VuBIwJogcM2W3csHjT2gtV
 /mPvM1vngzf29beA5jeouLVMTYthwUXOUhWhwDhxfsuTEDj0VDWtGUmW+dNRQfSWmc
 /SkhMRDoqYeWJMriAAmHRjWWggb7eHmq2F9bWhAoCa4U9Qt1AVTE1q9vZfX26vxkG6
 D8rusM59qEWPnIXH5mbCHDf8OS0GE3vDXDsEvuUVf3ewhyM5Lp7UzKKpKmmM8jL+66
 zNycFIZgwx54Q==
Message-ID: <sashiko-outbox-277541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: Do not let userspace request a
 privileged process
To: "Alexandru Marc Serdeliuc" <serdeliuk@yahoo.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-b4-fastrpc-privileged-v1-1-6e57a7b9b221@yahoo.com>
References: <20261218-b4-fastrpc-privileged-v1-1-6e57a7b9b221@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 12:06:07 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] misc: fastrpc: init.attrs filter leaves SYSTEM_PROCESS and
  upper bits unchecked
--

commit 7019788c9b1d3df0ee50dccb9121fef5580e1cca
Author: Alexandru Marc Serdeliuc <serdeliuk@yahoo.com>

misc: fastrpc: Do not let userspace request a privileged process

This commit clears FASTRPC_MODE_PRIVILEGED from init.attrs in
fastrpc_init_create_process() so userspace cannot request a privileged
process on the DSP.

Link: https://lore.kernel.org/all/ee38ceff-cd30-4e9a-aa22-79fd5e5463cb@oss.=
qualcomm.com/

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index ca5af64f39315..c8e942974459d 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -1692,6 +1692,12 @@ static int fastrpc_init_create_process(struct fast=
rpc_user *fl,
>  		goto err;
>  	}
> =20
> +	/*
> +	 * FASTRPC_MODE_PRIVILEGED must be set by the kernel, not by the
> +	 * caller. The driver has no policy to grant it, so always clear it.
> +	 */
> +	init.attrs &=3D ~FASTRPC_MODE_PRIVILEGED;
> +
>  	if (init.attrs & FASTRPC_MODE_UNSIGNED_MODULE)
>  		unsigned_module =3D true;

[Severity: Medium]
Does clearing only FASTRPC_MODE_PRIVILEGED still leave
FASTRPC_MODE_SYSTEM_PROCESS and undefined upper bits exposed to
unprivileged callers?

enum fastrpc_proc_attr in include/uapi/misc/fastrpc.h defines
FASTRPC_MODE_SYSTEM_PROCESS (bit 5) alongside FASTRPC_MODE_PRIVILEGED
(bit 6), and bits 7..31 of init.attrs are undefined.

Any unprivileged user who can open a non-secure FastRPC device node can
pass those bits to FASTRPC_IOCTL_INIT_CREATE, and
fastrpc_init_create_process() forwards init.attrs verbatim in inbuf.attrs
to the DSP via FASTRPC_RMID_INIT_CREATE_ATTR.

Should this mask init.attrs against an explicit allowlist of flags that
userspace is permitted to set, instead of clearing a single bit?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-fastrpc=
-privileged-v1-1-6e57a7b9b221@yahoo.com?part=3D1
