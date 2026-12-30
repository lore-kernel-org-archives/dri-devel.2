Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A13606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jefan19N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADE6510E0BE;
	Wed, 30 Dec 2026 18:18:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B94D710E581
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:18:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9830D43E43;
 Wed, 30 Dec 2026 18:18:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0711F1F000C2;
 Wed, 30 Dec 2026 18:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798654690;
 bh=tBcnx84jIXf4sImc/cbd9pv5sMsxNoylQJFqbrT8NNY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=jefan19NL9jyD/PUAmCnDBDyY6y3Y4LMNp5ornB+bKdpSPdx+8kxjaKbWw3ynRdWr
 6wyc6NcUP2QYtdxjGSNzfWGWbUSAqnGXPYT3OIfvilMharI6WwFnQt0peO5o02oO3L
 RjzP6rMFY8IEfz2opYe4tzoU19s8Ix/Idwa2sB2wg9/7S+xqMsLI1ip1ZBx9ewBNjU
 AaooNZ063mdLdzAvUr5CdVmIHI9lfScolYwk4dVIjEU+B2llwPD2aQIx5wRSZF8IM8
 lMjE+Gg6hYjDJdYyynq/Nzort6orOaLJ35xyRFzFSvJNRUieUdNWEJUfs331NCpnki
 SLCHkap9vlZlw==
Date: Wed, 30 Dec 2026 20:18:06 +0200
Message-ID: <4356b212cba146af922151ce0c48288f@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs/gaudi2: free the event queue IRQ with
 the right dev_id
In-Reply-To: <20261126141100.44391-2-fourier.thomas@gmail.com>
References: <20261126141100.44391-2-fourier.thomas@gmail.com>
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

Hi Thomas,

On Thu, Nov 26, 2026 at 15:10:53 +0100, Thomas Fourier wrote:
> +	free_irq(irq, &hdev->event_queue);

This looks good to me. The error path now uses the same
dev_id as request_irq() and the normal teardown path.

I also checked the error paths under QEMU/KASAN with
mocked PCI and IRQ operations. All tests passed.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
