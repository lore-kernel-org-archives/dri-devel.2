Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE34606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cby6eqwe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EC3210E4F2;
	Wed, 30 Dec 2026 17:16:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E58F10E4F2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 17:16:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4187341448;
 Wed, 30 Dec 2026 17:16:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CF481F000CE;
 Wed, 30 Dec 2026 17:16:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798650969;
 bh=PqYIwmlEnqZuh1Wsdf8yq4e+vdVHyt57ra+iDTqfPy8=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=Cby6eqwexA5M7+zcP3PM29DHcfM6C9fBxELDRuEgHz3Gn1zrf92F1Stj04MACRIO7
 i0MraLLVKRnRYuubSWXh8hXz/GEZq7vPXhI7w5DorEF91qvHYi8DBT+6JwS/IPI+3v
 39RdLjZ7QzQL587UjARjXB1ZWqh/K2H1kjS+2AtBfbI37bPo3a+E2qZ8KkzzaAdgu9
 lXNpMMoz8D8VlckvkMK26NGqbEXJwwYteQMUiaDyJjBmAW1vVJG2uHS0KtuAlNHOBv
 24Z4MrM1BFvcJU2x5JA7QX6ehSZ6eY3nufFhD/bE8vDeNMIVJDOipjN3IH3r3h5QS9
 B8rzPAjuLj4cw==
Date: Wed, 30 Dec 2026 19:16:05 +0200
Message-ID: <d04a4fee28108b9e6f96ac36f9bbce0c@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, Oded Gabbay <ogabbay@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: check for NULL block_device before
 dereferencing
In-Reply-To: <20261128-b4-hldio-null-bdev-v1-1-ee65516c9f1f@gmail.com>
References: <20261128-b4-hldio-null-bdev-v1-1-ee65516c9f1f@gmail.com>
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

Hi Mitsuhiro,

> +	if (!bd || !bd->bd_disk) {

This looks good to me. The sparse file check doesn't need
the disk, and the error path still drops the file reference.

I also checked the tmpfs case under QEMU/KASAN with a
synthetic context. The patched function returned -ENODEV
and the file reference count was back to one before close.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
