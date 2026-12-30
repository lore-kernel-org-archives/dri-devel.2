Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD6B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRjqbZmh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E395A10E6CE;
	Wed, 30 Dec 2026 18:41:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65CD010E6CE
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:41:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C9B843F06;
 Wed, 30 Dec 2026 18:41:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C971F000DA;
 Wed, 30 Dec 2026 18:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798656059;
 bh=ljqPQwnw+72GNJKeAfGpjPjoDCavN9gKYr10xLEjP1Q=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=eRjqbZmh13y0FrrwJlCdnS/NWAedl5VCdwTONtO7/7CXDsJKNAma1fdjxCb25+78V
 cJ52rcTjGSiOTuXqQJZznJI6IRiK/8z35dJWv4PoUP5r4O3DbhIxpV/JEaLCaHDbSn
 OUo30yKYxb4blVdaw7D9UzueGD5RWtdM41FKvoa95mfmtqOow0BR3lKRhZ7feNkIyQ
 8yDrX5/0svAjlhicP9vyo/Iduue716YTCoUzVvQ55c97DHz9ooUHcxhoOo5Nr5dhAO
 lLaori2ux1Oh6rCFnP6IQODT5lb7J4BUCHz35lLOCDr6AI64xi/yhXoEvyzkIEkZAl
 Pw3w7dvtEg7AQ==
Date: Wed, 30 Dec 2026 20:40:56 +0200
Message-ID: <94ac390dbc2c9aa91382f761b985da64@kernel.org>
From: Konstantin Sinyuk <ksinyuk@kernel.org>
To: Alejandro Colomar <alx@kernel.org>
Cc: Koby Elbaz <elbaz.koby@gmail.com>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] accel/habanalabs: Add missing const
In-Reply-To: <a284672589d00aa039a8c53ccf43bd1a5fd8e8f9.1795628340.git.alx@kernel.org>
References: <a284672589d00aa039a8c53ccf43bd1a5fd8e8f9.1795628340.git.alx@kernel.org>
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

Hi Alex,

On Wed, Nov 25, 2026 at 18:39:58 +0100, Alejandro Colomar wrote:
> These pointers are derived from other const pointers.

This looks good to me. The parser only reads the input string,
and the copy in fw_ver stays writable.

All seven parser tests passed under QEMU/KASAN both before and
after the patch.

I haven't tested this on physical hardware, but given
the scope of the change, I don't see that as a blocker.

Reviewed-by: Konstantin Sinyuk <ksinyuk@kernel.org>

Thanks,
Konstantin
