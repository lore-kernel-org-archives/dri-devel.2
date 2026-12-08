Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32633606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF3SRCke
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BBA510E16E;
	Tue,  8 Dec 2026 05:32:19 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD18010E16E
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:32:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E85E76010A;
 Tue,  8 Dec 2026 05:32:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E32C1F00936;
 Tue,  8 Dec 2026 05:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796707931;
 bh=7SKkMGsdo+wOq4t2nueEDM9KegQIKSwBZapjmXXCkps=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LF3SRCkeZADaCN28aHMn2D2NvhpVhaJ98POAasoyKx8Gu0EzKZaLY980ivyQfoLwB
 NcjyZhQJNHbZsAswzp9DZb+EbnEF77C2YAuN3JaiDj03fPjE19Sl6McLqFjLfHCQhX
 ZQTiGCHyYS81AX6iBriPk8Q3EDMinRhlT7bj6Fi63VTxl1aHgJQIkDoz8INEVKE4Go
 5mDf+P1r4fXkPvQ/aGpP9mqBvaRPi0sGTgcKBQVRkIm65gN6XeHWb5PJPjOYtMLutL
 TSmPne2Gix4g409RQ+9uMy091KoFSGmvPr7siIRYmJJcLOblnF0XlbHoZ/zVtJAcW9
 e1akJ3ccBHTbQ==
Message-ID: <sashiko-outbox-255794@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix map leak when copying the MEM_MAP
 result fails
To: "Yige Jiang" <yigejiang86@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208051052.18332-1-yigejiang86@gmail.com>
References: <20261208051052.18332-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 05:32:11 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] misc: fastrpc: fastrpc_req_mem_map() rollback looks up map by
  (fd, raddr)
--

commit a9e8e705ee954ce3484ad5814a83f91e8094d711
Author: Yige Jiang <yigejiang86@gmail.com>

misc: fastrpc: fix map leak when copying the MEM_MAP result fails

This patch sets req_unmap.fd before calling fastrpc_req_mem_unmap_impl() on
the copy_to_user() error path in fastrpc_req_mem_map().

> diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
> index cdc2627bdaf2e..7922025ef85bc 100644
> --- a/drivers/misc/fastrpc.c
> +++ b/drivers/misc/fastrpc.c
> @@ -2260,6 +2260,7 @@ static int fastrpc_req_mem_map(struct fastrpc_user =
*fl, char __user *argp)
> =20
>  	if (copy_to_user((void __user *)argp, &req, sizeof(req))) {
>  		/* unmap the memory and release the buffer */
> +		req_unmap.fd =3D req.fd;
>  		req_unmap.vaddr =3D (uintptr_t) rsp_msg.vaddr;
>  		req_unmap.length =3D map->len;
>  		fastrpc_req_mem_unmap_impl(fl, &req_unmap);

[Severity: Medium]
Can looking up the map by (fd, raddr) here unmap an unrelated fastrpc_map on
fl->maps instead of the map just created?

fastrpc_init_create_process() leaves an entry on fl->maps with raddr =3D=3D=
 0
until close.  If userspace closes that fd and reuses the fd number for a new
dma_buf in FASTRPC_IOCTL_MEM_MAP, fastrpc_map_lookup() skips the earlier
entry and fastrpc_map_attach() appends the new map at the tail of fl->maps.

If rsp_msg.vaddr is 0 (as with FASTRPC_MAP_FD_DELAYED or
FASTRPC_MAP_FD_NOMAP) and copy_to_user() fails, fastrpc_req_mem_unmap_impl()
scans fl->maps from the head matching only fd and raddr, so it selects the
earlier entry.

That either tears down the wrong active mapping via fastrpc_map_put() while
leaking the new map until close, or fails on mismatched metadata and still
leaks the new mapping.

Passing map directly to the unmap helper, as commit 72fa6f7820c4
("misc: fastrpc: Rework fastrpc_req_munmap") did for
fastrpc_req_munmap_impl(), would avoid the ambiguous lookup altogether.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208051052.1833=
2-1-yigejiang86@gmail.com?part=3D1
