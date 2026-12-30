Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F239606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEHD4jr+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A321A10E2A5;
	Wed, 30 Dec 2026 18:02:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7760F10E2A5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:02:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 48A6A41A3B;
 Wed, 30 Dec 2026 18:02:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431CD1F000C2;
 Wed, 30 Dec 2026 18:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798653739;
 bh=1Bs3P4NSsQeJuM6FeqgYDT2pqCHtVTGcew4CSEbBtHY=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=jEHD4jr+Kh3v6Z5DvDALoW79OUOaj11pQTP60uPCOH267LRpu8kmuV4Y0Bv0xye5y
 Xq8BAv4wU6XiA+Tp0KtoJyFHkV1IcxVhJxSZ6Mpuzse05SwVCOhYsOi8YRe7OTE+5X
 w+X8AmHPTY855Fpk+bwMp7PSEZkvNN/rZkt1uWArVHsX0XBMxuZW0DnsvyCMJko/5j
 mPqdF4bGZavvOd1jU0/uenk6eyvEZRof8D6XM3/BO3b1c0y7yOg7ceBfIm1CFevWk3
 KaizoRji6XI6JpNbftocJDXaIvAyc+mDEYbe8FjDYqbZo8uiQcEqOlVLD8K0LTqluw
 UHsi2xWAopJpQ==
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 Ofir Bitton <obitton@habana.ai>, Dan Carpenter <error27@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs/gaudi: fix ECC indication register
 offsets
In-Reply-To: <20261216-kbug-l3165-v1-1-dc6d3506ed93@gmail.com>
References: <20261216-kbug-l3165-v1-1-dc6d3506ed93@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Date: Wed, 30 Dec 2026 20:02:16 +0200
Message-ID: <179865373684.73936.3358905406540650750@kernel.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Zijie,

Thanks for the fix.

> +		err_word = RREG32(err_addr + i * 4);

This matches the offsets used by gaudi_print_ecc_info_generic()
before fcc6a4e60678.

I checked both SERR and DERR in QEMU with mocked MMIO. The driver
now selects the right memory wrapper when the error bit is in
the third or fourth register.

I haven't tested this on Gaudi hardware, but given the scope of
the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
