Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465BE606A33E
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=bWFLV21V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1E3A10E002;
	Mon, 30 Nov 2026 23:47:45 +0000 (UTC)
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com
 [165.173.182.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 323F510E002
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 23:47:39 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796082456; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=muumx3ZCQwfkC5GogJthLTlyzsl2yTm3NwXwO3rfQVFAvhPaEX8BHUBP4QcXQo6MXjRdkYmgsNJj0emG8oKWqcP4YuERtt/JcWoQ2rlWur+Hz3mqtZR5uSxdHWFSyV1FTD4pseN5gHmVK+SohjALgWOwnaresEp0Y/aZsGDubIw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796082456;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=6ojIzA09UVDKypAzddsVemY7xn0nQqidfmQtOQNZ/BQ=; 
 b=kJKOC5OSaz0jMs+dZvg80EOgft1l6OsMGKxcVCJ8ubItUuRiGVdaBPog6/UptCblWRVefzup4jZuFIinX/ZLtHix9oxSG3B3SgVMhzxUw2HinWebUVRkt7QFoXPzQ+7D8cJbWUbwmbRZXcUp5k29UXmPqFLk4MxqoBnerpb5HjU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
 dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=bWFLV21VzgXwFARf6tZcQe3MMPtYsNuwpNXfQsip6NwIdqahEK/dWKbM4kuYR8QV2Ypq358Dhr3eBSNk1A2Fp9UJaIB++ZOxb/LZwQJE3uRxABlbdPFKhbgx+1NX4P8V87VPkVy0IeK5ccCwTjNQmd2z+JE/hMcQdWqe97CNk6k=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=6ojIzA09UVDKypAzddsVemY7xn0nQqidfmQtOQNZ/BQ=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796082453654381.34219774286544; 
 Mon, 30 Nov 2026 15:47:33 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v7 09/10] drm/tyr: support write-combine BO mappings
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <sashiko-outbox-227955@kernel.org>
Date: Mon, 30 Nov 2026 20:47:17 -0300
Cc: Alvin Sun <alvin.sun@linux.dev>, dri-devel@lists.freedesktop.org,
 ojeda@kernel.org, gary@garyguo.net,
 rust-for-linux <rust-for-linux@vger.kernel.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <6EF744C0-A85C-487B-840F-CCBEDFC75CDE@collabora.com>
References: <20261122-tyr-ioctls-v7-0-3a2af624b992@linux.dev>
 <20261122-tyr-ioctls-v7-9-3a2af624b992@linux.dev>
 <sashiko-outbox-227955@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>=20
> [Severity: Medium]
> Should bo.sg_table(pdev) only be called when map_wc is true?
>=20
> When map_wc is false (for example with DRM_PANTHOR_BO_WB_MMAP), =
calling
> bo.sg_table(pdev) here eagerly pins all backing pages and runs
> dma_map_sgtable() at BO creation time even though CPU accesses use =
cached
> mappings.  Because shmem::Object::sg_table() caches the result in a =
SetOnce,

Yeah, I=E2=80=99d rather favor uniformity. In any case, this cost would =
be paid for as
soon as you bind the BO. So moving this cost to creation time doesn=E2=80=99=
t really
change much.

> consuming that one-shot dma_map_sgtable() call before userspace writes =
to
> the write-back mapping also means the later sg_table() call in
> GpuVmData::sm_step_map() during VM_BIND returns the cached table =
without
> flushing dirty CPU cache lines.

The whole point is that the initial flush happens during creation =
instead.
Any other flushes need to be done by userspace, either through the =
platform's
ISA (i.e.: DC CIVAC) or through the BO_SYNC ioctl, which ultimately =
boils down
to platform-specific code too.

=E2=80=94 Daniel=
