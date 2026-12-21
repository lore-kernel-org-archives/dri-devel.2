Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134CA606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aPZzylyl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32A2E10E560;
	Mon, 21 Dec 2026 03:21:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A727010E3B0;
 Mon, 21 Dec 2026 03:21:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6B07842365;
 Mon, 21 Dec 2026 03:21:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 336FE1F000D9;
 Mon, 21 Dec 2026 03:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797823292;
 bh=oQVQwsioxNGSMMZZ3q/r1RkF94PGGoqM4TW5yBh11OY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aPZzylylnOXC6NVXppnaLc2DBi3ejPY1+iQ8h/6WGLYdxO2sIC1Shoq3Uhu1hr1Z9
 blUs5Wi64JVq1Tb4IRts5jRgpzM8dzGGEFXFEzt+FpwKbR2l+6LlYyrcLBDjM4mHmT
 XlFybBr9VcWzBnn8Omvy9eOAE81jxHwME47lySfoaS2ikskfJ5QfnP8OewXqcq7rUt
 HaZm99GOOOVRruMiCFhzNMaoEp4Q/KmJXSWfOwA0R8gayHmQkfNF3u8PK61CBUKzJ5
 ialgO159qR7S4osYfsNqVZUjmPKpv20FdQDSL1EcjOjE6JUQpiK3wV+mEOToN6daEq
 Y41RJmwKlrFcQ==
Message-ID: <sashiko-outbox-280899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/xe/pf: Reject zero-size VRAM migration packets on
 restore
To: "James Widner" <jameswidner2@gmail.com>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261221030758.2621914-1-jameswidner2@gmail.com>
References: <20261221030758.2621914-1-jameswidner2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 03:21:31 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe: VRAM-only guard leaves non-VRAM empty/unbacked packets
  unhandled
--

commit 33521f71ad96931c3e649e2f0763120e63195943
Author: James Widner <jameswidner2@gmail.com>

drm/xe/pf: Reject zero-size VRAM migration packets on restore

This commit adds a check in xe_sriov_pf_migration_restore_produce() to
reject VRAM migration packets with a zero size or NULL buffer object,
along with a KUnit test case.

> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c b/drivers/gpu/drm=
/xe/xe_sriov_pf_migration.c
> index 150a241110fbd..76f62ef4d1c13 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
> @@ -252,6 +252,9 @@ int xe_sriov_pf_migration_restore_produce(struct xe_d=
evice *xe, unsigned int vfi
>  	struct xe_gt *gt;
> =20
>  	xe_assert(xe, IS_SRIOV_PF(xe));
> +	if (data->hdr.type =3D=3D XE_SRIOV_PACKET_TYPE_VRAM &&
> +	    (!data->hdr.size || !data->bo))
> +		return -EINVAL;
> =20
>  	if (data->hdr.type =3D=3D XE_SRIOV_PACKET_TYPE_DESCRIPTOR)
>  		return pf_handle_descriptor(xe, vfid, data);

[Severity: High]
Why restrict this check to XE_SRIOV_PACKET_TYPE_VRAM instead of rejecting
empty or unbacked packets for all non-trailer types?

An unsupported-version XE_SRIOV_PACKET_TYPE_DESCRIPTOR packet with a
4-byte-aligned non-zero size still reaches pf_handle_descriptor() ->
xe_sriov_packet_process_descriptor() -> xe_guc_klv_count() with a NULL
data->vaddr, causing a synchronous NULL pointer dereference in write().

Valid-version zero-size packets also pass pkt_init() (which returns 0 for
size 0), so checking header errors in xe_sriov_packet_write_single() would
not catch them.  A zero-size GuC packet hits WARN_ON_ONCE(!size) in
drm_suballoc_insert(), and a zero-size descriptor skips DEVID/REVID checks.

Inspecting the VRAM-specific union member data->bo directly in this router
also breaks the encapsulation maintained by pkt_needs_bo() in
xe_sriov_packet.c.

Rejecting data->hdr.size =3D=3D 0 for non-trailer types in pkt_init() (and
checking !data->hdr.size || !data->vaddr for non-trailer types here) would
handle all payload-bearing packet types uniformly at the right layer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030758.2621=
914-1-jameswidner2@gmail.com?part=3D1
