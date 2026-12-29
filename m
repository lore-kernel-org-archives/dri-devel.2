Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D90E606A687
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvkW6GzX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F9F210E404;
	Tue, 29 Dec 2026 21:33:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EA0710E404
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 21:33:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 36300601CC;
 Tue, 29 Dec 2026 21:33:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44BDC1F000D9;
 Tue, 29 Dec 2026 21:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798579984;
 bh=OiSnXwzeroLpk1c4UMiQqEq5fmb4vvqrjs4OcI6oTmk=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=gvkW6GzX4XykEeQsOiB/Lh8sAHyvHtiCcLQqVHY4oIteZDLd1mhecfv9b0RZhkGo3
 s44k+x7F62q7PARFsZ6/MaSlNEPaRTlF9cS8vEZECN8mjgqKAjs7wOvZXWzsLh1Ppx
 B+yJZmEDtnbXk8bOGYI+S6bxplDIlLcLg5Tum9cS28HAM3ouic/+u4NHzQdzVaIq2i
 qVhSx2p6kLabLoENobViJWKp6n8tgWDetampT61IyLc9rrlEkxObFnkZrgA3riD3ek
 CSo50IgB/RGRvB2ysepx6rO6Ktshr0r88MgliamcJfLLvuScDA4C32r83brQwJbkkY
 WHnLL8vAfvyKQ==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Li Sheng <wirsbf@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: reject oversized VMA in
 hl_hw_block_mmap()
In-Reply-To: <179790636614.778303.15463189621623802180@gmail.com>
References: <20261211152921.3704854-1-wirsbf@gmail.com>
 <179790636614.778303.15463189621623802180@gmail.com>
Date: Tue, 29 Dec 2026 23:33:00 +0200
Message-ID: <179857998076.1500166.8182460778093451444@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Li,

Thanks for the ping.

> Gentle ping on this patch. Happy to send a v2 if any adjustments
> are needed (including tightening the HL_MMAP_OFFSET_VALUE_MASK
> wording in the commit message).

I checked drm-next (d38fec6627e2). With 4K pages,
HL_MMAP_OFFSET_VALUE_MASK leaves 33 bits, so the commit
message is correct.

The mask in habanalabs-next (770ad12e9ec0) leaves only
32 bits, which explains the discrepancy.

No need for a v2.

Checking both values before truncating them to u32 looks
right to me.

I also exercised hl_hw_block_mmap() under QEMU with
KASAN enabled, using a stub for the ASIC-specific
hw_block_mmap callback. Both bounds checks behaved
as expected.

No new warnings from sparse or smatch.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
