Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E1606A330
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 06:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TbNUyy70
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 905AD10E97B;
	Wed,  9 Dec 2026 06:56:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D725410E97B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 06:56:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 62EB944F91;
 Wed,  9 Dec 2026 06:56:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341A61F00A04;
 Wed,  9 Dec 2026 06:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799384;
 bh=qPcUmftQ8CHgC0LlrhI/hC31JHOX0MqsaxsNjSuuEcA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TbNUyy703qaVcsqYRpVjvnzI9lnGruHmeyWM7eQQsIvm+YK+FF/uAVxpLHMzOJbmX
 O7cpfO1UB5ZkASNAZvmHdNnZZi6bh84uzul2ZFaKk9e4n5dlva6J2DM1UbwXKawxkP
 IT6vvuhj9FxtttFMQOwVsD8Ods1aOuwPVO9Rg4Rjyuu2jRH43C8GXW8fSsYIZhsf4y
 U5+7rJ43/wqqKgXkn8jHlSjeci/GJApSWdSS7UrVn3NViNCsxXVyno9bI6ZK0zA+Yb
 ypdzGQpl60NyL5UPlRQRwkC8bmqklACPG3gEs/jVFFAZiqQ9PgHus0Zi+IXdCvpE/F
 mpdDqI1qjLc+g==
Message-ID: <sashiko-outbox-258192@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/2] accel/amdxdna: Only show other processes'
 hardware contexts with CAP_PERFMON
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209-amdxdna-query-perm-v1-1-1eef72bd1564@gmail.com>
References: <20261209-amdxdna-query-perm-v1-0-1eef72bd1564@gmail.com>
 <20261209-amdxdna-query-perm-v1-1-1eef72bd1564@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:56:23 +0000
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
- [Low] accel/amdxdna: premature audited perfmon_capable() in hwctx
  queries
--

commit 0188f68dade4edb92fc4a5a2b49d62240c43ff38
Author: Suyuan Wang <stevewong@hust.edu.cn>

accel/amdxdna: Only show other processes' hardware contexts with CAP_PERFMON

This commit restricts the DRM_AMDXDNA_QUERY_HW_CONTEXTS and
DRM_AMDXDNA_HW_CONTEXT_ALL queries so that callers without CAP_PERFMON
or CAP_SYS_ADMIN only see hardware contexts belonging to their own
process.

> diff --git a/drivers/accel/amdxdna/aie2_pci.c b/drivers/accel/amdxdna/aie=
2_pci.c
> index 6c1bed08f34a9..277234f073ebb 100644
> --- a/drivers/accel/amdxdna/aie2_pci.c
> +++ b/drivers/accel/amdxdna/aie2_pci.c

[ ... ]

> @@ -846,6 +847,7 @@ static int aie2_hwctx_status_cb(struct amdxdna_hwctx =
*hwctx, void *arg)
>  static int aie2_get_hwctx_status(struct amdxdna_client *client,
>  				 struct amdxdna_drm_get_info *args)
>  {
> +	bool all =3D perfmon_capable();
>  	struct amdxdna_drm_get_array array_args;
>  	struct amdxdna_dev *xdna =3D client->xdna;
>  	struct amdxdna_client *tmp_client;
> @@ -857,6 +859,10 @@ static int aie2_get_hwctx_status(struct amdxdna_clie=
nt *client,
>  	array_args.buffer =3D args->buffer;
>  	array_args.num_element =3D args->buffer_size / array_args.element_size;
>  	list_for_each_entry(tmp_client, &xdna->client_list, node) {
> +		/* Contexts of other processes need CAP_PERFMON */
> +		if (!all && !amdxdna_client_is_current(tmp_client))
> +			continue;
> +
>  		ret =3D amdxdna_hwctx_walk(tmp_client, &array_args,
>  					 aie2_hwctx_status_cb);
>  		if (ret)

[Severity: Low]
Can calling perfmon_capable() unconditionally at entry trigger spurious
LSM capability audit denials and set PF_SUPERPRIV unnecessarily?

perfmon_capable() calls capable() without CAP_OPT_NOAUDIT, so a
DAC-privileged process confined by SELinux will log a spurious audit
denial even on a self-only query, and a granted check sets PF_SUPERPRIV
when no other process's contexts exist.

aie2_query_ctx_status_array() has the same issue and also calls
perfmon_capable() before validating args->element_size and
args->num_element.

Consider validating arguments first, checking
amdxdna_client_is_current(tmp_client) before lazily testing privilege
only when a foreign client is seen, and using capable_noaudit(CAP_PERFMON)
|| capable_noaudit(CAP_SYS_ADMIN).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-amdxdna-qu=
ery-perm-v1-0-1eef72bd1564@gmail.com?part=3D1
