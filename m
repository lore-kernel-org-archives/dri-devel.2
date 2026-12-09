Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F98606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCL5+XNY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46E7310E54D;
	Wed,  9 Dec 2026 06:53:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F34310E54D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:53:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2A60644114;
 Wed,  9 Dec 2026 06:53:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFD3D1F00936;
 Wed,  9 Dec 2026 06:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799233;
 bh=dwE7wDC8lSm7iLKtC0m+LPgJVLPUPHd43dIGPwlUiqg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jCL5+XNYzcy42UjYcbmupBi4GU5mPJbtMjhlPKUYPOvkbNBMzGJQj9944i7naZfJ3
 3/Gjln2p66fePj9/wefyFlyG+HdUHPUamQ9JG6MRPyfiqAcNdcmUDWNNHSFyD9Z7Z+
 gcWZlJmuMtZh7qiwOiy0W7hMt9PHh7sYjWx5X0qLXnRCV+QniygjggLaI4t4FuTJgD
 v4+k4BE55OCy/BcrGd7VothNcMHa6JFJyO8boID1iUnlzDGx17iVYRne1Pt3YOMRci
 keL5iqQbCkcWwOn+UIBIzwMiFxqxZfhIk3YE2XUy1oxOJnm0Ygoka8aGbh2R0IqsxT
 lxJ/L24b37r3Q==
Message-ID: <sashiko-outbox-258174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] accel/amdxdna: Don't report another process's
 BO usage without CAP_PERFMON
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-amdxdna-query-perm-v1-2-1eef72bd1564@gmail.com>
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
 <20261209-amdxdna-query-perm-v1-2-1eef72bd1564@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:53:52 +0000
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
- [Medium] accel/amdxdna: unconditional perfmon_capable() breaks audit
  and self-queries
--

commit af4895521ce35a13c99dc0a5b22467308b43be41
Author: Suyuan Wang <stevewong@hust.edu.cn>

accel/amdxdna: Don't report another process's BO usage without CAP_PERFMON

This commit restricts DRM_AMDXDNA_BO_USAGE queries for other processes
to callers with CAP_PERFMON or CAP_SYS_ADMIN, and uses
amdxdna_client_is_current() to match clients for unprivileged callers.

> diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/=
amdxdna_gem.c
> index 3de8e1b55aea4..1bb671e213627 100644
> --- a/drivers/accel/amdxdna/amdxdna_gem.c
> +++ b/drivers/accel/amdxdna/amdxdna_gem.c

[ ... ]

> @@ -1602,6 +1603,7 @@ int amdxdna_drm_get_bo_usage(struct drm_device *dev=
, struct amdxdna_drm_get_arra
>  	size_t min_sz =3D min(args->element_size, sizeof(struct amdxdna_drm_bo_=
usage));
>  	char __user *buf =3D u64_to_user_ptr(args->buffer);
>  	struct amdxdna_dev *xdna =3D to_xdna_dev(dev);
> +	bool all =3D perfmon_capable();
>  	struct amdxdna_client *tmp_client;
>  	struct amdxdna_drm_bo_usage tmp;
> =20
> @@ -1616,12 +1618,17 @@ int amdxdna_drm_get_bo_usage(struct drm_device *d=
ev, struct amdxdna_drm_get_arra
>  	if (!tmp.pid)
>  		return -EINVAL;
> =20
> +	/* Other processes need CAP_PERFMON */
> +	if (!all && tmp.pid !=3D task_tgid_nr(current))
> +		return -EPERM;
> +
>  	tmp.total_usage =3D 0;
>  	tmp.internal_usage =3D 0;
>  	tmp.heap_usage =3D 0;
> =20
>  	list_for_each_entry(tmp_client, &xdna->client_list, node) {
> -		if (tmp.pid !=3D tmp_client->pid)
> +		if (all ? tmp.pid !=3D tmp_client->pid :
> +			  !amdxdna_client_is_current(tmp_client))
>  			continue;
> =20
>  		mutex_lock(&tmp_client->mm_lock);

[Severity: Medium]
Should perfmon_capable() be called only when tmp.pid differs from
task_tgid_nr(current)?

Calling perfmon_capable() at function entry runs audited capable() checks
before input validation or the self-PID check.  That produces spurious
LSM audit denials on self-queries by confined processes and sets
PF_SUPERPRIV even on self-queries or invalid ioctls.

Branching the client loop on all also forces privileged self-queries onto
the open-time tmp_client->pid instead of amdxdna_client_is_current().  If
a privileged process queries its own PID on an inherited or passed DRM
fd, it skips its own client and gets 0.

Computing bool other =3D tmp.pid !=3D task_tgid_nr(current) after validating
tmp.pid, checking if (other && !perfmon_capable()), and branching the
loop on other avoids both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-amdxdna-qu=
ery-perm-v1-0-1eef72bd1564@gmail.com?part=3D2
