Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8348F606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jE7PrgJs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC01A10E0CF;
	Thu, 10 Dec 2026 03:18:28 +0000 (UTC)
X-Greylist: delayed 68255 seconds by postgrey-1.36 at gabe;
 Thu, 10 Dec 2026 03:18:22 UTC
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D02E310E0CF
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 03:18:22 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=S3xIv+0d5brg+fJwxQ/siM3vd3yqpzsp6DvH0L7f0HQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796872699; v=1; x=1797477499;
 b=jE7PrgJsSti2zwPfaGdHDhC1iA/xAYDbsuz6s0DgfBE5g2hrPlfaxUNXITr08G+HaGXSn2/v
 z6akXogKSfFntcV2cVtl/BQ1XhGK41p7ZK1DllWFicW2Joa40YK/soVwjo5AlEXbB+u/t1RjNlp
 dVcSpDL3f+M5vip7vO2EdxsM=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 78efaf2dbbdd16e1;
 Thu, 10 Dec 2026 03:18:19 +0000
X-Mizu-Trace-ID: 78efaf2dbbdd16e1
X-Migadu-Flow: FLOW_OUT
From: Alvin Sun <alvin.sun@linux.dev>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 sunke@kylinos.cn
Subject: Re: [PATCH v2 0/2] drm/tyr: unmap regions out-of-sync with gpuvm
In-Reply-To: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
Content-Type: text/plain; charset=utf-8
Date: Thu, 10 Dec 2026 03:18:19 +0000
Message-ID: <2797b42ad7e3fd21.1796872699@smtp.migadu.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

On Mon, 07 Dec 2026 10:16:02 -0700 Deborah Brouwer <deborah.brouwer@collabora.com> wrote:

> This series prepares for the introduction of the vm_bind ioctl [1]
> by keeping track of regions that may be out of sync with
> gpuvm and allowing these regions to be unmapped.

I tested this series on my RK3588S board, on top of my Tyr ioctl series
rebased to drm-rust-next.

I wrote the test tool with AI assistance. It maps 8 MiB, injects one
allocation failure into an UNMAP of the middle of that range, then unmaps
the whole range again. Without this series the second UNMAP returns EINVAL
and the range cannot be unmapped again; destroying the VM triggers
io-pgtable warnings.

The branch with the test:
https://github.com/alvinsun039/linux-torvalds/tree/tyr-mark-failed-v2-test

Tested-by: Alvin Sun <alvin.sun@linux.dev>

Best regards,
Alvin
