Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD816606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 01:27:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozxbp5gu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26A9610E421;
	Fri,  1 Jan 2027 01:27:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B434310E421
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 01:27:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C8CA560008;
 Fri,  1 Jan 2027 01:27:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3961F000C4;
 Fri,  1 Jan 2027 01:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798766843;
 bh=5hTnZ3uBqQ/5wmUVkGQ8XkHl2lsGR5MuCwW4lWjqrvQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Ozxbp5guu7dUJnSulDAfehVXDFWFNVxaeU/K0duigSDGCXMQ9OENNPDNfU41PAjke
 QCEAqo07T62D9JN3br+bZKC79gZOXv0IXgJgPA7XVLKx3MNWT/Ft2rRnZ07xDsph0y
 630ysVVvQgVbgNBKTF/ErV6qw3nWFrdKoiOBbGOnN7XiH86BYAt1og7e8ZKJwkJvGX
 r4PUXG3L09gV5gaslB6GknccTQidfd65G0wyJKKDf6d7PapMz2P/1oZKf5FDFs64Wl
 XrtNo8IE9EGi/FHZIQW6bGNtlp9RCs4QLDcElVeJHrFym3e8bKmpWokPTInChjRalt
 gvs9wPT1/R+FA==
Message-ID: <sashiko-outbox-294439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/imagination: Don't grow a free list past its
 maximum size
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101-pvr-free-list-grow-v1-1-847827ac9784@gmail.com>
References: <20270101-pvr-free-list-grow-v1-0-847827ac9784@gmail.com>
 <20270101-pvr-free-list-grow-v1-1-847827ac9784@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 01:27:21 +0000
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
- [Medium] drm/imagination: unsigned underflow in pvr_free_list_grow()
  bounds check
--

commit 61c3114b6d08a908a54e0544282d0171838f244c
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

drm/imagination: Don't grow a free list past its maximum size

This commit adds a bounds check in pvr_free_list_grow() to reject grow
requests that would exceed free_list->max_pages with -ENOSPC.

> diff --git a/drivers/gpu/drm/imagination/pvr_free_list.c b/drivers/gpu/dr=
m/imagination/pvr_free_list.c
> index 43b6829fe0869..286b91cd148df 100644
> --- a/drivers/gpu/drm/imagination/pvr_free_list.c
> +++ b/drivers/gpu/drm/imagination/pvr_free_list.c
> @@ -307,6 +307,17 @@ pvr_free_list_grow(struct pvr_free_list *free_list, =
u32 num_pages)
>  		goto err_unlock;
>  	}
> =20
> +	/*
> +	 * The new pages are written below the ones already in the list, so
> +	 * growing past max_pages would underflow the start page and write
> +	 * outside the free list buffer. Don't rely on the firmware to only
> +	 * ask for a grow when there is room left.
> +	 */
> +	if (num_pages > free_list->max_pages - free_list->current_pages) {
> +		err =3D -ENOSPC;
> +		goto err_unlock;
> +	}

[Severity: Medium]
Can free_list->max_pages - free_list->current_pages underflow if
current_pages exceeds max_pages?

pvr_free_list_process_grow_req() adds ready_pages to current_pages without
holding free_list->lock before calling pvr_free_list_grow(), so concurrent
grow requests can push current_pages past max_pages.

When that happens, the unsigned subtraction wraps to a large value and
bypasses the check, allowing pvr_free_list_insert_node_locked() to underflow
start_page and write outside the free list buffer.

Using check_add_overflow(free_list->current_pages, num_pages, &new_pages) ||
new_pages > free_list->max_pages avoids the underflow and rejects the grow
even if current_pages is already out of range.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-pvr-free-l=
ist-grow-v1-0-847827ac9784@gmail.com?part=3D1
