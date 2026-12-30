Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45C0606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K31UMFnS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC9BE10E1A1;
	Wed, 30 Dec 2026 17:57:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C687910E1A1
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 17:57:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80A5843F8E;
 Wed, 30 Dec 2026 17:57:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6AB1F000C2;
 Wed, 30 Dec 2026 17:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798653452;
 bh=tYwidot9oj0nwHwpVsF8jtd5U1tM9DF7lc2H8sWMoso=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=K31UMFnS5R/EsR9yqd292dKOmlG10AMJL+g2n+aq4ovHma6cJ6S9R7GaYM3lsCAz5
 IhST6ZIMk2ItAVvJ/DLUdQBqeaPiGAyayCN/51jr+kHSODY29V3Zx+bj+x8wWyCTnz
 Ep6mKW0BdBlqaTFbpRHI11QuUo36h/Tf3lUZbF+epIXGKwqfI6YWbXhYobU8JOVCTr
 Vlr3ljJeguldtuvJkHhau0VBoxjuU3feUXvSFGWT80zlxBGDRyTTmIls3yKEVA+DhX
 widR3CTB2Uok7sR68M/Ku1qC0QuI2nFORW9Yc53ay6s+LnugxGFsbVEGLjbj1gEH0b
 5yu1r8mK1VuKA==
Date: Wed, 30 Dec 2026 19:57:28 +0200
Message-ID: <d6083d3a1ba4f812f846f66af296224a@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: elbaz.koby@gmail.com, ogabbay@kernel.org,
 kees+treewide@kernel.org, oshpigelman@habana.ai,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: add missing unmap in map_device_va()
In-Reply-To: <20261117092320.1267136-1-haoxiang_li2024@163.com>
References: <20261117092320.1267136-1-haoxiang_li2024@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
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

Hi Haoxiang,

> Unmap the page pack and invalidate the MMU cache under mmu_lock
> before continuing with the existing cleanup.

This looks good to me. In both error paths the entire page pack
is already mapped, so we need to unmap it before returning the
VA range to the free list.

I also checked the rollback paths under QEMU/KASAN with a mock
MMU. The tests passed for both cache invalidation and prefetch
setup failures, including a case where invalidation failed
during cleanup.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
